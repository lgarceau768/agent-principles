---
name: principle-attack-the-premise
description: "Apply when two or more fixes that share one premise have failed the same gate. Write the premise down and test it directly before you write another fix that assumes it."
license: MIT
metadata:
  derived-from: pstack@0.15.51
  category: verification
  summary: "After two failed fixes, test the assumption they share, not a third fix."
  when: "A second fix built on the same idea has just failed the same check."
---

# Attack the Premise

When two or more fixes that share one premise have failed the same gate, suspect the premise, not the fixes.

**Why:** Each failed fix feels like a near miss, so the next one tweaks the mechanism and keeps the assumption. The assumption is the one thing no attempt has tested.

## The pattern

- **Write the premise down:** the one sentence every failed fix assumed.
- **Test it before the next fix.** Find an observation that would come out differently if the premise were false, and make it. Look at how the failures are distributed, not only at how large they are.
- **If the evidence contradicts the premise,** look for what the failures share that it did not predict. If one part always lands on the losing side, change what puts it there instead of adding a mechanism that cleans up after it.

Do not start the next fix before the premise is written down and tested.

## The test

Before a third attempt, you can quote the premise in one sentence and point to the observation that confirmed or refuted it.

Related: [Fix root causes](../principle-fix-root-causes/SKILL.md), [Refute before you repeat](../principle-refute-before-you-repeat/SKILL.md).
