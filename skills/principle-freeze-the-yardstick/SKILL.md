---
name: principle-freeze-the-yardstick
description: "Apply when about to run any experiment, benchmark, eval or A/B whose result will be judged afterwards. Write down the success criterion, grader, held-out set and predicted number first, freeze them in code, and run the untreated control through the same harness. If a frozen rule proves wrong, fix it openly and rescore everything."
license: MIT
metadata:
  category: verification
  summary: "Fix the grader, the held-out set and your prediction before you look at results."
  when: "You are about to run a benchmark, eval or comparison and say what improved."
---

# Freeze the Yardstick

Decide how you will judge an experiment before you run it. Write down what
counts as success, the exact grading rule, the data you will hold out, and the
number you expect along with how you got it. Freeze those in code, so changing
them later shows up as a change. Run the untreated version through the same
harness, and report the comparison pair by pair.

**Why:** Once results are in, every judgement call bends toward the answer you
hoped for. A grading rule gets read generously, an eval question leaks into the
training data, a tiny eval's noise reads as signal, and a missing control hides
that the benchmark was easy all along. Without a prediction written down first,
any number looks plausible and nothing gets learned from the gap.

## The pattern

1. **Write the criterion and the prediction.** One line for what success means.
   One number you expect, with the arithmetic behind it (a hardware ceiling, an
   expected hit rate, a baseline plus the effect you think you will get).
2. **Freeze the grader in code.** The grading function lives in the repo with
   tests, and results record which grader version scored them.
3. **Hold out the eval set and enforce it.** Keep the held-out rows separate
   from anything used to build or tune, and add a check (a test, a hash, a
   commit hook) that fails if any of them appear in training or prompt data.
4. **Run the control.** Push the untreated baseline, and the cheapest
   alternative, through the identical harness on the identical rows.
5. **Report paired results.** Per item: wins, losses and ties against the
   control, plus a significance check. Report held-out and development sets
   separately, never as one combined score.
6. **Decompose before acting.** Break the headline number into its parts before
   picking a lever. A cost that is mostly cache traffic will not move with a
   model swap.

## Amending a frozen rule

Sometimes the frozen grader is plainly wrong. Keeping a known bug is no better
than quietly fixing it to flatter the result. Make the narrow fix, add the
failing case as a regression test, rescore every saved result with the new
version, and record both numbers along with the fact that the fix came after
you saw outcomes.

## The test

Before the run, the repo holds a committed criterion, a prediction with its
derivation, a grader with tests, and a check that fails on held-out leakage.
After the run, the report shows the control on the same rows, paired wins and
losses, and the prediction next to the result. Any rule change is visible in
history with both old and new scores.

See also [Unknown is not green](../principle-unknown-is-not-green/SKILL.md) and
[Models propose, code verifies](../principle-models-propose-code-verifies/SKILL.md).

## Where it comes from

A run of fine-tuning and prompting experiments on a small eval. One held-out
question was found already inside the training data; a strict grader turned out
to have a bug after an attempt was inspected, which turned an apparent two out
of ten into one; and the improvement only meant something once the untuned base
model ran on the same questions and lost nearly every pair. Throughput runs
on a cloud notebook went better when the expected number was written down,
with its arithmetic, before the measurement.
