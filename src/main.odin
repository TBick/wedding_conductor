package main

import rl "vendor:raylib"

WINDOW_WIDTH  :: i32(1920)
WINDOW_HEIGHT :: i32(1080)
WINDOW_TITLE  :: "Wedding Conductor - UI Redesign Foundation"

SIDEBAR_WIDTH       :: i32(300)
MAIN_CONTENT_MARGIN :: i32(40)

NAV_ITEM_X      :: i32(24)
NAV_ITEM_WIDTH  :: i32(SIDEBAR_WIDTH - 48)
NAV_ITEM_HEIGHT :: i32(48)
NAV_START_Y     :: i32(140)
NAV_ITEM_GAP    :: i32(64)

PROFILE_TILE_X      :: i32(20)
PROFILE_TILE_Y_PAD  :: i32(120)
PROFILE_TILE_WIDTH  :: i32(SIDEBAR_WIDTH - 40)
PROFILE_TILE_HEIGHT :: i32(80)

HEADER_TITLE_Y    :: i32(44)
HEADER_SUBTITLE_Y :: i32(94)

SPACING_SM :: i32(16)
SPACING_MD :: i32(24)
SPACING_LG :: i32(40)

COLOR_BACKGROUND     :: rl.Color{18, 24, 33, 255}
COLOR_SIDEBAR        :: rl.Color{28, 35, 46, 255}
COLOR_SURFACE        :: rl.Color{43, 55, 72, 255}
COLOR_SURFACE_MUTED  :: rl.Color{36, 46, 60, 255}
COLOR_BORDER         :: rl.Color{101, 123, 152, 255}
COLOR_TEXT_PRIMARY   :: rl.Color{245, 248, 255, 255}
COLOR_TEXT_SECONDARY :: rl.Color{151, 168, 191, 255}
COLOR_TEXT_MUTED     :: rl.Color{190, 204, 224, 255}
COLOR_ACCENT         :: rl.Color{136, 208, 249, 255}
COLOR_ACTIVE_NAV     :: rl.Color{64, 118, 180, 255}
COLOR_BUTTON_SUCCESS :: rl.Color{47, 181, 108, 255}
COLOR_BUTTON_DANGER  :: rl.Color{188, 85, 77, 255}
COLOR_BUTTON_PRIMARY :: rl.Color{69, 122, 207, 255}

Button_Style :: enum {
	primary,
	success,
	danger,
	muted,
}

Placeholder_State :: enum {
	empty,
	loading,
	error,
}

View_ID :: enum {
	now_playing,
	queue_polling_requests,
	guest_management,
	settings,
	song_album_artist_search,
}

Nav_Item :: struct {
	label: cstring,
	view:  View_ID,
	y:     i32,
}

App_State :: struct {
	active_view:        View_ID,
	show_profile_panel: bool,
}

main :: proc() {
	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, WINDOW_TITLE)
	defer rl.CloseWindow()

	rl.SetTargetFPS(60)

	app_state := App_State{active_view = .now_playing}

	for !rl.WindowShouldClose() {
		update_input(&app_state)

		rl.BeginDrawing()
		rl.ClearBackground(COLOR_BACKGROUND)

		draw_sidebar(&app_state)
		draw_main_content(&app_state)

		rl.EndDrawing()
	}
}

update_input :: proc(state: ^App_State) {
	if !rl.IsMouseButtonPressed(.LEFT) {
		return
	}

	mouse_x := rl.GetMouseX()
	mouse_y := rl.GetMouseY()

	nav_items := get_nav_items()
	for item in nav_items {
		if point_in_rect(mouse_x, mouse_y, NAV_ITEM_X, item.y, NAV_ITEM_WIDTH, NAV_ITEM_HEIGHT) {
			state.active_view = item.view
			return
		}
	}

	profile_tile_y := WINDOW_HEIGHT - PROFILE_TILE_Y_PAD
	if point_in_rect(mouse_x, mouse_y, PROFILE_TILE_X, profile_tile_y, PROFILE_TILE_WIDTH, PROFILE_TILE_HEIGHT) {
		state.show_profile_panel = !state.show_profile_panel
	}
}

get_nav_items :: proc() -> [5]Nav_Item {
	return [5]Nav_Item{
		{label = "Now Playing", view = .now_playing, y = NAV_START_Y + (NAV_ITEM_GAP * 0)},
		{label = "Queue / Polling / Requests", view = .queue_polling_requests, y = NAV_START_Y + (NAV_ITEM_GAP * 1)},
		{label = "Guest Management", view = .guest_management, y = NAV_START_Y + (NAV_ITEM_GAP * 2)},
		{label = "Settings", view = .settings, y = NAV_START_Y + (NAV_ITEM_GAP * 3)},
		{label = "Search", view = .song_album_artist_search, y = NAV_START_Y + (NAV_ITEM_GAP * 4)},
	}
}

point_in_rect :: proc(px, py, x, y, w, h: i32) -> bool {
	return px >= x && px <= (x+w) && py >= y && py <= (y+h)
}

draw_sidebar :: proc(state: ^App_State) {
	rl.DrawRectangle(0, 0, SIDEBAR_WIDTH, WINDOW_HEIGHT, COLOR_SIDEBAR)

	rl.DrawText("Wedding Conductor", SPACING_MD, SPACING_MD, 32, COLOR_TEXT_PRIMARY)
	rl.DrawText("Event Navigation", SPACING_MD, 66, 20, COLOR_TEXT_MUTED)

	nav_items := get_nav_items()
	for item in nav_items {
		draw_nav_item(item.label, NAV_ITEM_X, item.y, state.active_view == item.view)
	}

	profile_tile_y := WINDOW_HEIGHT - PROFILE_TILE_Y_PAD
	draw_card(PROFILE_TILE_X, profile_tile_y, PROFILE_TILE_WIDTH, PROFILE_TILE_HEIGHT, COLOR_SURFACE_MUTED)
	rl.DrawText("User: placeholder", 36, WINDOW_HEIGHT-98, 24, COLOR_TEXT_PRIMARY)
	rl.DrawText("Profile / Logout", 36, WINDOW_HEIGHT-64, 18, COLOR_ACCENT)

	if state.show_profile_panel {
		draw_profile_panel()
	}
}

draw_profile_panel :: proc() {
	panel_x := SIDEBAR_WIDTH + MAIN_CONTENT_MARGIN
	panel_y := HEADER_TITLE_Y
	panel_w := i32(520)
	panel_h := i32(210)

	draw_card(panel_x, panel_y, panel_w, panel_h, rl.Color{30, 39, 52, 245})
	rl.DrawText("Profile Panel", panel_x+SPACING_MD, panel_y+18, 30, COLOR_TEXT_PRIMARY)
	rl.DrawText("Display Name: Placeholder User", panel_x+SPACING_MD, panel_y+68, 22, rl.Color{179, 194, 216, 255})
	rl.DrawText("Action: Logout (prototype placeholder)", panel_x+SPACING_MD, panel_y+104, 22, rl.Color{179, 194, 216, 255})
	rl.DrawText("Click profile tile again to close.", panel_x+SPACING_MD, panel_y+150, 20, COLOR_ACCENT)
}

draw_nav_item :: proc(label: cstring, x, y: i32, is_active: bool) {
	bg_color := COLOR_SURFACE_MUTED
	if is_active {
		bg_color = COLOR_ACTIVE_NAV
	}

	rl.DrawRectangle(x, y, NAV_ITEM_WIDTH, NAV_ITEM_HEIGHT, bg_color)
	rl.DrawText(label, x+SPACING_SM, y+12, 22, COLOR_TEXT_PRIMARY)
}

draw_main_content :: proc(state: ^App_State) {
	switch state.active_view {
	case .now_playing:
		draw_now_playing_view()
	case .queue_polling_requests:
		draw_queue_view()
	case .guest_management:
		draw_guest_management_view()
	case .settings:
		draw_settings_view()
	case .song_album_artist_search:
		draw_search_view()
	}
}

draw_section_header :: proc(title: cstring, subtitle: cstring) {
	main_x := SIDEBAR_WIDTH + MAIN_CONTENT_MARGIN
	rl.DrawText(title, main_x, HEADER_TITLE_Y, 42, COLOR_TEXT_PRIMARY)
	rl.DrawText(subtitle, main_x, HEADER_SUBTITLE_Y, 22, COLOR_TEXT_SECONDARY)
}

draw_card :: proc(x, y, w, h: i32, fill: rl.Color) {
	rl.DrawRectangle(x, y, w, h, fill)
	rl.DrawRectangleLines(x, y, w, h, COLOR_BORDER)
}

draw_action_button :: proc(label: cstring, x, y, w, h: i32, style: Button_Style) {
	button_color := COLOR_SURFACE_MUTED
	switch style {
	case .primary:
		button_color = COLOR_BUTTON_PRIMARY
	case .success:
		button_color = COLOR_BUTTON_SUCCESS
	case .danger:
		button_color = COLOR_BUTTON_DANGER
	case .muted:
		button_color = COLOR_SURFACE_MUTED
	}

	rl.DrawRectangle(x, y, w, h, button_color)

	text_size := i32(28)
	text_width := rl.MeasureText(label, text_size)
	text_x := x + (w-text_width)/2
	text_y := y + (h-text_size)/2

	rl.DrawText(label, text_x, text_y, text_size, COLOR_TEXT_PRIMARY)
}

draw_view_shell :: proc(title: cstring, subtitle: cstring) {
	draw_section_header(title, "Prototype - view scaffold")

	card_x := SIDEBAR_WIDTH + MAIN_CONTENT_MARGIN
	card_y := i32(170)
	card_w := WINDOW_WIDTH - SIDEBAR_WIDTH - 80
	card_h := WINDOW_HEIGHT - 230

	draw_card(card_x, card_y, card_w, card_h, COLOR_SURFACE)
	rl.DrawText(subtitle, card_x+30, card_y+34, 28, COLOR_TEXT_MUTED)
	draw_placeholder_state_row(card_x+30, card_y+96)
}

draw_placeholder_state_row :: proc(x, y: i32) {
	draw_placeholder_badge(x, y, 180, 46, .empty, "Empty State")
	draw_placeholder_badge(x+200, y, 180, 46, .loading, "Loading State")
	draw_placeholder_badge(x+400, y, 180, 46, .error, "Error State")
}

draw_placeholder_badge :: proc(x, y, w, h: i32, state: Placeholder_State, label: cstring) {
	fill := COLOR_SURFACE_MUTED
	border := COLOR_BORDER

	switch state {
	case .empty:
		fill = rl.Color{56, 67, 84, 255}
		border = rl.Color{117, 140, 171, 255}
	case .loading:
		fill = rl.Color{48, 74, 102, 255}
		border = rl.Color{112, 187, 255, 255}
	case .error:
		fill = rl.Color{94, 53, 58, 255}
		border = rl.Color{214, 105, 113, 255}
	}

	rl.DrawRectangle(x, y, w, h, fill)
	rl.DrawRectangleLines(x, y, w, h, border)

	text_size := i32(20)
	text_width := rl.MeasureText(label, text_size)
	text_x := x + (w-text_width)/2
	text_y := y + (h-text_size)/2
	rl.DrawText(label, text_x, text_y, text_size, COLOR_TEXT_PRIMARY)
}

draw_queue_view :: proc() {
	draw_section_header("Queue / Polling / Requests", "Prototype - queue management scaffold")

	card_x := SIDEBAR_WIDTH + MAIN_CONTENT_MARGIN
	card_y := i32(170)
	card_w := WINDOW_WIDTH - SIDEBAR_WIDTH - 80
	card_h := WINDOW_HEIGHT - 230

	draw_card(card_x, card_y, card_w, card_h, COLOR_SURFACE)
	rl.DrawText("Queue controls placeholder", card_x+SPACING_LG, card_y+SPACING_LG, 32, COLOR_TEXT_MUTED)
	draw_placeholder_state_row(card_x+SPACING_LG, card_y+SPACING_LG+58)

	draw_action_button("Accept Request", card_x+SPACING_LG, card_y+182, 220, 58, .success)
	draw_action_button("Defer", card_x+SPACING_LG+240, card_y+182, 140, 58, .muted)
	draw_action_button("Reject", card_x+SPACING_LG+400, card_y+182, 160, 58, .danger)
}

draw_guest_management_view :: proc() {
	draw_view_shell("Guest Management", "Guest list, participation controls, and moderation placeholder.")
}

draw_settings_view :: proc() {
	draw_view_shell("Settings", "Application preferences and event-level options placeholder.")
}

draw_search_view :: proc() {
	draw_view_shell("Search", "Song / Album / Artist search placeholder.")
}

draw_now_playing_view :: proc() {
	draw_section_header("Now Playing", "Prototype - neutral placeholder content")

	main_x := SIDEBAR_WIDTH + MAIN_CONTENT_MARGIN
	main_width := WINDOW_WIDTH - SIDEBAR_WIDTH - 80

	art_size := i32(520)
	art_x := main_x
	art_y := i32(170)

	draw_card(art_x, art_y, art_size, art_size, COLOR_SURFACE)
	rl.DrawText("Album Cover Placeholder", art_x+116, art_y+(art_size/2)-14, 28, COLOR_TEXT_MUTED)

	info_x := art_x + art_size + 60
	rl.DrawText("Now Playing", info_x, art_y+40, 28, rl.Color{156, 173, 196, 255})
	rl.DrawText("Track Title - Artist Name", info_x, art_y+86, 42, COLOR_TEXT_PRIMARY)

	progress_x := info_x
	progress_y := art_y + 182
	progress_width := main_width - art_size - 80
	progress_height := i32(24)

	rl.DrawRectangle(progress_x, progress_y, progress_width, progress_height, rl.Color{47, 61, 80, 255})
	rl.DrawRectangle(progress_x, progress_y, (progress_width*35)/100, progress_height, rl.Color{104, 198, 255, 255})
	rl.DrawText("00:00", progress_x, progress_y+34, 24, COLOR_TEXT_PRIMARY)
	rl.DrawText("00:00", progress_x+progress_width-64, progress_y+34, 24, COLOR_TEXT_PRIMARY)

	controls_y := progress_y + 96
	button_w := i32(160)
	button_h := i32(64)
	gap := i32(28)

	draw_action_button("Play", info_x, controls_y, button_w, button_h, .success)
	draw_action_button("Stop", info_x+button_w+gap, controls_y, button_w, button_h, .danger)
	draw_action_button("Next", info_x+(button_w+gap)*2, controls_y, button_w, button_h, .primary)
}
