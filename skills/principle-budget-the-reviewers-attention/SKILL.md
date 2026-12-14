---
name: principle-budget-the-reviewers-attention
description: "Apply when handing a human agent-written work to review: a PR, a report, a decision page. Output is cheap to make and expensive to read, so put the human only where they hold knowledge the machine lacks, and give them a review budget: what needs judgement and how long, what machines checked, links to the exact lines, the rest folded."
license: MIT
metadata:
  category: agents
  summary: "Spend the reviewer's attention only on what needs a human, and say how much it costs."
  when: "You open a PR or report too big for a person to read line by line."
---

# Budget the Reviewer's Attention

An agent can produce a thousand lines in the time a person reads fifty. The
scarce resource in an agent-driven workflow is the human's attention, so every
artifact you hand to a person should spend it on purpose. Put them where only
they have the knowledge: product intent, risk acceptance, and the decision to
publish. Let tooling prove everything it can, and tell the reader what it proved.

The human stays in the loop. Every PR still gets a human approver. What changes
is what you ask that person to look at.

**Why:** A wall of generated prose or a two-thousand-line diff with a one-line
description gets skimmed or rubber-stamped. The reviewer cannot tell the three
lines that need a decision from the four hundred that are mechanical, so either
they read everything and burn an afternoon, or they read nothing and approve.
Both outcomes waste the one review that mattered.

## The pattern

1. **Separate judgement from verification.** Before writing the description,
   sort the change: what only a human can decide (intent, trade-offs, risk,
   anything visible to users or third parties) and what a machine already
   checked or could check. Move items from the first pile to the second by
   adding proof where you can.
2. **Lead with the budget.** State up front what needs judgement and roughly
   how long it takes: "needs your judgement: about 40 lines, 10 minutes." A
   small table works: read, decide (with a default), skim, spot-check.
3. **List what machines checked, with the commands.** Tests, lint, type checks,
   coverage of changed lines. Name the command so the reviewer can rerun it.
   Keep "checked" and "not checked yet" in separate lists, and keep CI status
   current.
4. **Link straight to the lines.** Each judgement item links into the PR's
   changed-files view at the hunk, not to a file on a branch. Test the links.
5. **Fold everything else.** Collapsed sections with the key fact in the
   summary line. A reader who never opens one should still know what is inside.
6. **Consolidate related work.** One PR per repo for one change beats a stack
   of five. A person can hold a handful of things in flight; do not make them
   track per-ticket fragments across repos.
7. **Keep the human approver.** Machine proof is evidence for the reviewer.
   Never wire it in place of them, and never let automation take the
   publish-to-a-shared-place step on their behalf.

## Two things this is not

**It does not remove human review.** Proposals to auto-merge, skip review on
"safe" changes, or let a bot resolve findings in a third-party tracker get
rejected for good reason. The budget makes the human's review count; it does not
make it optional.

**It is not decoration.** Badges, tables and collapsible panels help only when
they sort content by how much attention it needs. A pretty description that
still makes the reader find the risky lines has failed.

## The test

Hand the description to someone who did not watch the work. Within two minutes
they should be able to say which lines need their decision, how long the review
will take, and which checks already passed and how to rerun them. If they have
to scroll the full diff to answer any of those, the budget is missing.

Related: [minimize reader load](../principle-minimize-reader-load/SKILL.md),
[prove it works](../principle-prove-it-works/SKILL.md),
[independent adversarial review](../principle-independent-adversarial-review/SKILL.md).

## Where it comes from

A run of large agent-written PRs, and a static-analysis burn-down tool that
asked a person to approve each generated diff. Reviewers bounced the PRs with
questions the description could have answered, and the per-diff approval step
caught little. The fix moved the human to product decisions, replaced the
approve-the-diff gate with a changed-lines coverage check, rewrote PR bodies
around a review budget with links into the diff, and merged a stack of
fragments into one PR per repo. Ideas to drop the human reviewer entirely were
turned down each time.
