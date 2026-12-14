---
name: principle-make-operations-idempotent
description: "Apply when designing commands, lifecycle steps, or processing loops that run amid crashes, restarts, and retries. Converge to the same end state regardless of partial prior runs."
license: MIT
metadata:
  derived-from: pstack@0.14.4
  category: reliability
  summary: "Running it twice, or after a crash, ends in the same state."
  when: "Designing commands, startup steps, or retry loops."
---

# Make Operations Idempotent

Design operations so they converge to the correct state regardless of how many times they run or where they start from. Every state-mutating operation should answer: "What happens if this runs twice? What happens if the previous run crashed halfway?"

**Why:** Commands, lifecycle operations, and processing loops run where crashes, restarts, and retries are normal. If partial state changes the next run's outcome, every restart becomes a debugging session.

**The pattern:**
- Convergent startup: scan for existing state, clean stale artifacts, adopt live sessions
- Content-based cleanup: compare by content equivalence, not creation order
- Self-healing locks: use PID-based stale lock detection
- Idempotent scheduling: failed work respawns cleanly, fresh input regenerated after each cycle

**The test:**
1. What happens if this runs twice in a row?
2. What happens if the previous run crashed at every possible point?
3. Does re-execution converge to the same end state?

If any answer is "it depends on what state was left behind," the operation needs a reconciliation step.

**After an ambiguous failure, look before you redo.** A parse error on the output, a timeout, a worker that vanished mid-run, or two identical requests a second apart all leave the same question open: did the side effect land? Check first (is the PR open, is the row there, did the message send), then redo only what is missing. Retrying blind is how one comment becomes three.

**Multi-stage pipelines resume.** A run that takes minutes or hours should detect which stages already finished and pick up from the first incomplete one, so a stray Ctrl-C costs nothing. It should also refuse to start a stage whose inputs are incomplete, such as a review nobody finished, instead of running on half the data.
