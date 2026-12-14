---
name: principle-fix-the-whole-class
description: "Apply when you fix a bug or hazard at one site. Find every sibling site that handles the same value or pattern and fix it or list it in the same change; when a tool produced the bad output, fix the output and then the tool; when the cause is in someone else's code, send them the exact error."
license: MIT
metadata:
  category: verification
  summary: "Fixing one instance of a bug leaves its siblings; fix the class and its source."
  when: "Your diff patches one handler that has near-identical neighbours."
---

# Fix the Whole Class

A bug you found at one site is usually one instance of a pattern. The same
unsanitised value is logged in four places, the same guard is missing from
three handlers, the same generator will emit the same broken output tomorrow.
Fixing the instance you were shown and stopping there leaves the class alive.

So treat each fix as a question: where else does this value flow, what else
follows this pattern, and what produced this in the first place?

**Why:** A half-applied fix is worse than none in one way: it creates
confidence. The reviewer sees the sanitiser added and stops looking, while the
delete path one function away logs the same key raw. When a tool generated the
bad artifact, hand-patching the artifact means the next run produces it again,
and the human is back in the loop patching outputs forever.

## The pattern

1. **Name the hazard as a pattern, not a line.** "The upload error log
   includes an unsanitised key" becomes "every log line that includes this
   key".
2. **Search for the siblings.** Grep for the value, the sink, the helper the
   fixed site now uses, and the shape of the handler. Check both sides of a
   boundary: if you fixed the encoding on the client, read the decode path on
   the server.
3. **Fix them in the same change, or list them.** Each sibling is either fixed
   in this diff or written down with a reason it is safe or deferred. A new
   line that skips the sanitiser its neighbours use is a sibling too.
4. **Follow the bad output to its producer.** If a pipeline, bot, or tool
   emitted the failing PR or wrong report, fix the artifact to unblock, then fix
   the generator so the next run is clean.
5. **Hand off what you do not own.** If the cause lives in a repo or session
   you cannot change, apply the narrowest local fix that unblocks you, and send
   the owner the exact error, the input that triggered it, and where you think
   the cause is.

## Boundaries

**This is not a licence to refactor everything nearby.** The search is for the
same hazard on the same value or pattern. Unrelated cleanups belong in their
own change; see [principle-subtract-before-you-add](../principle-subtract-before-you-add/SKILL.md).

**Repairing one guard can expose another.** Fixing a dead check sometimes
reveals a path that was only safe because the check never ran. Reread what the
fixed code now allows, not only what it now blocks.

## The test

For the diff in front of you, write one line: "the pattern is X; I searched
for it with Y; these N sites match; each is fixed or listed below." If you
cannot write that line, you have fixed an instance. If the bad thing came from
a tool, rerun the tool and check the fresh output is clean.

## Where it comes from

In a long review loop on a service, about a third of the rounds turned out to
be the same finding: a log-injection fix applied to one handler while its
sibling handlers logged the same key raw, or an encoding fix on one side of a
boundary with the other side unchecked. Separately, PRs opened by an automated
remediation tool kept failing CI the same way until the tool itself was fixed,
and a batch of generated PRs kept regressing until the session that owned the
generator was sent the error. Related: [principle-fix-root-causes](../principle-fix-root-causes/SKILL.md).
