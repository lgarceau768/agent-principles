---
name: principle-fix-root-causes
description: "Apply when debugging. Trace each symptom to its root cause and fix it there; reproduce first, ask why until you reach it, resist nil-check guards that silence crashes."
license: MIT
metadata:
  derived-from: pstack@0.14.4
  category: verification
  summary: "Reproduce, ask why until you reach the cause, and fix it there."
  when: "Debugging, especially when a nil check would make it go away."
---

# Fix Root Causes

When debugging, do not paper over symptoms. Trace every problem to its root cause and fix it there.

**Why:** Symptom fixes accumulate. Each workaround makes the system harder to reason about, and the real bug remains. Root-cause fixes are slower upfront but reduce total debugging time.

**Pattern:**
- Reproduce first (if you can't reproduce it, you can't verify your fix)
- Ask "why" until you hit the root cause
- Resist the urge to add guards (adding a nil check to silence a crash is a symptom fix)
- If a workaround needs a paragraph-long comment to justify it, the code is wrong (fix the code, not the comment)
- Check for the pattern, not just the instance (grep for the same pattern, fix all instances)
- When stuck, instrument. Don't guess (add logging, read the actual error)
- After the patch works, name the change that introduced the failure. Diff against the last known good version and point to the commit or config change.
- Leave a local repro (a test, a script, a command) so the next person can see the failure without the original setup
- When the same bug shape could exist elsewhere, see [Fix the Whole Class](../principle-fix-the-whole-class/SKILL.md)

**Restart bugs: suspect state before code**

Code doesn't change between runs. State does. When something "fails after restart," suspect stale persistent state first: config files, caches, lock files, serialized state. If clearing a state file restores behavior, prioritize state validation as the fix.
