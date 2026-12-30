# Local review rules

These rules supplement vendor review skills. User instructions and project
rules take precedence. Keep the vendor files unchanged so plugin updates can
replace them safely.

Use `mattpocock-skills:code-review` as the source for Standards and Spec review
criteria, standards discovery, and its smell baseline when available. Resolve
method integrations through [Maintenance and packaging](maintenance.md#method-integrations).
The rules below adapt
its execution and evidence requirements to local permissions and dirty changes;
they do not define a second review method. Apply the project's severity-first
reporting rule while identifying each finding's axis.

## Code review

Follow [Review policy](council.md) for review depth, readiness criteria, verdicts,
fix cycles, and reporting in implementation and standalone review. For
implementation, review after required checks and before completion or PR delivery.
Each selected reviewer applies both of Matt's axes itself. Publishing
comments, requesting hosted review, and submitting approval remain separately
authorized actions. Low-impact documentation work needs proportionate inline
review; consequential workflow or permission guidance follows the risk policy.

For initial review, select the complete candidate surface. A single-commit comparison is
sufficient only when that commit is the whole requested surface. In a mixed
checkout, give the reviewer a verified task-only candidate or explicit scope
manifest; preserve unrelated changes and identify dependencies on them.
Rechecks pin the final candidate and use the review policy's affected-surface
or full-review scope, including relevant callers and named counterexamples.

Give the reviewer Matt's review skill, the spec, standards, pinned comparison,
relevant untracked paths, and permission limits. Apply its review criteria within
these local execution rules. Supply requirements and raw evidence without the
coordinator's or implementer's proposed verdict or earlier review conclusions.
Keep the full review log local and include a concise result in the handoff.

Validate findings against the candidate. When implementation is authorized, follow
[Fix and re-check](council.md#fix-and-re-check) for confirmed defects. Record the evidence for a rejected finding.

Read [Risk checks](risk-checks.md) when the candidate changes a stateful workflow
or its risk comes from input combinations, command order, or a doubtful oracle.

Review evidence records the base/head or WIP manifest, reviewer, findings and
disposition, and checks actually run. A changed candidate invalidates prior
clearance of affected behavior under the recheck policy. A delegated review is
distinct from self-review, hosted Codex review, and formal GitHub approval.
Publish the report only when authorized, then read
back the saved report and verify that it names the reviewed head.

## Pin the requested surface

PR and branch reviews cover committed changes. Work-in-progress reviews cover
committed, staged, unstaged, and relevant untracked files. Honor a request
limited to staged or unstaged changes. Inspect both versions when a staged
defect has an unstaged correction.

Resolve an available base with `git rev-parse --verify '<ref>^{commit}'` and pin
the current HEAD SHA. Use discoverable PR or branch metadata when no base is
supplied. Use HEAD for local-only changes. Ask only when the comparison remains
ambiguous. An invalid base stops that comparison.

| Surface | Inspection |
| --- | --- |
| Committed changes | `git diff <base-sha>...<head-sha>` and `git log <base-sha>..<head-sha> --oneline` |
| Staged changes | `git diff --cached <head-sha>` |
| Unstaged changes | `git diff` |
| Relevant untracked files | `git ls-files --others --exclude-standard`; read each selected file |

Check `git status --short` before and after review. An empty committed diff does
not make a dirty checkout empty. Refresh affected evidence when HEAD or the
working state changes. Preserve all existing local changes.

## Use the available evidence

Read `docs/agents/issue-tracker.md` when it exists. Otherwise use the supplied
spec and repository issue or PR metadata. A missing setup file does not block
review. If no spec is available, report that gap and complete the Standards
pass. Ask for a missing spec only when it prevents a material conclusion.

Apply both axes for each council seat. Additional reviewer agents beyond the
council require explicit authorization.

## Stop at the authorized endpoint

Review alone authorizes findings. Apply fixes, submit a review, or perform Git
delivery actions only when the user requests them. Order findings by severity
and include file/line references. Distinguish self-review from independent approval.
