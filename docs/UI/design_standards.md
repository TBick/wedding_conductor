# Design Standards

## Visual direction
- Dark mode first.
- Visual language inspired by DJ/live-control surfaces + wedding planner clarity.
- Prioritize legibility and confidence over decoration.

## Core principles
- high_contrast_readability
- clear_hierarchy
- predictable_actions
- low_visual_noise
- consistent_spacing

## Token guidelines (prototype)
- Define color, spacing, and typography constants in one place.
- Use semantic token naming, not literal color names.
  - e.g., `surface_primary`, `surface_sidebar`, `text_primary`, `accent_action`

## Typography
- Headings: high contrast, large enough for at-a-glance operation.
- Body: minimum comfortable reading size for laptop and 1080p displays.
- Avoid decorative fonts in control surfaces.

## Components
Minimum standardized components:
- sidebar_nav_item (default/hover/active)
- section_header
- content_card
- progress_bar
- control_button (primary/secondary/destructive)
- profile_auth_tile

## Placeholder policy
Use neutral placeholders only in prototype screens.
Examples:
- "Track Title"
- "Artist Name"
- "Album Cover Placeholder"


## Implemented phase_3_primitives
- `draw_section_header(title, subtitle)` for consistent main headers.
- `draw_card(x, y, w, h, fill)` for bordered surface blocks.
- `draw_action_button(label, x, y, w, h, style)` for reusable button rendering.
- Semantic spacing tokens: `SPACING_SM`, `SPACING_MD`, `SPACING_LG`.
- Semantic color tokens: `COLOR_*` constants to avoid ad hoc color usage.


## phase_4_placeholder_states
All required views should visibly define these placeholder states in prototype mode:
- empty_state
- loading_state
- error_state
