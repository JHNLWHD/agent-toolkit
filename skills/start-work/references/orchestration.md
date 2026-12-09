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

## Worker boundaries

Workers report to this orchestrator and perform their own work. One implementer,
the selected independent challenge/review, and useful bounded support are part of
this workflow. Additional implementation workers and parallel editing require
user authorization. Keep a coherent change with one implementer rather than
splitting tightly dependent edits into a relay of agents.

If a selected required delegated role is unavailable, complete permitted
preparation and report the missing capability. Preserve the selected route;
do not silently take over its work. Proportionate inline work or an explicit
primary-task-only request uses the main chat, with actual review coverage stated.

## Brief

Give every worker a self-contained brief with:

- Task, acceptance criteria, exclusions, and agreed test boundaries.
- Role, selected provider/model/settings, and required tools or input modalities.
- Repository, current branch/base, task-owned files, and pre-existing changes.
- Applicable instruction/spec/standards paths and the owning vendor skill.
- Allowed edits, tests, Git actions, external actions, and stopping conditions.
- Required output: changed paths, actual checks and results, evidence locations,
  decisions, unresolved risks, and final candidate identity.

Keep implementation authority separate from commit, push, publication, merge,
and deployment authority. Internal worker messages are part of coordination;
this grants no permission to contact people or publish to external services.
Keep delivery actions with the coordinator unless their delegation is explicit.

Use the selected review policy's brief and evidence rules for challengers or reviewers.
Each worker must examine its required sources and verification boundaries.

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

For code work, fix small confirmed in-scope findings in the primary task when
efficient. For larger fixes, launch a fresh selected implementer with the
confirmed findings and current candidate. Verify affected checks, then follow
the [recheck policy](council.md#fix-and-re-check).
Follow the selected runtime's rules for fresh reviewer tasks.
Keep the prior reports in the local handoff. Report out-of-scope findings and
retain the authorized fix boundary.

Use the [review report](council.md#report) for implementation and code review.
