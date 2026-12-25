# Orchestration

Start-work owns scope, coordination, evidence, and delivery. The current runtime
owns agent launch and communication. Method integrations follow
[Maintenance and packaging](maintenance.md#method-integrations).

## Launch

Before selecting workers, resolve [Model roles](models.md), including saved
assignments and task overrides. Verify the selected route before launch. Use
the review depth selected by [Planning challenge](planning-council.md),
[Implementation](implementation.md), or [Review policy](council.md).
Batch useful support work into bounded tasks and delegate it when it saves work
or adds evidence.
Use the existing checkout. Create or switch worktrees only when the user
requests them. Keep worker IDs and candidate identity with the evidence.
For Codex native children, use `spawn_agent` with `fork_turns: "none"` and wait
with the native completion tool. Follow the runtime's delegation rules.

When running in T3 Code, read the [T3 runtime adapter](runtimes/t3.md) before
selecting or launching workers. Other runtimes use their supported delegation
tools and capability discovery.

## Required implementer dispatch

Before the first execution edit, the main chat must invoke the runtime's launch
tool for the selected implementer. Execution includes code, tests, runtime
configuration, and behavioral workflow instructions, including small fixes and
review remediation. Route authorized rebases and conflict resolution through
the selected implementer before running them. Keep tightly coupled work with
one implementer, regardless of size.

Record the actual launch tool and returned worker/task ID with the evidence.
A role assignment, planned dispatch, or written brief is not a launch. If the
required tool or selected route is unavailable, complete permitted preparation
and report the blocker. Preserve the selection; do not execute the work inline.

The main chat may inspect sources, run checks, write plans and evidence, validate
results, and perform authorized delivery actions. It may edit inline only for
literal nonbehavioral copy, whitespace, or metadata, or when the user explicitly
requires primary-task-only execution. File type alone does not establish this
exception: workflow and permission instructions can change agent behavior.
Inline review is an assessment choice and grants no exception for execution edits.

This launch rule applies to the main chat. An assigned implementer executes its
own brief and returns the diff and checks; it does not launch another implementer
to fulfill the same assignment. It reports blockers to the orchestrator.

## Worker boundaries

Workers report to this orchestrator and perform their own work. One implementer,
the selected independent challenge/review, and useful bounded support are part of
this workflow. Additional implementation workers and parallel editing require
user authorization. Keep a coherent change with one implementer rather than
splitting tightly dependent edits into a relay of agents.

If any selected required worker is unavailable, complete permitted preparation
and report the missing capability. Preserve the selected route and actual review
coverage. Execution follows the dispatch rule above.

## Brief

Give every worker a self-contained brief with:

- Task, acceptance criteria, exclusions, and agreed test boundaries.
- Role, selected provider/model/settings, and required tools or input modalities.
- Repository, current branch/base, task-owned files, and pre-existing changes.
- Applicable instruction/spec/standards paths and the owning vendor skill.
- Allowed edits, tests, Git actions, external actions, and stopping conditions.
- The [waiting rules](#waiting).
- Required output: changed paths, actual checks and results, evidence locations,
  decisions, unresolved risks, and final candidate identity.

Keep implementation authority separate from commit, push, publication, merge,
and deployment authority. Internal worker messages are part of coordination;
this grants no permission to contact people or publish to external services.
Keep delivery actions with the coordinator unless their delegation is explicit.

Use the selected review policy's brief and evidence rules for challengers or reviewers.
Each worker must examine its required sources and verification boundaries.

## Waiting

Copy these rules into every brief; a worker sees only its brief.

- **Background anything over a minute.** Start long builds and suites with the
  runtime's background option, continue independent work, then end the turn. The
  completion event resumes it and replaces progress checks and `sleep`.
- **Watch hosted checks and deploys** with the runtime's watch, or with one
  command that exits when they settle, such as `gh pr checks <n> --watch --fail-fast`.
- **Diagnose before the second wait.** When a run logs retries or takes three
  times longer than expected, time one unit of it, such as a page, request, or
  suite. Fix or report the cause before letting a full run finish.
- **Bound every probe.** Give network and CLI probes closed stdin and a limit
  under 15 seconds, and run independent hosts in parallel. After one timeout,
  check DNS, authentication, or another route before trying again.

## Shared resources

Before edits, record task ownership and detect other active writers. Serialize
overlapping files, database setup, shared assets, and browser-test resources.
Use a separate local test database per concurrent task where supported. Preserve
other tasks' processes and changes. Do not create infrastructure to solve a
collision when serialization is enough.

## Verify and resolve

Read the returned diff and logs; compare each acceptance criterion with evidence.
Verify that required checks ran against the candidate being reviewed. Read UI
evidence when relevant. Reproduce material findings or inspect the supporting
path before accepting or rejecting them. Never equate tests with exhaustive
coverage, formal approval, deployment, or acceptance.

For authorized in-scope findings, launch a fresh selected implementer under the
[dispatch rule](#required-implementer-dispatch), with the confirmed findings and
current candidate. Verify affected checks, then follow
the [recheck policy](council.md#fix-and-re-check).
Follow the selected runtime's rules for fresh reviewer tasks.
Keep the prior reports in the local handoff. Report out-of-scope findings and
retain the authorized fix boundary.

Use the [review report](council.md#report) for implementation and code review.
