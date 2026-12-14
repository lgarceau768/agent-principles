---
name: principle-brief-a-cold-reader
description: "Apply when you park unfinished work, hand it to another session or model, or delegate to a subagent. Write a self-contained brief a cold reader can execute: location, state with commit hashes, decisions made and rejected, ground rules, environment facts they cannot cheaply discover, exact next steps, what not to restart, and done."
license: MIT
metadata:
  category: agents
  summary: "A handoff is a brief someone with no context can execute, not a chat summary."
  when: "You stop mid-task, delegate, or move work to a fresh session."
---

# Brief a Cold Reader

Whoever picks up your work next starts with nothing: a fresh session, a
subagent, a stronger model, or you next week. Write the handoff for that
reader. It should be a prompt they can paste and execute, carrying everything
they need and nothing they would have to re-derive.

A chat summary does not qualify. A summary tells the person who was there
what happened. A brief tells someone who was not there what to do.

**Why:** A cold reader without a brief re-derives state, redoes finished work,
reopens decisions the owner already made, and restarts things that were stopped
on purpose. Delegates fail in repeatable ways when the environment is left out:
they run in the background and lose tool access, arm a monitor and return with
nothing pushed, miss a generated file that CI then flags, or cut a branch from
the wrong base and leak an unrelated commit into the PR. Each omission costs a
full round trip.

## The pattern

Write the brief as a file or a pasteable prompt with these parts:

1. **Where.** Repo, worktree path, branch, base ref. Say which base to cut
   from when it is not the obvious one.
2. **State.** What is done, with commit hashes and PR links. What is in
   progress and how far it got. What is broken and the exact error.
3. **Decisions.** What the owner decided, why, and which alternatives were
   rejected. Mark them closed: do not re-propose a rejected option without new
   evidence.
4. **Ground rules.** Standing constraints the reader would otherwise break:
   attribution rules, write limits on environments, never print secrets, draft
   external comments instead of posting them.
5. **Environment facts.** Things a delegate cannot cheaply discover: run in
   the foreground, no background monitors, the files in scope including
   generated artifacts, setup commands for a fresh worktree, which checks run
   only in CI.
6. **Next steps.** Concrete and ordered, with the commands.
7. **Do not restart.** Anything stopped on purpose, and why.
8. **Done.** A definition the reader can check: which tests pass, what is
   pushed, what state the PR is in, what to report back.

If the same omissions keep recurring, turn the list into a template or a
preflight script so the brief cannot leave them out.

## Boundaries

**Keep it to what the reader needs.** The brief replaces a cold start; it does
not need the history of every dead end. One line per rejected alternative is
enough.

**Point to durable sources instead of copying them.** If the repo has an
agent instructions file or a decision record, link it and say "read this
first". Copy only what is not written down anywhere else.

## The test

Give the brief to a fresh session with no other context. It should reach the
first concrete step without asking a question, without reopening a closed
decision, and without touching anything marked "do not restart". If it asks
which branch to use or what "done" means, the brief is missing that part.

Related: [guard the context window](../principle-guard-the-context-window/SKILL.md),
[never block on the human](../principle-never-block-on-the-human/SKILL.md).

## Where it comes from

Many sessions ended with work parked: a stuck PR handed to a stronger model,
a backlog delegated to a subagent in a worktree, a long effort split across
fresh sessions. The ones that went well had a written prompt with state,
decisions and a definition of done; the owner sometimes edited that file to
add a rule before the next run. The ones that went badly lost ground rules,
reopened settled choices, or sent a worker off without the environment facts it
needed, and paid for it in extra CI rounds.
