---
name: start-work
description: Orchestrate scoped engineering work with configurable model roles, focused verification, and risk-based review. Use for /start-work, ticket planning or resumption, feature implementation, or continuing PR work. Planning-only and review-only requests retain their endpoint.
---

# Start Work

The main chat owns the contract, technical sign-off, evidence, and delivery
boundary. Launch the selected implementer before execution under the
[dispatch rule](references/orchestration.md#required-implementer-dispatch).
Any supported provider can implement or review. User
instructions and explicit primary-task-only limits take precedence.

## Workflow

1. Read [Contract and permissions](references/contract.md) for every task.
   Establish the outcome, scope, evidence, authority, and completion criteria
   from the request, sources, and current state. Read [Model roles](references/models.md)
   to resolve global defaults, project overrides, and explicit task assignments.
2. For planning, implementation preparation, or resumption, read
   [Planning](references/planning.md). It selects single-owner planning or the
   risk-based independent challenge. A planning-only request ends with the plan
   and its readiness report. For standalone code review, continue at step 4.
3. For authorized execution edits or rebases, read
   [Implementation](references/implementation.md) and
   [Orchestration](references/orchestration.md) before execution.
   Use the existing checkout and preserve unrelated changes. Apply the dispatch
   rule even to small fixes and behavioral workflow instructions.
4. For code implementation or standalone code/PR review, read
   [Local review rules](references/reviews.md) and select the applicable
   [Review policy](references/council.md). Focus deterministic checks on independent
   expected results; use a fresh reviewer for consequential work.
   Standalone review ends with findings and readiness at the requested endpoint.
5. For an authorized delivery action, read [Delivery](references/delivery.md).
   Complete the applicable planning and review gates before dependent delivery.
   Honor explicit scope overrides and report actual coverage.

A material unresolved decision or missing required evidence stops dependent
work. Continue useful independent authorized work. Use `ponytail:ponytail` at
full level when available unless the user selected another level or turned it off.

## Report

Give progress updates about findings, decisions, and blockers. Select relevant
tool fields and preserve required source and visual inspection. Lead planning
with its plan outcome and code work with its verdict and actual review coverage.
Include observed verification, remaining gaps, candidate identity, and the next authorized action
when applicable. Follow the project's local handoff convention.

When maintaining or preparing this package for a repo, read
[Maintenance and packaging](references/maintenance.md) and [Behavior checks](eval.md).
