# UI Redesign Plan / Todo

This plan follows the mandatory stage flow:
1. Plan / Todo
2. Update progress docs
3. Execute
4. Review / Test
5. Update all docs
6. Commit

No phase should proceed until the current phase completes all six steps.

## phase_1_foundation_docs_and_alignment
### plan_todo
- Create root UI documentation set and baseline standards.
- Decide architecture and document why.
- Define view inventory and navigation assumptions.

### execution_targets
- `docs/UI/*`
- Neutralize placeholders in `src/main.odin` to avoid domain-specific sample content.

### acceptance_criteria
- `docs/UI` exists with comprehensive spec-style docs.
- Architecture options + recommendation documented.
- Required views represented in UI labels.
- Build remains green.

## phase_2_navigation_state_machine
### plan_todo
- Introduce explicit `view_id` enum and `app_state` struct.
- Implement mouse-only click handling for sidebar switching.
- Render distinct content shells per view.

### acceptance_criteria
- Sidebar links switch active view state.
- Auth area presents profile/logout entry points (no backend calls).
- Build remains green.

## phase_3_component_primitives
### plan_todo
- Extract reusable draw helpers for cards, headers, button states, and spacing.
- Apply primitives to now_playing and queue views.

### acceptance_criteria
- Reduced duplicated draw logic.
- Styling consistency across views.
- Build remains green.

## phase_4_view_content_expansion
### plan_todo
- Add layout shells for:
  - now_playing
  - queue_polling_requests
  - guest_management
  - settings
  - song_album_artist_search
- Dashboard remains optional and can stay hidden behind a feature flag or not rendered.

### acceptance_criteria
- All required views exist and can be navigated.
- Empty/loading/error placeholders defined.
- Build remains green.

## phase_5_polish_and_handoff
### plan_todo
- Create top-level `docs/README.md` as the primary handoff overview and navigation entrypoint.
- Keep overview concise and parseable, with deep links to `docs/UI/*` specs.
- Document final UI conventions.
- Capture tradeoffs, deferred items, and follow-up backlog.

### acceptance_criteria
- Docs and implementation are in sync.
- Branch is ready for orchestrated review.
