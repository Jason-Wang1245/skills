---
name: "code-simplify"
description: "attempt to simply the code if possible"
disable-model-invocation: true
---

Now do a pass through the uncomitted changes and look for any simplification opportunities (result in net less code). We want to avoid overdefensive validations that are already asserted ahead of time or result in acceptable errors downstream. We want to avoid overly generalized functions or small one-time-use helpers. We want to avoid tests that are redundant or not valuable enough. There may be none. If so, just say so.
