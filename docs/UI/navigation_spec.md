# Navigation Spec

## View inventory
Required views:
- now_playing
- queue_polling_requests
- guest_management
- settings
- song_album_artist_search

Optional view:
- dashboard_optional (omit from sidebar unless needed)

## Sidebar behavior
- Mouse-only interaction for prototype scope.
- One active item at a time.
- Active item controls main content render.
- Left sidebar remains persistent across views.
- Current implementation uses fixed clickable rectangles for each nav entry and updates `active_view`.

## Auth behavior
- Auth should occur before main application loads in the long-term design.
- Current prototype keeps a sidebar profile/logout entry only.
- Sidebar auth entry behavior in prototype:
  - Click profile tile toggles a local profile panel.
  - Panel shows profile details placeholder and logout placeholder action text.
  - No backend calls.

## URL/route note
This is a native single app, so no URL routing is required. Use in-memory `active_view` state.

## Future deep-link equivalent
If needed later, support startup flags (e.g., `--view queue_polling_requests`) to mimic deep-linking in desktop context.
