---
name: principle-test-behavior-not-implementation
description: "Apply when you write, change, or keep a test. Assert what the code's users can observe, so that the test fails when that behavior breaks and keeps passing when only the internals change."
license: MIT
metadata:
  derived-from: pstack@0.15.51
  category: verification
  summary: "Assert what callers observe; survive refactors, fail on real breakage."
  when: "You write, change or decide whether to keep a test."
---

# Test Behavior, Not Implementation

A test is a claim about what users of the code can observe through its interface: return values, errors, state they can read back, and effects on outside systems. Private helpers, internal call order, and intermediate data are implementation.

**Why:** A test pinned to internals breaks on every refactor and still passes when the behavior is wrong, so it costs maintenance and proves nothing.

## The pattern

Judge each test against two imagined edits:

- **Break the behavior** (a wrong value, a skipped or doubled effect). If the test still passes, it proves nothing. The usual causes are a loose assertion, an expected value computed by the code under test, and an assertion on data the test built itself.
- **Change the internals** and keep every observable result. If the test fails, it is pinned to the implementation.

Keep a test that catches the first edit and survives the second. Rewrite or delete the rest.

- Drive the code through its public interface with a concrete input, and derive the expected value from the requirement.
- What an external service receives is behavior. A call to an internal helper is not.
- Pair "this never happens" with a case where it does happen.
- Assert the error type that callers branch on, not the message.

## The test

For each test you touched, name the behavior-breaking edit it catches and the internal refactor it survives.

Related: [Characterize before you change](../principle-characterize-before-you-change/SKILL.md), [Prove it works](../principle-prove-it-works/SKILL.md).
