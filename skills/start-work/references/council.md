# Review policy

The orchestrator owns technical sign-off. Inspect the actual diff, critical
callers, independent test expectations, and results. A worker summary or a green
suite alone does not establish that the requested behavior is correct.

## Select review depth

Use proportionate inline review for isolated low-impact changes with clear
requirements and sufficient checks, including copy, formatting, and mechanical
edits. Record the reason and actual coverage. Use one fresh independent reviewer
for consequential changes or material uncertainty, including:

- Authorization, sensitive data, server writes, or external side effects.
- Concurrency, lifecycle transitions, migrations, imports, or recovery.
- Public civic facts, shared navigation, accessibility, or cross-cutting UI.
- Release/deployment automation or a consequential release candidate.

Use additional reviewers for a specific uncovered risk, an unresolved factual
disagreement, or an explicit user request. State the added purpose before
dispatch. An explicit council uses the agreed membership; it is not the default
for every code change. Project review requirements and user scope overrides
still apply. A primary-task-only request keeps execution inline and reports
independent review as unperformed.

Resolve [Model roles](models.md) and follow [Orchestration](orchestration.md).
Each independent reviewer starts fresh and works read-only. Supply the agreed
requirements, standards, pinned candidate, exclusions, and raw evidence without
the implementer's or orchestrator's proposed verdict. Reviewers inspect the
code and sources themselves before reading peer conclusions. Each applies both
Standards and Spec under [Local review rules](reviews.md).

## Readiness criteria

Select applicable criteria before dispatch and record reasons for exclusions.
Required evidence that is missing stays Unverified.

| Criterion | Required evidence |
| --- | --- |
| Requirements | Acceptance criteria mapped to inspected behavior or checks |
| Correctness | Relevant normal, failure, and boundary paths inspected |
| Regression protection | Affected callers traced; tests use independent expected results |
| Verification | Required commands and results tied to the candidate and environment |
| Security and data safety | Applicable permissions, synchronization, and state integrity checked |
| Maintainability | Existing patterns used and complexity proportionate to the need |

Add criteria for affected risks. UI work covers responsive layout, keyboard and
interaction states, accessibility, and actual screenshots. APIs cover contracts,
authorization, validation, and errors. Migrations cover integrity, compatibility,
recovery, and reruns. Scripts cover permissions, partial failures, exit status,
and repeatability. Assess the affected behavior, not a whole-app checklist.

Reviewers mark required criteria Pass, Needs work, or Unverified with evidence.
A finding about behavior needs a file and line, and a failing run (test, repro, or
command output) where one is cheap; otherwise label it unproven. Report at most
five Optional findings. No findings is a valid result.
The orchestrator validates every actionable finding against requirements, code,
or reproduction. Classify findings by consequence, retaining Standards/Spec:

| Severity | Meaning |
| --- | --- |
| Critical | Security exposure, data loss, or widespread failure |
| Major | Required behavior fails or a significant regression exists |
| Moderate | A concrete defect or acceptance gap requires correction |
| Optional | A deferrable improvement or polish suggestion |

Keep original reports and record accepted, rejected, duplicate, and unresolved
findings with evidence. A reviewer cannot expand approved scope by treating an
unselected recommendation as a requirement. Resolve factual disagreements from
sources or probes; ask the user only for a material business decision.

## Verdict

- **Ready** requires the selected review coverage to be complete, all applicable
  required criteria to pass, required checks on the candidate, and no unresolved
  Critical, Major, Moderate, or material evidence-backed objection.
- **Changes required** means the assessment is complete and a confirmed defect
  or required behavior failure needs correction.
- **Blocked** means required evidence, assessment, capability, or a material
  decision is missing, stale, unavailable, or unresolved. This takes precedence
  when the missing assessment prevents a complete verdict; list known defects too.

For multiple reviewers, preserve each assessment and reconcile objections with
evidence. A majority vote or a numeric score cannot dismiss a confirmed defect.
Ready describes the stated coverage: inline, one independent reviewer, or the
requested council. It does not claim formal approval, deployment, or acceptance.

## Fix and re-check

For authorized implementation, fix validated in-scope defects with the smallest
change, preferring deletion or narrowing over new helpers, options, or caches.
Add a regression test when you can name the realistic regression that existing
checks miss. Run affected checks. If review fixes meaningfully grow the change,
stop and check with the user. Standalone review ends with findings.

A changed candidate invalidates clearance of its affected behavior. Pin the
new surface. For a narrow fix, obtain a fresh assessment of the fix, affected
callers, and named counterexamples. Preserve valid evidence for unchanged areas.
Repeat full review when scope, architecture, interfaces, shared state, or risk
changes materially, or project/user rules require it. New evidence on unchanged
code needs reassessment of the affected criteria, not an automatic full council.
Use the runtime's fresh-task rule for delegated rechecks.

After two unsuccessful fix/recheck cycles, stop dispatch and reassess scope,
assumptions, design, and the test oracle. Simplify or split within authorized
scope and record what changed before further review. If the same obstacle
remains without a supported new approach, report Changes required or Blocked
and the next decision. Keep cumulative cycles across turns and handoffs; do not
restart the count or launch repeated councils with the same unresolved premise.

## Report

Lead with delivered behavior, verdict, and actual coverage. Include acceptance
evidence, required checks, confirmed findings and disposition, gaps, reviewed
candidate, and the next authorized action. Link local detailed records.

Record provider/model/options, scope, candidate, actual checks, and assessments
for each independent reviewer. For multiple reviewers, retain a criterion matrix.
Use counts only when the records establish them; identify unknown totals. A
single reviewer or inline review does not need a three-seat matrix. Preserve the
distinction between local review, hosted review, and formal approval.
