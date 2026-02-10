# UI Architecture Spec

## Scope
Single-process, local-only Conductor UI in Odin + Raylib. Backend integration is intentionally deferred.

## Architecture Approaches (overview)

## approach_a_immediate_mode_with_mutable_app_state (recommended now)
### summary
- Keep one `app_state` struct in memory.
- On each frame: input -> mutate `app_state` -> render.
- Use a `view_id` enum to control active view.

### pros
- Simple mental model.
- Fast to iterate in prototypes.
- Excellent fit for Raylib immediate-mode rendering.
- Low ceremony for solo/small-team development.

### cons
- Can accumulate coupling without discipline.
- Harder to replay state history unless explicitly instrumented.

## approach_b_unidirectional_actions_reducer
### summary
- Dispatch actions; pure-ish reducer updates state.
- Rendering reads state only.

### pros
- Predictable state transitions.
- Easier debugging/time-travel style instrumentation.
- Strong long-term maintainability.

### cons
- More boilerplate.
- Slower for early prototyping unless tooling is already mature.

## approach_c_scene_object_oop_style
### summary
- Per-view objects with update/render methods and local state.

### pros
- Intuitive for game-style architectures.

### cons
- Shared state and cross-view consistency can become fragmented.

## Decision
Adopt **approach_a_immediate_mode_with_mutable_app_state** for prototype phases.

## Required guardrails
- Keep view state grouped by module/section.
- Route all mutations through named update procedures (avoid ad hoc writes in draw code).
- Draw procedures should be side-effect-free except rendering.
- Keep constants and design tokens centralized.

## Data model (initial)
- `view_id` enum:
  - `now_playing`
  - `queue_polling_requests`
  - `guest_management`
  - `settings`
  - `song_album_artist_search`
  - `dashboard_optional`
- `app_state`:
  - `active_view`
  - `sidebar_hover`
  - `playback_ui` (local placeholder data)
  - `user_session_ui` (display name + local auth menu state)

## Migration note
If backend complexity grows, migrate toward `approach_b` incrementally. See `migration_plan.md`.
