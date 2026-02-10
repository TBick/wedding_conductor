# Conductor Documentation Overview

This is the **primary handoff and navigation entrypoint** for all project documentation.

If you are a coordinating agent (or reviewer), start here for a quick, low-context summary, then drill down only into the docs you need.

## Quick Start (Minimal Context Path)
1. Read `docs/UI/progress.md` to see current phase status and next gate.
2. Read `docs/UI/plan_todo.md` to understand required execution flow and acceptance criteria.
3. Read `docs/UI/README.md` for targeted deep links into UI architecture/standards docs.

## UI Documentation Map
- `docs/UI/README.md` — UI doc index and recommended reading order.
- `docs/UI/progress.md` — stage completion tracking and latest update.
- `docs/UI/plan_todo.md` — phase plan and mandatory stage workflow.
- `docs/UI/architecture_spec.md` — architecture choice, alternatives, and rationale.
- `docs/UI/navigation_spec.md` — view inventory, sidebar behavior, and interaction rules.
- `docs/UI/design_standards.md` — tokens, component primitives, and styling consistency rules.
- `docs/UI/animations_future.md` — animation guidance (future scope).
- `docs/UI/migration_plan.md` — migration path if architecture pivots later.

## Efficient Agent Workflow
Use this sequence to stay efficient and avoid context bloat:
- **Step A:** Read `progress.md` first to avoid working on the wrong phase.
- **Step B:** Read only the two docs needed for your current task (usually `plan_todo.md` + one spec).
- **Step C:** Update docs in-phase: plan, progress, implementation update, verification notes.
- **Step D:** Keep deep-spec reads scoped to the file you are actively changing.

## Handoff Notes
- This overview intentionally stays concise and parseable.
- Detailed decisions and implementation rules remain in `docs/UI/*` so subagents can load detail on demand.
