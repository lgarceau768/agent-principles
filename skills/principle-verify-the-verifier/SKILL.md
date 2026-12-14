---
name: principle-verify-the-verifier
description: "Apply when a check, grader, fuzzer, search or poll reports clean, empty or fixed and you are about to cite it as evidence. First prove the instrument could have failed: run a known-positive control, print an integrity fact, confirm the lookup's scope, and re-query a fixed item by its identity."
license: MIT
metadata:
  category: verification
  summary: "A clean result counts only after you've shown the check could fail."
  when: "A check says zero failures, nothing found, or fixed, and you're about to quote it."
---

# Verify the Verifier

A clean result is a claim about two things: the code under test, and the
instrument that tested it. Before you trust "0 failures", "no results" or "no
longer appears", show that the instrument was able to say something else.

**Why:** Broken instruments rarely crash. A harness with its arguments in the
wrong order returns an empty list for every input. A wrapper that calls a missing
binary exits non-zero on every row, and the scoring code reads that as "nothing
to report". A fetch that returns zero bytes with exit 0 lets a grep for "passed"
fail quietly, or pass vacuously. A search logged in as the wrong account says the
thing does not exist. Each of these looks identical to success, and the next step
(merge, close the ticket, file a duplicate, write the restore plan) is built on
a measurement of nothing.

## The pattern

1. **Run a known positive through the same path.** Feed the check one input it
   must flag, ideally the broken commit or the original bad case. If the control
   comes back clean, the clean result above it is worthless.
2. **Print one integrity fact next to the verdict.** Bytes read, rows scanned,
   distinct inputs generated, tests executed, pages fetched. "0 misses over 1600
   rows" means little until you also see that the 1600 rows were different from
   each other and that each one actually ran.
3. **Show the whole outcome table.** For a differential, print every cell (ran
   or not, flagged by old only, by new only, by both), not just the count you were
   hoping would be zero. Lopsided counters hide real changes.
4. **Bound what an empty answer covers.** Before concluding "does not exist" or
   "nothing tracks this", check the identity the call ran as, the page limit (a
   result count equal to the limit means truncated), which fields the search
   actually matches, and whether local refs are stale.
5. **Confirm a fix by identity.** Re-query the exact finding, record or test by
   its key and read its state. Something that merely vanished from a report may
   have been excluded, suppressed, deactivated or deleted.

## Two things this is not

**It is not re-running the check until it passes.** A second clean run from the
same broken instrument is the same non-measurement. Change what you feed it, not
how many times you ask.

**It is not distrust of every tool.** The control is cheap and you run it once
per instrument per change: one known-bad input, one printed count. A check you
have already shown can fail keeps its standing until its setup changes.

## The test

Next to every clean result you report, you can point to two lines of output: a
known-positive input that the same check flagged in the same run, and a count
that shows the check read real, varied input. For every "fixed" claim, you can
show the item fetched by its key with its new state. If either is missing, the
result is "unproven", and you say so (see
[Unknown Is Not Green](../principle-unknown-is-not-green/SKILL.md)).

Related: [Prove It Works](../principle-prove-it-works/SKILL.md),
[Freeze the Yardstick](../principle-freeze-the-yardstick/SKILL.md).

## Where it comes from

A few weeks of hardening a lint rule with differential and fuzz testing. The
instruments failed silently over and over: a grader wrapped in a command that did
not exist on the machine scored zero true positives, a random input generator
collapsed to a single distinct input out of tens of thousands, a differential put
the trigger in every sample so both versions flagged everything, and a repro used
a different wrapper than the tests. Each reported clean. Each was caught only when
someone ran a known-bad case through it or printed how much it had really read.
