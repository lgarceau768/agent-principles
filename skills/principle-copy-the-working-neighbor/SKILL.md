---
name: principle-copy-the-working-neighbor
description: "Apply when you are about to invent a mechanism, access path, workflow or one-off value. First find how this codebase, or a sibling repo that works, already does it, and follow that pattern within the stated trust limits. A one-off is a decision that needs a stated reason."
license: MIT
metadata:
  category: design
  summary: "Before inventing a way, find the way that already works nearby and follow it."
  when: "A step fails and you are about to invent a workaround."
---

# Copy the Working Neighbor

Before you build a new way to do something, find the way that already works. It
is usually close: a pattern elsewhere in the same codebase, an interceptor that
already handles a cross-cutting rule, a design token, a documented branching
strategy, or a sibling pipeline that already gets the resource yours cannot.
Follow it. If you decide not to, say why.

**Why:** A one-off looks cheaper while you write it and costs more afterwards.
Reviewers spend whole rounds on conventions the codebase already settled. A
workaround invented under pressure tends to bring in a new secret, a host that
has been retired, or a branch flow the team does not use. It then fails
somewhere else, and each failure costs another pipeline run. Meanwhile the
working answer was sitting one directory or one repo away.

## The pattern

1. **Name what you need in plain terms.** "Pull this image in CI", "check the
   caller's role", "pick a colour", "cut a release branch". Describe the need,
   not the mechanism you had in mind.
2. **Search for the neighbor that already does it.** Look in the same codebase
   first, then sibling repos run by the same team, then the team's written
   workflow docs. Ask: how do the pipelines that work get this today?
3. **Read the constraints that come with it.** Some rules are there on purpose:
   no new secrets, stay inside one organisation's infrastructure, a retired
   service stays retired. The neighbor's approach usually already respects
   them. A new workaround usually breaks one.
4. **Follow the pattern, including its shape.** Use the existing variable, the
   existing interceptor, the existing palette entry, the base branch the docs
   name. Match the repo's own idiom, and do not pull in the idiom of a codebase
   you know better.
5. **If you deviate, write the reason down.** Put it in the PR or the commit:
   what the pattern is, why it does not fit, and what you did instead. If you
   cannot write that sentence, use the pattern.

## Two things this is not

**It is not copying blindly.** If the neighbor is itself broken or outdated,
improve it in place, or flag it. Do not add a second parallel mechanism next
to it. Modernising an existing pattern within scope is fine.

**It is not a reason to widen scope.** Finding a better pattern elsewhere does
not license migrating everything to it in this change. Follow it where you are
working, and note the rest. See
[subtract before you add](../principle-subtract-before-you-add/SKILL.md).

## The test

For each new constant, style, check, access path or process step in your diff,
point to the existing code, repo or doc it follows. Anything with no pointer
must have a written reason in the PR. A reviewer should not be able to leave a
comment of the form "the codebase already has a way to do this".

## Where it comes from

A long review of a service change produced dozens of findings over many rounds.
About half of them came down to one rule: the codebase already had this. There
was a parameter-binding pattern, a role-check interceptor, and existing
constants, and the change had repeated or bypassed each of them. Separately, a
CI job that could not pull a container image tried several improvised fixes
before someone asked how the working pipelines pulled images. Copying that
answer worked without a new secret or a retired host.
