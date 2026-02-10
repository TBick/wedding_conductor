# Migration Plan: Mutable App State -> Action/Reducer Model

This plan applies if the UI grows and mutable-state complexity becomes hard to manage.

## trigger conditions
- frequent regressions from cross-view state coupling
- hard-to-reproduce state bugs
- need for deterministic replay/debugging

## migration_stages
1. Introduce an `action` enum and central `dispatch(action)` function.
2. Move existing mutation logic behind `dispatch` while keeping current state structs.
3. Extract a reducer-like update layer (`next_state = reduce(state, action)`).
4. Keep rendering API unchanged so visuals do not require a rewrite.
5. Gradually enforce pure mutation boundaries and test action handlers.

## compatibility strategy
- Maintain same `view_id` and component rendering functions.
- Keep old helper wrappers during transition to minimize churn.
