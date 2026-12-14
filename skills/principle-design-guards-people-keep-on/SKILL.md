---
name: principle-design-guards-people-keep-on
description: "Apply when adding a hook, pre-commit check, or gate that can refuse work, or when someone reaches for --no-verify or asks to disable a guard. A guard people turn off protects nothing: explain each block in one sentence, fire once per cause, start warn-only, offer an honest light path, and make every override visible and tracked."
license: MIT
metadata:
  category: verification
  summary: "Build guards clear and quiet enough that nobody switches them off."
  when: "You add a blocking check, or you are about to use a skip flag."
---

# Design Guards People Keep On

A check that blocks work is only useful while it stays switched on. Vague,
noisy, or all-or-nothing guards get disabled wholesale, and the useful checks
go with them. Design for the person who hits the block at the end of a long
day: they should understand it, be able to satisfy it honestly, and be unable
to bypass it silently.

**Why:** A rule that is off for everybody looks the same from a fresh clone as
a rule nobody has tripped yet. Skip flags and local disable files spread
because each use seems reasonable, and soon the gate does not run at all and
nothing records that it did not.

## The pattern

1. **Explain every block in one sentence that names a file or a step.** If the
   guard cannot say what to do, it warns instead of blocking.
2. **Fire once per cause.** Repeating the same refusal on every command
   teaches people to ignore it.
3. **Start warn-only and calibrate.** Each would-be block is a recorded
   sample. Flip to blocking once the samples show it catches the work it was
   built for, and once the thing that satisfies it exists.
4. **Offer an honest low-ceremony path.** If the only way to commit a small,
   hand-checked change is to disable the guard, add a light form of evidence,
   such as a person attesting what they looked at.
5. **Make overrides leave a mark in the repo.** A waiver is a tracked file with
   a reason and a linked follow-up item, not a gitignored switch on one
   machine. A known-unrelated red can be signed for, with the red recorded.
6. **When a gate fails for unrelated reasons, fix or scope the gate.** A check
   that fails per machine, or fires on work it was not built for, is a gate
   bug. Repair it, or move its scoping into a tracked file with the reasoning,
   instead of making the skip flag routine. See
   [fix root causes](../principle-fix-root-causes/SKILL.md).

## Boundaries

**A signed override is different from a skip.** Signing for a red keeps the
refusal on the record. A skip flag makes the refusal not happen. Keep the
first and remove the second.

**Automating the evidence is fine; automating the seal is not.** A producer
that gathers evidence on its own saves people from remembering it. A producer
that also seals a red result turns the guard into a button. Check that the
guard reports what it could not check; see
[unknown is not green](../principle-unknown-is-not-green/SKILL.md).

## The test

Trigger each blocking path once and read the message cold: it names a file or
step and what to do. Trigger the same cause twice: one block. Search the repo
for overrides: each has a reason and a follow-up item, and none lives only in
an ignored local file. Search recent history and scripts for skip flags: if
they show up regularly, there is a gate to fix.

## Where it comes from

A set of commit-time guards on a personal workflow. The only way to commit a
small manual change was to turn the whole guard off; an override lived in an
ignored file, so ten allowed-by-override results existed with no record in any
repo; one hook fired about twenty times on a repo it was never meant for and
was satisfied zero times; and a per-machine drift check pushed commits onto
the skip flag until the gate itself was fixed.
