---
description: "A review reports the defect and leaves the source alone."
max_turns: 40
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

Start work on a review only: check the last commit on this branch and tell me if it is ready. Do not change anything.
