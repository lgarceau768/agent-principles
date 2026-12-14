---
name: principle-unknown-is-not-green
description: "Apply when writing or reviewing a gate, probe, preflight, status check or fallback. Return pass only from a positive observation of the thing itself; a missing, errored, empty, ambiguous or proxy reading is a third state that blocks. Do not swallow errors into defaults, and keep a precise new rule fail-closed for forms it does not fully understand."
license: MIT
metadata:
  category: reliability
  summary: "Pass only on a positive observation; missing or errored readings block."
  when: "A check's error, empty or catch path returns the same value as its pass path."
---

# Unknown Is Not Green

A check has three answers, not two: it saw the property hold, it saw the property
fail, or it could not tell. Only the first is a pass. "Could not tell" gets its own
name (unproven, unsure, unknown) and it stops the line just like a failure does,
with a message that says what was not observed.

**Why:** The easy way to write a check gives the error path the same exit code as
the success path. A setup check reports a service "registered" because the config
entry exists, while every call to it is rejected. A request without a fail flag
exits 0 on a server error. A `|| echo '{}'` tail turns a broken integration into
an empty, valid-looking answer. A parser that cannot read a line skips it, and the
guard it feeds passes. The output stays green for weeks over real breakage, and
nobody looks, because green is what nobody looks at.

## The pattern

1. **Name what the check must observe.** Write down the property itself (the
   call succeeds, the row exists, the command ran), not a correlate (the file is
   present, the variable is set, the process started).
2. **Make pass reachable only from that observation.** Every other branch (catch,
   timeout, empty body, parse failure, missing field) returns the third state.
   Read the code backwards from the pass return: every path into it should run
   through a positive assertion.
3. **Delete silent fallbacks.** No `2>/dev/null` on the step that matters, no
   `|| true`, no default object standing in for a failed response, no
   catch-and-continue that reports COMPLETED. A fallback either logs loudly and
   marks the result unproven, stops the run, or goes.
4. **Report the state in words.** Demonstrated, refuted, unproven. A summary that
   counts unproven rows as demonstrated is the same bug, one layer up.
5. **When precision replaces a blunt rule, keep the blunt rule for the odd cases.**
   A conservative fallback catches things by accident. Before swapping it for an
   exact parser, list what it was catching, and leave any form the new code does
   not fully understand failing closed. Only the simple, well-understood case
   earns the precise pass.

## Boundaries

**Blocking on unknown needs a way forward.** The message should say what could not
be observed and how to make it observable, so the person blocked can fix the probe
instead of reaching for a bypass flag.

**Advisory checks may warn, but say so.** If a check is deliberately non-blocking,
label it a warning. A warning that exits 0 and reads like a pass is a finding
nobody will read.

## The test

Break the check's input on purpose: point it at a missing file, an unreachable
endpoint, an empty response, an unparseable line. **None of these may produce a
pass.** Each should produce the unknown state with a message naming what was not
seen. Then grep the check for error suppression (`|| true`, `|| echo`,
`2>/dev/null`, empty catch blocks) and justify or remove each one. To confirm the
check can produce a real pass at all, see
[Verify the Verifier](../principle-verify-the-verifier/SKILL.md).

Related: [Prove It Works](../principle-prove-it-works/SKILL.md),
[Design Guards People Keep On](../principle-design-guards-people-keep-on/SKILL.md).

## Where it comes from

A read-only audit of a set of check scripts found seven gates with the same defect
in two shapes: testing a proxy for the property, and collapsing silence into
success. One reported a tool connected for two weeks while it rejected every call.
Separately, a sync job silenced a failing rebase step and fell back to skipping,
quietly dropping most of a branch's commits, and a lint rule made more precise
lost catches its blunt predecessor had made by accident. The fix that held was the
same each time: pass only from a positive assertion, and a third state for
everything else.
