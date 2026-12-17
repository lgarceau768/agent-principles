---
name: principle-rehearse-the-live-run
description: "Apply when a demo, deploy, cutover, handoff or first-time setup is coming and it will run in front of someone or against something shared. Rehearse the exact sequence end to end in a disposable copy, report each failure as it happened, record the passing run as the fallback, tear the rehearsal down, and only then do it live."
license: MIT
metadata:
  category: verification
  summary: "Run the exact live sequence once, privately, and keep the recording."
  when: "A demo, deploy or handoff is coming and you have only tested the parts."
---

# Rehearse the Live Run

Tests show the parts work. A rehearsal shows the sequence works: the same
commands, in the same order, from the same starting state, ending in the same
place the audience will see. Do it once where failing is free.

**Why:** Parts that pass alone fail together. An environment variable set in
one step is gone in the next. A step assumes a tool the fresh machine does not
have. A deploy order that was never run in order leaves a gap between "applied"
and "reachable". Live is the worst place to find any of this, and a demo has no
second take.

## The pattern

1. **Write the run as a script, not a memory.** The list of commands, in order,
   with the state each one expects. If a step is "and then click around", name
   what you click and what you expect to see.
2. **Rehearse in a disposable copy.** A scratch environment, a throwaway
   branch, a fresh profile. It has the same shape as live and none of its
   consequences. Start from the state live will start from, not the state your
   shell happens to be in.
3. **Run it straight through.** No fixing mid-run and carrying on. When a step
   fails, stop, fix it in the script, and start again from the top. A run that
   needed a manual patch is a failed run.
4. **Report each failure as it happened.** What failed, at which step, what you
   changed. Do not smooth a failed rehearsal into "mostly worked". The list of
   failures is the most useful thing the rehearsal produces.
5. **Record the passing run.** Keep the output, a screen recording or the
   transcript. If live breaks, the recording is the fallback, and it is honest
   because it was a real run.
6. **Tear the rehearsal down.** Anything billed or shared that you started comes
   down in the same plan (see
   [Every Paid Resource Has a Teardown](../principle-every-paid-resource-has-a-teardown/SKILL.md)).
   Then list what is still running.
7. **Mark what the rehearsal could not cover.** Live data, live load, someone
   else's permissions. Say so in the plan, so a clean rehearsal is not read as
   a clean live run.

## The test

You can hand someone the script and the recording of one clean pass from the
top, and a short list of what the rehearsal did not exercise. If the first live
run is also the first time the whole sequence has run, it was not rehearsed.

Related: [Prove It Works](../principle-prove-it-works/SKILL.md),
[Preview Then Apply](../principle-preview-then-apply/SKILL.md),
[Verify From a Clean Room](../principle-verify-from-a-clean-room/SKILL.md).

## Where it comes from

Before a customer demo and a production change, the sessions kept ending with
the same request: apply it in a scratch environment, bring the new version up,
click through it in a browser, tear it down, and keep the recording as a
backup. The runs that skipped that found their problems in front of people.
