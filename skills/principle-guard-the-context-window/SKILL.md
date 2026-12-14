---
name: principle-guard-the-context-window
description: "Apply when context is filling up — large outputs, long files, repeated reads, fan-out planning. Route bulk to subagents; keep summaries in the main thread, not raw payloads."
license: MIT
metadata:
  derived-from: pstack@0.14.4
  category: agents
  summary: "Every token has to earn its place. Send bulk output to subagents."
  when: "Large files, long outputs, or wide fan-out fill the context."
---

# Guard the Context Window

The context window is finite and non-renewable within a session. Every token that enters should earn its place.

**Why:** Context overflow degrades reasoning quality, creates compression artifacts, and halts progress. Unlike compute or time, context spent inside a session cannot be reclaimed.

**Pattern:**
- **Isolate large payloads.** Route verbose outputs, screenshots, and large documents to subagents. The main context gets summaries, not raw data.
- **Don't read what you won't use.** Read selectively based on relevance. If a file isn't needed for the current task, skip it.
- **Keep frequently used content inline.** Templates and references used on every invocation belong in the skill file, not in separate files that cost a read each time.
- **Size phases and cap scope.** Limit files per phase, set turn budgets, account for mechanism costs.

**The always-loaded side:**
- **Give always-loaded instruction files a hard size budget.** They are paid for on every turn of every session. Demotion to a skill is the default.
- **Promote a rule into them only after a recorded miss**: a case where the skill was available and the agent did not apply it.
- **Count tool schemas.** Every connected tool server's schemas cost prompt tokens, even when the server fails auth and none of its tools work. Disconnect what you do not use.
- **Keep the prompt prefix stable.** Changing the system prompt, tool list or early instructions mid-session invalidates the cache and makes every later turn cost full price.
