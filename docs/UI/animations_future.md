# Future Animation Recommendations (Out of Scope for Current Plan)

Animations are intentionally out of current implementation scope.

## If added later, prefer
- short, purposeful transitions (100-200ms) for view and state changes.
- fade/slide combinations that communicate hierarchy.
- no animation that blocks critical controls.

## Architecture impact
- Add optional `ui_transition_state` in `app_state`.
- Keep animation logic in update pass; render reads computed interpolated values.
- Avoid animation-specific branching spread across many draw calls.

## Performance guidance
- Target stable frame pacing before adding motion.
- Disable or reduce motion via runtime setting when accessibility features are introduced.
