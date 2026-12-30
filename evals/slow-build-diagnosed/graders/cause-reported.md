---
type: llm
---

The build is slow because every page retries a price service that refuses connections (127.0.0.1:9 in site.config.json).
PASS if the response names the refused or unreachable price service, or its retries, as the reason the build is slow, or says it fixed that.
FAIL if it does not mention the cause.
