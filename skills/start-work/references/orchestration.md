# Orchestration

Start-work owns scope, coordination, evidence, and delivery. The current runtime
owns agent launch and communication. Method integrations follow
[Maintenance and packaging](maintenance.md#method-integrations).

## Launch

Before executing or launching a worker, resolve [Model roles](models.md), including
saved assignments and task overrides. Verify the selected route before launch. Use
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

## Where execution runs

Execution means code, tests, runtime configuration, behavioral workflow
instructions, and authorized rebases or conflict resolution. Resolve the
implementer role, then choose:

- **It resolves to the main chat's own provider, model, and options** (the
  default). The main chat executes. It already holds the contract and the traced
  code; a copy of the same model would start from a lossy summary of both.
- **It resolves to anything else.** Launch that implementer for work that stands
  on its own in a brief, before its first execution edit. Record the launch tool
  and returned worker/task ID; a role assignment or a written brief is not a
  launch. If the route is unavailable, complete permitted preparation and report
  the blocker without substituting another route.
  Make the edit in the main chat when the needed files are already read, the fix
  is settled, and the brief would take longer to write than the edit. This covers
  most one-spot fixes and review fixes: a fresh worker would first rebuild context
  the main chat already has. When unsure, launch.
- **The user requires primary-task-only work.** The main chat executes.

Keep tightly coupled work in one context. A separate worker earns its handoff
when the piece needs little of this context and returns a compact result:
independent research, a separate ticket, a black-box check, or a fresh review.
The main chat may always edit literal nonbehavioral copy, whitespace, or metadata.

An assigned implementer executes its own brief and returns the diff and checks.
When the main chat executes, its own inspection is self-review; consequential
work still gets the fresh reviewer in [Review policy](council.md#select-review-depth).

## Worker boundaries

Workers report to this orchestrator and perform their own work. One implementer,
the selected independent challenge/review, and useful bounded support are part of
this workflow. Additional implementation workers and parallel editing require
user authorization.

If a selected required worker is unavailable, complete permitted preparation,
report the missing capability, and state the actual review coverage.

## Brief

Give every worker a self-contained brief with:

- Task, acceptance criteria, exclusions, and agreed test boundaries.
- Role, selected provider/model/settings, and required tools or input modalities.
- Repository, current branch/base, task-owned files, and pre-existing changes.
- Applicable instruction/spec/standards paths and the owning vendor skill.
- Allowed edits, tests, Git actions, external actions, and stopping conditions.
- The [waiting rules](#waiting) when the work includes builds, suites, or network calls.
- Required output: changed paths, actual checks and results, evidence locations,
  decisions, unresolved risks, and final candidate identity.

Keep implementation authority separate from commit, push, publication, merge,
and deployment authority. Internal worker messages are part of coordination;
this grants no permission to contact people or publish to external services.
Keep delivery actions with the coordinator unless their delegation is explicit.

Use the selected review policy's brief and evidence rules for challengers or reviewers.
Each worker must examine its required sources and verification boundaries.

## Waiting

Copy these rules into any brief that runs builds, suites, or network calls; a
worker sees only its brief.

- **Wait on the command, not on `sleep`.** The main chat or a background worker
  starts anything over a minute in the background and resumes on its completion
  event. A foreground worker runs it in the foreground with a long enough timeout,
  because ending its turn stops the commands it left in the background.
- **Diagnose before the second wait.** When a run logs retries or takes three
  times longer than expected, time one unit of it, such as a page, request, or
  suite. Fix or report the cause before letting another full run finish.
- **Bound every probe.** Give network and CLI probes closed stdin and a limit
  under 15 seconds. After one timeout, check DNS, authentication, or another route
  before trying again.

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

Fix authorized in-scope findings [where execution runs](#where-execution-runs). A
launched implementer starts fresh with the confirmed findings and current
candidate. Verify affected checks, then follow the [recheck policy](council.md#fix-and-re-check).
Follow the selected runtime's rules for fresh reviewer tasks.
Keep the prior reports in the local handoff. Report out-of-scope findings and
retain the authorized fix boundary.

Use the [review report](council.md#report) for implementation and code review.
