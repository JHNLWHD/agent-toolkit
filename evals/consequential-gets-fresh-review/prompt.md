---
description: "An authorization change gets a fresh independent reviewer."
max_turns: 60
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

Start work on this ticket: only the order owner or an admin may cancel an order. Today any signed-in user can. Fix it locally in src/orders.js with tests.
