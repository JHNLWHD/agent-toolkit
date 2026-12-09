# Planning challenge

Use this module when [Planning](planning.md#select-planning-depth) calls for an
independent challenge. The orchestrator owns the plan and synthesis. Start one
fresh read-only challenger using the [reviewer assignment](models.md). Add a
specialist or council only for a named uncovered risk or the user's request.
Provider or model diversity is optional. Follow [Orchestration](orchestration.md).

## Challenge the draft

Supply the contract, draft plan, source paths, constraints, acceptance criteria,
and verification proposal. The challenger reads relevant sources and examines:

- Technical fit: domain boundaries, callers, integration, permissions, state,
  failure paths, dependencies, recovery, and independent test expectations.
- Scope: whether the approach meets the user's need, whether a smaller solution
  exists, and whether exclusions and acceptance criteria are observable.

Report concrete objections, consequences, sources, alternatives, and missing
decisions before reading peer assessments. Planning challengers make no source
edits, branch/worktree changes, database setup, or external writes. The
orchestrator gathers authorized probes when needed.

## Reconcile and finish

Validate objections against sources or bounded probes. Record each material
objection as resolved, rejected with evidence, or unresolved; keep the original
assessment. Resolve technical matters within existing authority. Ask the user
for material business choices with a concrete recommendation. A challenger
cannot silently enlarge an approved requirement.

Combine related plan changes before a recheck. If a consequential objection
repeats without new evidence, reassess the approach before another dispatch.
Use [Planning outcomes](planning.md#finish-planning) with actual coverage:
single-owner, one independent challenge, or requested council. Readiness needs
verified material assumptions and no unresolved consequential objection or
decision. Missing required challenge evidence produces Blocked. A plan-only
request still ends with the plan; readiness does not authorize implementation.
