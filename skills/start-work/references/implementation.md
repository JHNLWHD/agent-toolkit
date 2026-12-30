# Implementation

Use this module for authorized execution edits or rebases after [Planning](planning.md).
[Where execution runs](orchestration.md#where-execution-runs) decides whether the
main chat or a launched implementer does the work; the orchestrator retains
technical sign-off either way. For ticket work, also read [Ticket records](tickets.md).

## Implement

1. Use the existing repository checkout; a separate Git worktree requires an
   explicit user request for the task. Confirm the branch/base when applicable
   and existing user changes, including untracked files. Preserve unrelated
   work and existing worktrees. Trace the relevant behavior and callers before
   editing.
2. For a stateful workflow, or risk from input combinations, command order, or a
   doubtful test oracle, apply the matching part of [Risk checks](risk-checks.md).
   Put its rules, methods, and expected results in the brief when launching a worker.
3. Follow the project runtime instructions. For installed-tool work, inspect
   supported CLI commands before proposing changes to that tool's source.
   Before reusing a running service, verify its checkout and environment.
4. Route features and behavior-changing fixes to `mattpocock-skills:tdd`; keep
   mechanical edits proportionate. Resolve material unanswered choices before
   dependent work, and the skill's availability through
   [Method integrations](maintenance.md#method-integrations).
   Derive expected results from approved rules, worked examples, or a trusted
   external contract; one copied from the implementation cannot verify it. Test
   actual request/form boundaries and controlled stale or concurrent operations
   when relevant.

## Prove it

Run the project's check command and exercise the changed behavior the way its
user reaches it. Use the project's `verify` skill when it has one. Keep the
command output or screenshot as evidence; "it compiles" and a worker's summary
are not passes. For a bug, show the same repro failing before and passing after.

Required project checks must cover the candidate under review. Missing checks and
pre-existing failures need explicit evidence. If a required check exists only as
prose, or the project has no scripted way to exercise the behavior, say so once in
the report and suggest a hook, CI gate, or `verify` skill. Adding one is separate
work that needs the user's go-ahead.

The candidate is ready for [Review policy](council.md) when the scoped changes
and required checks are available for the same pinned surface.
