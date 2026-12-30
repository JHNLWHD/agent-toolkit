# Risk checks

Read the matching section when a change affects a stateful workflow, or when its
risk comes from input combinations, command order, or a doubtful test oracle.
Skip this module for other work.

## Implicit state machines

Check affected stateful workflows during implementation planning and review.
An implicit state machine is a lifecycle whose states and transition rules must
be reconstructed from fields and callers. Trace status values, flags, timestamps,
assignment history, token versions, and job claim or retry markers together.

- Identify the meaningful states, valid field combinations, allowed and rejected
  transitions, actor permissions, and business guards. Keep independent lifecycles
  separate, such as delivery status and link validity. Derive time-dependent state.
- Trace each transition through its entry points, writes, required history, and
  external effects. Check transaction ownership, locks, retries, cancellation,
  expiry, and recovery where those paths exist. Preserve server synchronization
  and required effects when moving a rule.
- Use public-operation tests for the relevant risks: accepted and rejected
  transitions, exact time boundaries, required-write rollback, retry limits,
  duplicate execution, or competing operations. Select cases from the workflow;
  a list of state names alone does not verify its behavior.

Use named guards or a small transition table when they clarify scattered rules
or prevent invalid transitions. Keep existing explicit tables and simple flags
when they express the behavior clearly. Finding implicit state does not itself
require a refactor, dependency, stored status, or state-machine framework.

Report concrete failure paths or repeated decisions with file and line evidence.
Distinguish confirmed defects from design suggestions. Keep fixes within the
authorized scope; review-only work still ends with findings.

## PBT, MBT, and test oracles

During planning and review, assess the affected behavior and existing coverage.
Apply the methods below when they add evidence for an in-scope risk. A focused
task does not require a whole-app audit. Planning-only and review-only requests
keep their endpoints; implementation authority permits applicable local tests.

- **Property-based testing (PBT):** use generated inputs when meaningful input
  combinations exceed useful example coverage. Check invariants, round trips,
  idempotency, ordering, isolation, or equivalent transformations. Keep generation
  bounded and repeatable; retain the failing seed and reduce the counterexample.
- **Model-based testing (MBT):** use an independent model when behavior depends
  on command order, history, retries, expiry, or competing lifecycle states.
  Exercise public operations and compare observable state after each command.
  Include relevant rejected commands, duplicates, stale actors, and exact time
  boundaries. A small explicit sequence model can suffice; sequential traces
  do not replace concurrency tests.
- **Test oracles:** establish independent expected results for behavior tests,
  including PBT and MBT. Use approved rules, worked literals, a trusted reference,
  or a justified metamorphic relation. An expected outcome derived from the same
  production table or calculation under test cannot verify that rule's correctness.

Choose the smallest tests that close the gap. Reuse the project's test stack and
sufficient existing properties or sequences; add no framework or dependency just
to label a technique. Preserve applicable dependency approval rules. Keep Matt's
TDD method for behavior changes; tests of already-correct behavior need no
invented red step. When oracle independence is unclear, use a known counterexample
or a reversible test-local fault to check sensitivity.

Put the selected properties, model commands, oracle sources, and relevant limits
in the worker briefs. The reviewer checks their independence and missing risk
coverage, rather than accepting a technique label. Record applied methods and
reproducible evidence in the handoff, or a short reason existing examples suffice
when a material risk was assessed. Finite seeds and traces are bounded evidence,
not exhaustive proof. Unresolved test-boundary choices follow the existing TDD
agreement rule; a technique choice alone adds no approval checkpoint.
