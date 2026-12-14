---
name: principle-characterize-before-you-change
description: "Apply when a fix, refactor or lint cleanup touches lines that no test runs, or when adding a regression test from a bug report. Pin current behaviour with a test, confirm it executes the touched lines, then change them. A regression fixture must fail against the buggy code before it counts."
license: MIT
metadata:
  category: verification
  summary: "Pin what the code does now, with a test that runs it, before you change it."
  when: "The suite is green but nothing executes the lines you are about to edit."
---

# Characterize Before You Change

Before you change a line, make sure some test runs it. If none does, write one
that pins what the code does today, check that it executes the lines you are
about to touch, and only then make the change. The same rule covers regression
tests: a fixture copied from a bug report has to fail on the buggy code, or it
is not a regression test.

**Why:** A green suite only speaks for the lines it runs. If no test executes
the code you edited, the suite would also pass if you deleted that code. The
reviewer who sees "all tests pass" and skims the diff is trusting a proof that
was never made. Regression fixtures fail the same way from the other side: a
fixture that passes on both the broken and the fixed code says nothing about the
fix, and it is easy to write one when the counterexample was copied from prose
that lost a character, or when the fixture lacks the one case that separates
right from wrong.

## The pattern

1. **Find out whether the lines run.** Use line coverage for the touched lines,
   or put a deliberate failure in them and run the suite. If nothing goes red,
   nothing covers them.
2. **Write a characterization test first.** Assert what the code does now,
   including outputs you suspect are wrong. You are recording behaviour, not
   approving it.
3. **Confirm the new test executes the touched lines.** Re-run coverage or the
   deliberate break. A test that sits beside the code without running it is
   worth nothing.
4. **Make the change.** Any assertion that moves should move because you meant
   it to. Update those on purpose and leave the rest alone.
5. **For a regression fixture, run it at the bug.** Restore the buggy production
   code (or check out the buggy head into a scratch copy), run the new test, and
   watch it fail. Then run it on the fix and watch it pass.
6. **Make sure the fixture holds the distinguishing case.** A filter test needs
   input the filter actually removes. A sort test needs a tie on the key you
   changed. An assertion comparing two empty lists proves nothing.
7. **Record the evidence.** Put the before and after results in the PR body so
   a reviewer can see the test failed where it should.

## Boundaries

**This does not mean full coverage.** The rule is about the lines in your diff.
Untested code you are not touching can stay untested for now.

**A characterization test is not a spec.** It freezes current behaviour so a
change cannot drift silently. When the current behaviour is a bug, the test
documents it and your fix changes that assertion visibly.

## The test

For each changed production line, name a test that executes it. Then delete or
revert your change and run that test: it must fail. For each regression fixture,
show a run against the buggy code where it fails. If you cannot produce either
result, the change is not proven yet.

See also [Prove it works](../principle-prove-it-works/SKILL.md) and
[Verify the verifier](../principle-verify-the-verifier/SKILL.md).

## Where it comes from

Several automated fix rounds on backend services, where lint and scanner fixes
passed review with green suites that never ran the edited lines. The rule
"would this pass if the lines were deleted?" was written into the fix prompts
after that. Separately, a repair loop added fixtures copied from a reviewer's
written counterexample; one had lost a backtick in transit and passed on the
base, the held head and the repair alike, and another had no tie rows for the
sort key it claimed to test.
