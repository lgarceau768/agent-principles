---
name: principle-explain-the-number
description: "Apply when you are about to measure, or to trust, report, or act on a number you measured: a speedup, a regression, a throughput, a latency, or an eval result. Find what limits it, and rule out that it measured something other than the work you think."
license: MIT
metadata:
  derived-from: pstack@0.15.51
  category: verification
  summary: "Know what bounds a measured number and what else it could be measuring."
  when: "You are about to quote a speedup, latency, throughput or eval score."
---

# Explain the Number

A number you cannot explain is not yet a result.

**Why:** A measurement can look like progress while it measures errors, skipped work, a cache, or noise. The number travels without that context unless you attach it.

## The pattern

- **Write the decision before you run.** Name the result that would change it, and the noise floor. Stop when the run-to-run spread is larger than the effect.
- **Ask "why not double?"** Name the resource or code path that bounds the result, from a profile or counters taken during a run. A guess from reading the code is not a limiter.
- **List what else the number could be measuring** (errors, skipped or cached work, code that never ran, an untuned side, noise, a piece too small to matter) and rule out each one with evidence.
- **Keep the run count, the spread, and the limiter with the number.**

For an eval result, ask whether every run did the task, whether the gap holds across trials and models, and whether the scenario matters.

## The test

Every number you report carries its run count, its spread, and its limiter, and you can name the alternative explanations you ruled out.

Related: [Freeze the yardstick](../principle-freeze-the-yardstick/SKILL.md), [Verify the verifier](../principle-verify-the-verifier/SKILL.md).
