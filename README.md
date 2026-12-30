# Agent Toolkit

Reusable agent skills for planning, implementation, verification, and delivery.
The workflows produce concise readiness reports backed by source inspection,
checks, and independent review.

The repository is also an `agent-toolkit` plugin. Its shared Claude-compatible
manifest exposes the existing skill in Claude Code and Codex.

## Skills

| Skill | Purpose |
| --- | --- |
| [start-work](skills/start-work/SKILL.md) | Orchestrate scoped work with saved model roles, independent tests, risk-based review, and verified delivery. |

## Install as a plugin

After the plugin packaging is published to this repository, add its marketplace
and install the plugin using the client where you want to run it.

Claude Code:

```sh
claude plugin marketplace add JHNLWHD/agent-toolkit
claude plugin install agent-toolkit@agent-toolkit
```

Start a new Claude Code session, then invoke `/agent-toolkit:start-work` with
your task. For example:

```text
/agent-toolkit:start-work Plan this feature only. Identify the affected behavior,
acceptance criteria, dependencies, and unresolved decisions.
```

Codex:

```sh
codex plugin marketplace add JHNLWHD/agent-toolkit
codex plugin add agent-toolkit@agent-toolkit
```

Start a new Codex session and select the plugin's Start Work skill from the skill
picker. Use the invocation name that client displays. Plugin installation and
activation are separate from the provider/model role assignments below.

The plugin bundles `start-work`; the optional method integrations listed below
are installed separately. It contains no hooks, MCP servers, or model launcher.
Its manifest is [plugin.json](.claude-plugin/plugin.json); its marketplace entry
is [marketplace.json](.claude-plugin/marketplace.json). The marketplace source is
relative to the repository root and both clients use the same `skills/` files.

For local development before publication:

```sh
claude plugin validate --strict .claude-plugin/plugin.json
claude plugin validate --strict .claude-plugin/marketplace.json
claude --plugin-dir .
```

`--plugin-dir` loads this checkout for that session. To test the normal
marketplace install, replace `JHNLWHD/agent-toolkit` in the commands above with
the absolute path to this checkout. Marketplace and install commands change
the client's settings/cache; validation alone does not install the plugin.

If you already installed `start-work` as a standalone skill, keep that copy
separate while verifying the plugin. Disable or remove the old copy when you
choose the plugin as your active installation, so its older rules do not remain
available alongside the plugin. Installing the plugin does not update the
standalone copy.

## Install the standalone skill

Clone the repository with an account that has access.

```sh
git clone https://github.com/JHNLWHD/agent-toolkit.git
cd agent-toolkit
```

In Codex, ask the skill installer to install the package.

```text
Use $skill-installer to install start-work from
https://github.com/JHNLWHD/agent-toolkit/tree/main/skills/start-work
```

Agents without plugin support can install the complete `skills/start-work/`
directory through their supported skill mechanism. Keep the reference files
with `SKILL.md`.

Invoke the skill with the outcome and constraints you want.

```text
$start-work Plan this feature only. Identify the affected behavior, acceptance
criteria, dependencies, and unresolved decisions.
```

```text
$start-work Implement this ticket using the existing checkout. Give me the
readiness report, actual review coverage, and verification evidence.
```

```text
$start-work Review this branch against main and report its readiness.
```

Planning-only requests end with a plan. Standalone reviews end with findings
and a readiness report. Commit, push, publication, merge, and deployment follow
the user's explicit authority. Primary-task-only instructions take precedence.

## Workflow

1. The main chat defines the smallest scope, acceptance criteria, and technical
   decisions. It resolves saved role assignments and inspects critical paths.
2. The main chat implements when the implementer role inherits its model. When you
   assign a different model, that implementer takes the work that stands on its own
   and small settled fixes stay in the main chat. See [where execution runs](skills/start-work/references/orchestration.md#where-execution-runs).
   Risky plans get an independent challenge.
3. Prove the change on the real surface and run focused deterministic checks, with
   expected results from approved rules, worked examples, primary sources, or
   external contracts.
4. Use inline review to assess isolated low-impact work and one fresh independent
   reviewer for consequential changes. Add reviewers for a named risk,
   unresolved disagreement, or an explicit council request.
5. The main chat verifies the diff and evidence, resolves findings, and delivers
   at the authorized endpoint. Reassess the design after repeated failed cycles.

Planning reports use **Ready to implement**, **Needs decision**, or **Blocked**.
Review reports use **Ready**, **Changes required**, or **Blocked**, with actual
coverage: inline, one independent reviewer, or a requested council. Required
checks and material findings control readiness. Passing tests does not establish
formal approval, deployment, or user acceptance.

## Configure providers and models

The orchestrator uses the selected main chat. Implementer, reviewer, and support
roles can use any route the runtime supports, including the same provider/model
in separate fresh contexts. Provider diversity is optional.

Role settings use this precedence, highest first:

1. Explicit task instructions and follow-ups.
2. Target repository `.agent-toolkit.yaml`.
3. Global `$XDG_CONFIG_HOME/agent-toolkit/roles.yaml`, or
   `~/.config/agent-toolkit/roles.yaml` when the variable is unset or empty.
4. Built-in defaults: inherit the current main chat's provider and model.

For example, a project file can select inherited implementation and review:

```yaml
roles:
  implementer:
    provider: inherit
    model: inherit
  reviewer:
    provider: inherit
    model: inherit
```

To use your Claude setup or a mixed-provider setup, set each role's provider,
model, and optional `options` map to IDs/settings from the runtime catalog.
Each role override replaces the complete lower-priority assignment. See
[Model roles](skills/start-work/references/models.md#saved-role-assignments) for
validation and inheritance rules. Defaults require no file and configured
choices persist without a new selection round on every task.

The agent reads these files as instructions; the toolkit adds no executable
launcher or config-loading service. Installation alone does not create personal
settings, change the main chat's model, or grant a provider subscription. The
agent validates available routes and tools through the runtime before dispatch. An unavailable
selection is reported; it is not silently replaced by another provider.

## Modules

`start-work` is one installable skill. Its entry point loads the reference
modules needed for the requested task.

| Area | Module |
| --- | --- |
| Scope and authority | [Contract and permissions](skills/start-work/references/contract.md) |
| Planning depth and outcomes | [Planning](skills/start-work/references/planning.md) |
| Technical and scope challenges | [Planning challenge](skills/start-work/references/planning-council.md) |
| Code changes and verification | [Implementation](skills/start-work/references/implementation.md) |
| Risk-based review and reports | [Review policy](skills/start-work/references/council.md) |
| State, generated-input, and oracle checks | [Risk checks](skills/start-work/references/risk-checks.md) |
| Review method and evidence | [Local review rules](skills/start-work/references/reviews.md) |
| Git, PR, and release endpoints | [Delivery](skills/start-work/references/delivery.md) |
| Ticket plans and amendments | [Ticket records](skills/start-work/references/tickets.md) |
| Model preferences | [Model roles](skills/start-work/references/models.md) |
| Worker coordination | [Orchestration](skills/start-work/references/orchestration.md) |
| T3 Code tool behavior | [T3 runtime adapter](skills/start-work/references/runtimes/t3.md) |

## Runtime and method integrations

The workflow is provider-neutral. Role assignments select models; the runtime
adapter handles launch, communication, availability, and settings. T3 Code uses
the included adapter. Other runtimes use their supported native delegation and
capability rules. Cross-provider delegation requires a runtime that supports it.

Fresh independent reviewers assess the candidate against requirements and
standards. They may use the same provider/model as the implementer; the main
chat retains technical sign-off. Use a full council only when its added coverage
is justified or requested.

The workflow integrates with `mattpocock-skills:tdd`,
`mattpocock-skills:code-review`, and `ponytail:ponytail` through the installed
skill catalog. Those packages are installed separately. When an integration is
absent, the workflow uses the project's documented method and reports any
remaining evidence gaps.

## Validation and development

Package validation covers skill metadata, relative links and anchors, and
relocation to another installation path. Forward-tests have exercised synthetic
review decisions and planning fixtures. Record the actual cases and evaluator
identity for each update. Structural checks and simulated routes do not prove
live provider dispatch or end-to-end delivery.

Before changing a module, inspect its callers and run the affected behavior
checks. Keep model preferences and runtime mechanics in their respective
modules. New skills belong under `skills/<skill-name>/` with a `SKILL.md` entry
point and their required resources.

Run the behavior suite from the repository root. It uses your Claude quota, and
the fixtures are throwaway projects.

```sh
claude plugin eval . --scaffold --allow-tools Bash Write Edit --ablation none --no-publish
```

Each case is a directory under [evals](evals) with a prompt, a fixture, and graders.
See [Maintenance and packaging](skills/start-work/references/maintenance.md) for the
rest of the validation process.

The plugin uses the [Claude Code manifest format](https://code.claude.com/docs/en/plugins-reference),
which is also supported by [Codex plugin packaging](https://developers.openai.com/plugins/build/plugins#plugin-structure).
