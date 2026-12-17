---
name: principle-delegate-by-shape
description: "Apply when deciding whether to hand work to subagents, a workflow or a fresh session, or to do it in the main thread. Fan out pieces that are independent, bulky or need independent eyes; keep sequential, shared-state and small work local; brief each delegate as a cold reader and check its artifact, not its summary."
license: MIT
metadata:
  category: agents
  summary: "Fan out independent, bulky or adversarial work; keep the rest in the main thread."
  when: "You are about to dispatch subagents, or are doing a many-part job alone."
---

# Delegate by Shape

Delegating is a trade: you give up context and control and get parallelism,
a clean context window and a second pair of eyes. Whether it pays depends on
the shape of the work, not on how big it feels.

**Why:** Both mistakes are common. Doing ten independent pieces one after
another fills the main thread with output nobody needs and takes ten times as
long. Dispatching a sequential job, or one that edits shared state, produces
agents that overwrite each other and a summary that hides the conflict. The
cost of a delegate is the brief you write and the checking you do after.

## Fan out when the work has one of these shapes

- **Independent pieces.** Ten tickets, six repos, a list of files that do not
  touch each other. One agent per piece, each in its own worktree or branch.
- **Bulky reading.** A long log, a large search, a wide survey. The delegate
  reads it all and returns the finding, so the raw output never enters your
  context (see [Guard the Context Window](../principle-guard-the-context-window/SKILL.md)).
- **Independent eyes.** Review, red team, "is this claim true". A reviewer that
  shares your context shares your blind spots (see
  [Independent Adversarial Review](../principle-independent-adversarial-review/SKILL.md)).
- **Research with no stake in the answer.** Look up options, read docs, compare
  public models, then report back.

## Keep it local when

- **The steps depend on each other.** Step two needs what step one found.
- **The pieces share state.** One file, one migration, one config, one branch.
  Serialize, or split the state first (see
  [Separate Before Serializing Shared State](../principle-separate-before-serializing-shared-state/SKILL.md)).
- **It is small.** If the brief is longer than the change, just make the change.
- **It needs a decision only you can make,** or context that would take pages to
  hand over.

## The pattern

1. **Name the shape** in one line before dispatching: "six independent repos",
   "one bulky log", "a review". If you cannot name it, do it locally.
2. **Brief each delegate as a cold reader.** Goal, done state, limits, what it
   must not touch, and the shape of the answer (see
   [Brief a Cold Reader](../principle-brief-a-cold-reader/SKILL.md)).
3. **Give verifiers no write access.** A delegate that only checks never edits,
   commits or pushes.
4. **Past a handful, use a workflow, not a pile of agents.** A scripted fan-out
   gives you a cap, a retry policy and one place to read results.
5. **Go in small batches.** Run two or three first, read what came back, then
   release the rest. A bad brief fails once instead of forty times.
6. **Check the artifact.** Read the diff, run the test, open the file. A
   delegate reports what it meant to do (see
   [Prove It Works](../principle-prove-it-works/SKILL.md)).
7. **Integrate in one place.** One owner merges the results and runs the whole
   check. Pieces that each passed alone have not been tested together.

## The test

For every delegate you can say which shape justified it, what it was forbidden
to touch, and which artifact you read to accept its work. For every job you
kept local, you can say which of the four reasons applied.

Related: [Match the Model to the Role](../principle-match-the-model-to-the-role/SKILL.md),
[Sequence Verifiable Units](../principle-sequence-verifiable-units/SKILL.md).

## Where it comes from

Across many sessions the same instruction came back in different words:
"dispatch subagents for all the deliverables", "fix each of these with its own
agent", "if there are a lot of subagents, make it a workflow", "use subagents
instead of headless sessions", and "retry in small batches". The sessions that
went well fanned out independent tickets and bulky research; the ones that went
badly sent agents at a shared branch.
