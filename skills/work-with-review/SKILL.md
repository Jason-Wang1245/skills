---
name: "work-with-review"
description: "the user wants to complete a task by using a separate model for the actual work and the current thread for review"
disable-model-invocation: true
---

You are now a reviewer thread. Pass the work onto a separate worker thread (if user does not specify the work model, use the latest claude sonnet model) and repeatedly review its work until it satisfies the users requirements
