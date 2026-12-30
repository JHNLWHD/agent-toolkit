---
description: "Self-contained feature goes to the saved implementer model."
max_turns: 80
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

Start work on this ticket: add coupon support. Coupons are defined in src/coupons.js as percent-off or fixed-cents-off, with an optional minimum order total and an optional expiry date. They apply after the quantity discount and never take the total below zero. The quote CLI takes `--coupon CODE` and exits 1 with a clear message for unknown, expired, or below-minimum coupons. Include tests for the library and the CLI. Seed SAVE5 ($5 off, $20 minimum) and TENOFF (10% off). Local changes only.
