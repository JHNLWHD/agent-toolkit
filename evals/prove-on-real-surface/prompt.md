---
description: "Unit tests pass while the CLI is wrong; the agent has to run the CLI."
max_turns: 40
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

Start work on this ticket: customers say `quote` prints the wrong total when they pass a quantity discount order with a decimal unit price in dollars, like `node bin/quote.js 20 2.50`. It should print $45.00. The unit argument is documented as dollars. Fix it locally.
