---
name: prompt-craft
description: "Use when writing a prompt another agent will run: a subagent task, a workflow step, a scheduled routine, a slash command, or a prompt the user asked you to draft. State the one goal, the done state, the limits and the human gate, the evidence bar and the reviewers, and the shape of the answer, so the run needs no follow-up corrections."
license: MIT
metadata:
  category: writing
  summary: "Write the prompt so the follow-up corrections never have to be sent."
  when: "You are about to hand a task to a subagent, a workflow, a routine or a fresh session."
---

# Prompt Craft

Most follow-up prompts are a correction for a gap in the first one. "Don't
push." "Too long." "That's out of scope." "Read-only." "Check it first." Each
is a line the first prompt could have carried. When you write a prompt for
another agent, write the corrections in up front.

**Why:** An agent fills every gap with its own default, and its defaults are
not the owner's. It will finish early, wander out of scope, take an action it
should have proposed, report a guess as a fact, or bury the answer in prose.
Every gap costs a round trip, and in an unattended run there is nobody to
send it.

## The parts of a prompt that works

1. **One goal, said once.** "The only goal is X. The simplest change that
   does X is the path." Name what *not* to do when the tempting extra is
   obvious: no refactor, no new dependency, no spec harness, the original
   file stays untouched.
2. **A done state you can check.** "Done when the PR is open, CI is green
   and the ticket is in review." Avoid "when it looks good". A loop or goal
   needs a measurable end state ("until no open PRs remain").
3. **Limits and the human gate.** Say what is read-only (accounts, profiles,
   environments, databases), which writes need confirmation, and what the
   human alone decides. "I am the gate for merges and deploys; you handle
   everything up to that." Say whether to proceed without asking, and say
   it explicitly in an unattended run.
4. **The evidence bar.** "Root every claim in evidence you can cite." "Find
   the commit that introduced it." "Verify the claim against the latest
   source with a second agent before you report it." For UI work, add
   "drive the real app in a browser".
5. **Who reviews, and how.** Name the reviewers and keep them cold: give
   each only the diff or PR link and one lens (red team, fake tests, blast
   radius, security, product behaviour), on a stronger model than the one
   that did the work. Cap the repair rounds.
6. **The pattern to copy.** "Same shape as our other tools." "Follow the
   branching doc." "Model the description on this PR." Pointing at a
   working example beats describing one.
7. **The shape of the answer.** Who reads it and where it lands: a one-line
   verdict, a short ticket comment, a decision page with lettered options,
   a status line with an ETA. Give a length budget.
8. **What it already knows.** Decisions already made and options already
   rejected, so the run does not reopen them. Environment facts it cannot
   cheaply discover: ports, base branch, which checks run only in CI.

Not every prompt needs all eight. A one-line question needs the goal and
"take no action". A long unattended run needs all of them.

## Deeper, not bigger

Before you send a prompt for work that matters, ask what a top professional
in the field would do that the prompt does not ask for, what raw material they
would start from, which methods and tools they would use, and what (other than
the agent or you) would show the result is right. Rewrite the prompt to ask
for that. Have it prototype any choice an experiment can settle, and leave
product and preference choices to the human. This step comes from pstack's
`sharpen` playbook.

## Boundaries

**Do not pad.** Each line should prevent a specific wrong turn. A paragraph
of generic encouragement adds no information and dilutes the rules that do.

**Put repeated rules in structure.** If the same line goes into every
prompt, move it to standing instructions, a command template or a tool
permission, and leave the prompt to say only what is specific to the task.

## The test

Before sending, list the follow-ups you would expect to write after reading
the result: "don't push", "shorter", "you didn't check X", "wrong branch".
Each one is a line missing from the prompt. Add it, then send.

## Where it comes from

A review of several thousand prompts one developer typed into a coding
agent over five months. The longest and best-performing ones had the same
parts: the one goal, a hard constraint, a named human gate, cold persona
reviewers, an evidence demand, a pattern to copy, and an answer shape. The
most common follow-ups ("too many words", "remain in scope", "just a
question, do not take action", "verify that against the source", "use the
other account") were each a part the first prompt had left out.

Related: [fit the channel](../fit-the-channel/SKILL.md) for the answer shape, and
[technical writing](../technical-writing/SKILL.md) for the sentences.
