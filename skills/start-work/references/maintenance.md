# Maintenance and packaging

The installable unit is the complete `start-work/` directory. `SKILL.md` routes
tasks to reference modules. Each module owns its named phase or policy and
reaches shared rules through relative links. Keep the skill's directory layout
when copying it into a personal skills repo or installing it elsewhere.

The repository also packages this directory as the `agent-toolkit` plugin.
Keep one copy of the skill files. Plugin manifests and marketplace catalogs
live at the repository root; standalone skill installation still copies only
the complete `start-work/` directory. Plugin version is owned by its manifest.

## Method integrations

Resolve `mattpocock-skills:tdd`, `mattpocock-skills:code-review`, and
`ponytail:ponytail` by name from the current skill catalog. Ponytail's level is
a separate choice from its catalog name. Keep implementations with their own
packages. If a method integration is absent, use the project's documented test
or review method within the same scope and report the missing integration.
Required review coverage, evidence, permissions, and readiness gates still
apply. An assessment that lacks required evidence stays Unverified.

Worker execution requires the matching runtime's delegation tools and available
model routes. An unavailable required worker follows the capability rules in
[Orchestration](orchestration.md). Model and provider preferences are localized
in [Model roles](models.md). T3-specific tool behavior is in the
[T3 runtime adapter](runtimes/t3.md).

## Write for current models

Give the reason with a rule, so the model can judge the cases it does not name.
State each rule in one module and link to it. Before adding a line, check that it
changes behavior: delete it if the model, the runtime, or the project's files
already supply it. Put anything only some tasks need behind a link that says when
to read it. A rule that must never fail belongs in a hook, deny rule, or CI gate.
Re-audit on each new model generation. Use `mattpocock-skills:writing-for-agents`
when available.

## Validate before distribution

Run the installed skill-creator validator when available, and the behavior suite
in the repository's `evals/` directory when working from the plugin checkout.
Compare results with the previous version, look at which cases flipped, and add a
case when a real task exposes a failure. Verify every local link and heading anchor.
Copy the skill folder to a temporary location and verify those links again.
Inspect for absolute installation paths, credentials, private project content,
and generated handoff or evaluation artifacts. Distribute only owned skill files.

For plugin packaging, validate both JSON manifests with the target client's
validator. Verify the marketplace source resolves to the plugin root, its name
matches the plugin manifest, and each declared skill path resolves within that
root. Check actual client discovery and the packaged skill bytes when available.
Repeat after copying the distributable files to a temporary location. Record
client versions and distinguish discovery/validation from installation,
activation, and a live model run. No plugin test grants authority to change a
personal installation or publish the package.

For a forward-test, record the evaluator's actual provider/model separately
from simulated scenario roles. An evaluator may exercise planning decisions
under an explicit test-model selection. Report which production roles and
runtime paths were exercised and which were simulated.

Preserve runtime and dependency boundaries when editing modules. Read the
affected callers and check each route's completion criteria. A future repo may
add its own installation guide, license, and release process. Perform repo
creation, commits, pushes, or publication under their own explicit authority.
