---
name: principle-trace-every-hunk-to-the-ask
description: "Apply when building, assembling or reviewing a change against a ticket, plan or request. State the scope boundary first, make every hunk trace to a line of the ask or be named out of scope, keep everything outside byte-identical, and diff against the real merge target."
license: MIT
metadata:
  category: simplicity
  summary: "Every changed line should answer part of the request; anything else is named or removed."
  when: "A diff is ready and you are about to open or approve the PR."
---

# Trace Every Hunk to the Ask

Say what the change covers before you start, then hold the diff to it. Every
hunk should answer a specific line of the ticket or request. Anything that does
not is either removed or named as out of scope, and everything outside the
boundary stays exactly as it was.

**Why:** A change can be correct, tested and green and still not be the change
that was asked for. Unrequested improvements pass review because nothing is
wrong with them, and that is the problem: nobody checked them against a reason
to exist. Shared defaults, renames and helpful fixes leak into output the
request never touched. Branches cut from the wrong base quietly delete files the
target has. And an agent will build the literal ticket text even when the
owner's real intent, or the data model, says otherwise.

## The pattern

1. **Write the boundary down first.** One or two sentences: what changes, and
   what must not. "Current period only." "Move the SQL into files, text
   unchanged." Get the owner's intent, not only the ticket text, and when the
   two disagree, ask.
2. **Reconcile the ask with the system.** Before building, check the request
   against the schema, the history and what the owner said. If the spec asks for
   something the data cannot support, surface the conflict and offer the nearest
   honest option instead of building the literal request.
3. **Map hunks to lines of the ask.** For each hunk, name the line it serves.
   For each acceptance line, mark it demonstrated, refuted or unproven. A hunk
   with no line gets removed or listed as out of scope with a reason.
4. **Prove the outside is unchanged.** For shared code, run a negative check:
   regenerate an artifact the change should not touch and diff it against the
   base. Byte-identical is the bar.
5. **Diff against the real merge target.** Compare the branch with the branch it
   will merge into, not the one it was cut from, and confirm every changed file
   was intended. Grep for conflict markers. Green checks and "mergeable" say
   nothing about this.
6. **Delete the scaffolding.** One-off generators, backfill scripts, debugging
   helpers and notes that got you there leave the PR before it is opened.
7. **Park what you found outside scope.** Real problems outside the boundary go
   into a finding or a follow-up ticket, not into this diff.

## Two things this is not

**It is not a ban on fixing what you find.** It moves the fix to a change where
it can be reviewed on its own merits.

**It is not ticket literalism.** The ask is the owner's intent. When the ticket
text and the intent differ, the trace is to the intent, and the gap is reported.

## The test

Run the diff against the merge target and, for each changed file and hunk, say
which line of the ask it serves. If any hunk has no answer and is not listed as
out of scope, or any file in the target diff surprises you, the change is not
ready. For shared code, show the before and after of an out-of-scope artifact
and confirm they match.

Related: [subtract before you add](../principle-subtract-before-you-add/SKILL.md).

## Where it comes from

Several PRs in a monorepo passed an independent critic and were held later: one
added accessibility markup nobody asked for, another changed shared defaults
that altered output for earlier reporting periods. A hotfix cut from a
development branch would have deleted a pipeline file that only the target
branch had, visible only as an extra file in the target diff. A tech-debt ticket
read literally moved business logic when the owner wanted a text-identical move
of query strings into files, and the first draft went the wrong way.
