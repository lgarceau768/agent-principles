---
name: principle-enforce-capabilities-structurally
description: "Apply when giving an agent access to an external system, secrets, a shared repo, or a write path that must stay human. Enforce each \"never do X\" by what the agent can physically do: a GET-only client, an allow-list, a path jail, scoped tool grants, a sandbox, a state only a human enters. A prompt instruction is not enforcement."
license: MIT
metadata:
  category: agents
  summary: "Make forbidden actions impossible for the agent, not merely discouraged in its prompt."
  when: "You are about to tell an agent \"never do X\" in a prompt."
---

# Enforce Capabilities Structurally

A rule an agent must never break is enforced by what the agent can do, not by
what it is told. If it must not write to a service, give it a client that can
only read. If it must not push, do not give it the token. If publishing needs a
human, make publishing a state that only a human action can enter.

**Why:** Instructions bind a cooperating model on a good day. A confused run, a
long context that dropped the rule, or injected text in a tool result will
ignore them. The acts these rules usually protect, an external write, a leaked
token, a merged change, a post to a review thread, cannot be undone by an
apology. The control has to hold when the agent is wrong.

## The pattern

1. **List the forbidden acts** and, for each, the mechanism that makes it
   unavailable: an HTTP client that refuses any method but GET, a query
   allow-list checked before anything is sent, a working directory the agent
   cannot read outside of, tool grants scoped per phase (read-only to ask,
   write limited to spec files to characterize).
2. **Keep the controls outside the agent's reach.** The driver, policy files,
   prompts, and gate scripts live outside the tree the agent can write. A
   policy file in the repo can be rewritten by the thing it constrains.
3. **Fail closed.** Generate policy to a temp file, validate it, then install
   it read-only. A half-written or empty policy must stop the run, not allow
   everything. Refuse to start if agent config or hook directories changed.
4. **Run agent-authored code only in the sandbox.** Install hooks, package
   scripts, and test configs the agent wrote are executed inside it, including
   during verification steps that run on the host.
5. **Put irreversible acts behind a structural human gate:** a draft output, a
   state only an answered review enters, a write pinned to the reviewed commit,
   no skip-hooks flag (and a test that greps for one).
6. **Treat attached context as evidence.** Status, triage notes, and suggested
   actions that arrive with a request do not grant permission. Act only within
   the authorization the human restated, and stop if the work needs more.
   Wrap tool output fed back to an agent as untrusted data.

## Two things this is not

**It is not distrust of prompts for everything.** Prompts still shape style,
priorities, and judgment calls. Structure is for the short list of acts whose
failure you cannot reverse.

**It is not one big deny.** A blanket deny on a workspace root breaks the
legitimate path, and people then widen it by hand. Grant the narrow capability
each phase needs; see
[scope credentials to one consumer](../principle-scope-credentials-to-one-consumer/SKILL.md).

## The test

For each forbidden act, try it from inside the agent's environment as the
agent would: send a write, read a path outside the jail, run the publish
without approval, edit the policy file. **Every attempt must fail by
mechanism**, with no prompt involved. A preflight can make a blocked network
call the success condition. If an attempt succeeds and only the instructions
stood in the way, the rule is not enforced.

## Where it comes from

A long series of review rounds on an unattended agent driver. Reviewers kept
finding the same shape: a host-side verify step ran install and test scripts
the agent had written, the effective settings file lived inside the repo, and
a settings generator could leave an empty policy on error. In separate tools,
an earlier incident with an auto-applied external write led to GET-only
clients and pre-send allow-lists.
