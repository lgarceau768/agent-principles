---
name: principle-refute-before-you-repeat
description: "Apply when a finding, bug report, root-cause guess or carried-over status (lost, hung, pre-existing, no CI) is about to drive a change or be repeated in a comment, ticket or report. Read the cited source and try to disprove the claim first, and confirm any negative by a second method."
license: MIT
metadata:
  category: verification
  summary: "A report is a pointer to evidence. Try to disprove it before you act on it or pass it on."
  when: "A short claim is about to drive a fix or go into a comment."
---

# Refute Before You Repeat

A one-line finding, a bug report, a reviewer's "I think the cause is X", or a
status carried over from last week's report tells you where to look. It does
not tell you what is there. Before you build on it or write it into a comment,
ticket or report under your name, open the thing it cites and try to prove it
wrong. Only a claim that survives that attempt is yours to act on or repeat.

**Why:** Claims arrive with a plausible mechanism attached, and a plausible
mechanism is the easiest thing to stop checking. In practice the report usually
points at the right place and gets the mechanism backwards, or the headline is
false, or the status went stale three snapshots ago. Acting on it removes
something that was never there, builds the wrong feature, or kills healthy work.
Repeating it turns one person's guess into a published fact that the next reader
trusts because you said it.

## The pattern

1. **Treat the claim as a pointer.** Note what it asserts and what source it
   names: a log, a session, a line of code, a query result, a prior report.
2. **Read the cited source yourself,** at its current version. Pull the latest
   branch, reread the log, rerun the query against the environment the claim is
   about. A finding about yesterday's commit may not hold for today's.
3. **Try to disprove it.** Ask what you would see if the claim were false, and
   look for that. When the claim is load-bearing, hand it to an independent
   checker with the instruction "read the source and try to refute this", not
   "confirm this".
4. **Confirm every negative twice.** "Nothing calls this", "the draft is lost",
   "no CI ran", "the process is hung" are claims of absence. One search that
   returns nothing proves little. Check by a second, different method: direct
   enumeration after a search index, the worktree list after the branch list,
   the run history by commit after the PR page, the transcript after the CPU
   meter.
5. **Recheck carried claims before you republish them.** A skip reason, a "won't
   fix", or a "this also fails on the base branch" copied from a previous report
   gets verified against the live record each time. Compare per item, not by
   count: equal totals can hide one new regression.
6. **Say what you checked.** When you do repeat the claim, cite the evidence you
   looked at, so the next reader can rerun it instead of trusting you.

## Two things this is not

**It is not distrust of the reporter.** The report was worth filing because it
pointed somewhere useful. The aim is to find out what is actually there, which
is often more interesting than what was reported.

**It is not a reason to stall.** Reading the cited source usually takes minutes.
If a claim cannot be checked at all, say so plainly ("unverified") rather than
holding the work or repeating it as fact.

**Agent-written summaries count too.** A subagent's report, a compaction
summary of earlier work, and a "tests pass" line in a worker's reply are
claims made by a model. Check the ones that matter from outside the model,
against the repo, the CI run or the data, before you build on them.

## The test

For each claim your next action or message depends on, you can name the source
you read and the observation that would have shown it false. For each negative,
you can name two independent methods that both came back empty. If either is
missing, the claim is still a rumour.

See also [prove it works](../principle-prove-it-works/SKILL.md) and
[unknown is not green](../principle-unknown-is-not-green/SKILL.md).

## Where it comes from

Across several months of agent-assisted work, short reports kept turning out
wrong once the underlying session or log was read: a high-priority item filed
from three sentences was wrong in five places, a "we swapped tool A for B"
finding was inverted, a draft reported lost for weeks sat in a locked worktree,
and an operator killed a healthy loop on three false hang signals and lost
commits. Review comments that stated facts about a stale branch produced wrong
blockers until every outward claim was checked against the latest source first.
