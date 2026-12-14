---
name: principle-done-means-converged-everywhere
description: "Apply when you are about to call a change shipped, merged, or done. Done means the fix is on every long-lived branch, every remote, every checkout and installed copy, CI is green in each environment, derived artifacts are regenerated, and the tracker says so, all without being asked."
license: MIT
metadata:
  category: verification
  summary: "Merged on one branch is not done; done is every copy of the change caught up."
  when: "You are about to say a change is shipped or merged."
---

# Done Means Converged Everywhere

A change rarely lives in one place. It lives on several long-lived branches, on
more than one remote, in local checkouts, in an installed build, in a running
process, and in the documents that describe it. It is done when every one of
those copies has caught up, not when the first merge button turns purple.

Treat the convergence as part of the work. Plan it before you start, run it as
one ritual when you finish, and report it as a checklist rather than a claim.

**Why:** Each copy you skip fails on its own schedule. A hotfix merged to main
but not to the release line comes back as a regression in the next release. A
fix merged on one fork leaves a loop that runs against the other fork still
broken. An installed binary built last week keeps the bug on the machine where
someone is actually using it. A screenshot in the PR body shows the old
behaviour to the reviewer. And the person who asked has to walk you through
each leg, one prompt at a time, which is the job they hoped to hand off.

## The pattern

1. **List the copies before you start.** Long-lived branches (release,
   staging, dev, main), remotes and forks, local checkouts and worktrees, the
   installed build, any running daemon, and the artifacts that show the change:
   screenshots, diagrams, rendered reports, the PR description, the ticket.
2. **Promote through the normal path.** Bring a hotfix back to every line the
   way ordinary changes travel, usually back to dev and forward from there.
   Cherry-picking around the pipeline is how lines drift apart and how later
   merges turn into conflict storms.
3. **Wait for CI in each environment.** A PR that an agent opened is not done
   while its checks are red or while it sits on a gate nobody can clear, such
   as a reviewer with no capacity left.
4. **Converge the machine.** Merge on every remote, pull every checkout,
   remove finished worktrees, rebuild the installed copy, restart the daemon,
   in that order, so the running thing is built from the merged thing.
5. **Regenerate what is derived.** If the change shows up in a diagram, a
   screenshot, a report, or the PR body, regenerate it in the same step and
   re-attach it.
6. **Update the records unasked.** Move the ticket, tick its task and
   acceptance bullets, link the PRs, note anything ignored or deferred and why.

## Boundaries

**This is not permission to push to lines you were not asked to touch.** If a
release branch or a production promotion needs a human decision, list it as an
open leg and ask. Converging means nothing is silently left behind, not that
you act beyond your mandate.

**Not every change has every copy.** A one-branch library with no installs is
done when it merges. The list in step 1 is a question to answer, not a form to
fill in.

## The test

Before you say "done", produce the list from step 1 with a status for each
entry: the commit or PR on each branch and remote, the CI result per
environment, the installed version and its build time, the daemon restart, the
regenerated artifacts, the ticket state. Every row is either converged or named
as an open leg with an owner. If you cannot fill in a row, you are not done.

## Where it comes from

Over many sessions, nearly every "merge it" was followed by the same string of
follow-up prompts: now the other remote, now the release branch, now pull the
checkout, now reinstall and restart, now update the screenshots, now move the
ticket. Fixes merged on one fork while an automation loop kept running against
the other, and hotfixes taken around the promotion path left branches that
later needed a long series of conflict-resolution commits to reconcile. See
also [principle-outcome-oriented-execution](../principle-outcome-oriented-execution/SKILL.md)
and [principle-prove-it-works](../principle-prove-it-works/SKILL.md).
