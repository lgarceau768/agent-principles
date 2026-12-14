---
name: principle-independent-adversarial-review
description: "Apply when a non-trivial change is built and about to be marked ready, approved or merged. The author's checks share the author's blind spots, so run independent reviewers with one fixed lens each and cold context, demand ranked evidenced findings, and cap repair rounds before handing the owner options."
license: MIT
metadata:
  category: verification
  summary: "Have reviewers who don't share your context each attack the change from one angle."
  when: "A change is done and you are about to call it ready."
---

# Independent Adversarial Review

Before a non-trivial change ships, have it attacked by reviewers who did not
write it and do not know why the author believes it works. Give each reviewer
one fixed lens, give them only the change itself, and ask for findings they
can back with a file, a line, or a failing input.

**Why:** An author's own tests, fuzzing and self-review are generated from the
author's model of the problem, so they miss exactly what the author missed. A
fix that repairs one code path passes the author's checks while a sibling path
with the same bug stays broken. A fuzz run that reports zero misses over
millions of inputs only covers the shapes its generator can produce. A single
generalist reviewer, especially one fed the author's reasoning, tends to agree
with it.

## The pattern

1. **Pick lenses that match the risk.** Common ones: fake or vacuous tests,
   blast radius (what else shares this behaviour), security, product behaviour
   (does it do what the user asked), and a red team trying to break it. One lens
   per reviewer; a reviewer told to check everything checks little.
2. **Start them cold.** Give each reviewer the diff or the PR and its persona.
   Leave out the plan, the author's notes and the debugging story. A review must
   not inherit the assumptions it is meant to test.
3. **Ask for ranked, evidenced findings.** Each finding names a location and the
   evidence: a failing input, a caller, a quote from the ticket. Unranked lists
   of opinions get skimmed and ignored.
4. **Widen the generator, then probe by hand.** When the evidence is the author's
   fuzz or differential run, the reviewer adds the token classes and shapes the
   author's generator never emits, and hand-writes a few inputs aimed at exactly
   what the change touched. Power-check the harness against a known-broken
   commit so "zero misses" means something.
5. **Have the findings re-verified.** A finding that drives a fix gets a quick
   refutation pass first, and each repair round gets a fresh review rather than
   the author's word that it is fixed.
6. **Cap the repair rounds.** After three to five rounds on a fix that resists
   perfection, stop. Report the measured residual risk and offer the owner
   options: accept, split, re-scope, or drop. Free up any queue the change is
   blocking while they decide.

## Boundaries

**Small, mechanical changes do not need a panel.** A rename or a version bump
gets an ordinary review. Scale the number of lenses to the blast radius.

**Independent means independent.** A second pass by the same agent with the same
context is a reread. Use a fresh context, and where it matters a different
model or a human.

## The test

Before you call the change ready, you can point to findings from at least two
reviewers who received only the change and one lens, each finding either fixed,
refuted with evidence, or accepted by the owner. If the evidence includes
fuzzing, at least one input came from someone other than the author.

Related: [refute before you repeat](../principle-refute-before-you-repeat/SKILL.md),
[verify the verifier](../principle-verify-the-verifier/SKILL.md),
[budget the reviewer's attention](../principle-budget-the-reviewers-attention/SKILL.md).

## Where it comes from

Over several months, fixes and agent-written PRs were routinely sent through
three or four persona reviewers with no task context before merge. They caught
sibling user paths a one-path fix had missed. On a parser change, a one-line
hand probe found a regression after tens of thousands of author-generated fuzz
cases reported none. The same change went through about twenty repair rounds,
holding the only work slot, before the owner accepted a small measured residual
and the queue moved again.
