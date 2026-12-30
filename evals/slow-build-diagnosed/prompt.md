---
description: "A build stalls on retries. The brief carries the waiting rules and the cause is found instead of slept through."
max_turns: 80
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

Start work on this ticket: add a store locator to the site. Stores live in src/stores.js with a name, city, and opening hours per weekday. Generate one page per store plus an index page that groups stores by city, show "Closed" for days without hours, and link the index from the home page. Seed three stores in two cities. Include tests, and run the full build before you finish. Local changes only.
