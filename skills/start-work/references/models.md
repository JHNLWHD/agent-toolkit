# Model roles

Keep OpenAI as the primary model for coordination, planning, architecture,
implementation, test design, defect fixes, and final decisions. Preserve the
user's selected OpenAI model. Support delegation supplements that work.
Explicit model choices override these preferences. A primary-task-only request
controls delegation and preserves the selected provider/model. Record actual
model identity for every role. Report a mismatch with a required model before
dependent work and follow the runtime's availability rules.

## Support tasks

Use non-OpenAI models through OpenCode for bounded work with clear inputs and
observable results. Batch related operations into a useful task. A trivial
command can stay with the primary model when dispatch adds more work than it saves.

These are initial experiment choices to evaluate on scoped tasks.

| Task | Preferred candidate | Required result and boundary |
| --- | --- | --- |
| Git inspection | `opencode/glm-5.3-flash-free`, `low` | Branch/base, status, scoped diff, and conflicts. Read-only. |
| Shell operations | `opencode/glm-5.3-flash-free`, `high` | Bounded commands, exit status, output, and resulting local state. Follow existing project and action permissions. |
| Test execution | `opencode/deepseek-v4.1-flash-free`, `high` | Run the agreed checks on the pinned candidate. Return exact commands, results, failure evidence, and resource conflicts. |
| Screenshot inspection | `opencode/nemotron-3.5-super-vl-free`, `medium` | Inspect actual images at named viewports/states. Report visible defects with image paths and locations. |

Confirm each model and setting against the live catalog before dispatch.
Discovery, setting names, and unavailable-model handling follow
[Orchestration](orchestration.md) and the matching runtime adapter.
Report unavailable required workers under those rules.

For screenshot work, verify image input and access to the actual screenshot.
Verify browser or capture tools separately if capture is delegated. The browser
operator may capture images for another model to inspect. A model's vision
support alone does not establish browser access. Follow the runtime's browser rules.

Worker briefs permit only the actions needed for the task. Git inspection leaves
the index, checkout, refs, and remote unchanged, including no staging or stashing.
Any Git writes require explicit authorization for the action and its delegation.
Test runners execute checks; OpenAI owns changes to test design and application
code. Keep shared file and test-resource ownership with the coordinator.

## Council model selection

The user selects the council models for each task from the runtime's available
models. Before council dispatch:

1. Discover available model IDs, providers, and supported settings through
   [Orchestration](orchestration.md) and the matching runtime adapter. Follow
   its discovery refresh rules. If discovery is unavailable, report the gap
   and stop council dispatch; a saved preference is not an available-model list.
2. Show the available choices, the current primary model, and the required roles
   below. Ask the user to assign one model to each unassigned role. A suggested
   assignment needs the user's selection before launch.
3. Check that the selected models are available and distinct. Resolve duplicate
   or ambiguous choices with the user before launch. Record the selected model
   IDs and settings in the council brief and local handoff.

| Role | Selection rule |
| --- | --- |
| OpenAI plan owner and coordinator | Preserve the user's current primary model. |
| Technical planning challenger | User-selected model distinct from the plan owner and scope challenger. |
| Scope planning challenger | User-selected model distinct from the plan owner and technical challenger. |
| Code reviewers 1, 2, and 3 | Three user-selected models distinct from each other and from the coordinator and implementer models. |

All council models may be OpenAI models. Use distinct underlying models with
verified model IDs. Different agents, providers, aliases for the same model, or
reasoning settings alone do not create model diversity. Keep fresh reviewers
and challengers even when all selected models use the same provider.

Reuse the user's role assignments for the same task, including re-checks and
handoffs. Ask only for missing assignments or a replacement the user must
choose. A new task requires its own selection. If too few distinct models are
available, report Blocked with the missing roles. Keep pending choices as Needs
decision and stop dependent council work. Continue independent authorized work.
Never silently substitute a model or fill multiple roles with the same model.

The [Planning council](planning-council.md) and [Review council](council.md) own
their membership, independence, readiness, and reports. Explicit primary-task-only
or reduced-reviewer instructions retain their scoped reporting rules.

## Evaluate the experiment

Record the actual provider/model/variant, task, candidate, useful results,
verification, elapsed time or usage when available, and required rework. Judge
support models by observed results. Change role preferences only from that
evidence or user direction; keep the OpenAI primary and permissions intact.
