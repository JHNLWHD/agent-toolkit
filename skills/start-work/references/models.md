# Model roles

The current main chat is the **orchestrator**. It owns scope, acceptance criteria,
technical decisions, inspection of critical paths, and final sign-off. Follow
[Required implementer dispatch](orchestration.md#required-implementer-dispatch)
for execution, including small fixes. Keep tightly coupled work with one
implementer. The selected provider does not change these responsibilities.

## Saved role assignments

Before assigning workers, read the existing role files in this order. No file is
required, and reading settings grants no authority to create or change them.

1. Global defaults: `$XDG_CONFIG_HOME/agent-toolkit/roles.yaml`, or
   `~/.config/agent-toolkit/roles.yaml` when `XDG_CONFIG_HOME` is unset or empty.
2. Project overrides: `.agent-toolkit.yaml` at the target repository root.
3. Explicit role assignments in the current task and its follow-ups.

Higher entries in this list are overridden by later entries for the same role.
Other applicable instructions and permission limits still apply. For work across
repositories, resolve project settings separately for each repository. Record
which source supplied each effective role. Reuse assignments on resumption;
re-read a file if it changes and apply later user instructions before dispatch.

These files are data read by the agent. They are not an executable launcher,
shell script, credential store, or authorization policy. Use this format:

```yaml
roles:
  implementer:
    provider: inherit
    model: inherit
    options: {}
  reviewer:
    provider: inherit
    model: inherit
    options: {}
  support:
    provider: inherit
    model: inherit
    options: {}
```

Each provided role replaces the complete lower-priority assignment, including
its options. Require both `provider` and `model`; `options` is an optional map
and defaults to empty. Reject unknown roles or fields, duplicate YAML keys,
non-mapping values, and incomplete assignments before dependent dispatch. Report
the file and affected role; do not repair it or silently use a lower-priority
assignment. An invalid file prevents dependent worker selection until resolved.

`inherit` means the current orchestrator's provider or model, never a previous
task's selection. Both omitted roles and the example above use the current
provider/model with inherited runtime settings. Inheritance of the model is
valid only on the current provider. An explicit different provider requires an
explicit model. An explicit model with `provider: inherit` uses the current
provider. Empty options preserve runtime defaults; supplied options override
those defaults only through the runtime's supported mechanism.

To select Claude, OpenAI, OpenCode, or a mix, replace the relevant role's provider
and model with IDs supported by the current runtime. Labels in conversation are
preferences until resolved to supported IDs. A saved assignment does not prove
availability. Resolve availability and settings through
[Orchestration](orchestration.md) and its runtime adapter before launch. Report
unavailable selections and continue independent work; preserve the selection
until the user changes it. A project assignment cannot switch the model already
running the main chat or grant tools, subscriptions, or cross-provider access.

## Role boundaries

| Role | Responsibility |
| --- | --- |
| Orchestrator | Define the smallest scope and independent expected results; inspect critical code and evidence; decide readiness. Uses the main chat. |
| Implementer | Trace callers, implement the agreed behavior, add focused tests, and return the actual diff and verification. |
| Reviewer | Assess the pinned candidate against requirements and standards in a fresh context. Read-only except for the assigned local report. |
| Support | Perform bounded research, test execution, source comparison, or image inspection when useful. Return observable evidence. |

An implementer may use any configured provider. Escalate a difficult problem to
the orchestrator for technical investigation or a revised approach instead of
repeatedly delegating the same failing brief. Test execution workers return
failures; changing tests or application code needs an authorized implementer.
Git inspection workers remain read-only unless a specific write is authorized.
Image inspection requires actual images and image input; capture also requires
the runtime's browser or device tools.

## Independent review assignments

Use the saved `reviewer` assignment for consequential work under
[Review policy](council.md). A fresh reviewer may use the same provider and model
as the implementer. Fresh context and an independent assessment are required;
provider diversity is optional and does not itself establish independence.

For an explicit council, agree its size and any extra role assignments from
available routes, asking only for missing choices. Reuse existing valid choices.
Use separate fresh reviewers, and record the actual provider/model/options for
each. Keep unsupported choices pending without silent substitution. A new task
uses the saved defaults and its own overrides; it does not require a new model
selection ceremony.

Record useful findings, rejected or duplicate findings, verification, rework,
and actual usage or duration when available. Evaluate provider choices from
observed results; do not infer quality or cost savings from model names.
