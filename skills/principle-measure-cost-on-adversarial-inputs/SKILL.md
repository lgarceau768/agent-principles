---
name: principle-measure-cost-on-adversarial-inputs
description: "Apply when a change adds or reorders a regex, a lookbehind, a backward scan, a parser rule or a per-call allocation on a hot path. Runtime cost is part of correctness: time the change against the baseline on large inputs that repeat the trigger without satisfying it, and hold it to a budget."
license: MIT
metadata:
  category: reliability
  summary: "Time regex and scanner changes on hostile inputs, because tests only check answers."
  when: "A diff touches a regex, a scanner loop or per-line work on big inputs."
---

# Measure Cost on Adversarial Inputs

For regexes, scanners, parsers and anything that runs once per line or per
token, how long it takes is part of whether it works. Before you accept such a
change, time it against the old version on large inputs built to repeat the
trigger without ever completing a match, and compare the numbers to a budget.

**Why:** Correctness tests, mutation runs and differential checks all look at
the answer. None of them look at the clock. A terminator that backtracks, a
backward scan placed before a cheap check, or a pattern compiled inside a loop
returns the right result on every small fixture and then takes seconds or
minutes on a real file. Some engines give up on a hard pattern and return no
match at all, with no error, so a safety check fails open instead of failing
slow.

## The pattern

1. **Spot the risky shapes.** Nested or overlapping quantifiers, alternations
   that can match the same text, lookbehinds anchored at the start of the
   input, scans that walk backwards, and objects built per call inside a loop.
2. **Build the adversarial input.** Take the trigger the pattern looks for and
   repeat it many times on one long line, without the character that would end
   the match. Add a case with one huge token and one with many lines.
3. **Time at several sizes.** Run 8 KB, 32 KB and 100 KB, or the equivalent for
   your input. Linear code roughly quadruples from 8 to 32; quadratic code goes
   up about sixteen times. Some blowups only appear at particular sizes, so one
   size is not enough.
4. **Compare to the baseline.** Run the same inputs on the code before the
   change. A slowdown of more than a small factor needs a reason.
5. **Check the answer at size too.** A large input that now returns zero
   matches where the old code found some is an engine giving up, not a speedup.
6. **Set a budget and fix the shape.** Write down an acceptable time for the
   largest realistic input. Order cheap checks before expensive ones, hoist
   compiled patterns out of loops, and rewrite to a linear scan when the
   pattern cannot be tamed.

## Boundaries

**This is not micro-optimisation.** Most code does not need timing. The rule
applies to code that runs per line or per token, or that reads input a caller
controls.

**Do not put wall-clock assertions in the unit suite.** They flake on slow CI
hosts. Keep timing as a separate check, or assert on step counts, input sizes
and growth ratios instead.

## The test

Show a table with the old and new timings at three input sizes for an input
that repeats the trigger without completing it, plus the match counts for each.
The new times should grow no faster than the old ones, stay under the budget,
and give the same answers. If you cannot produce that table, the change is not
reviewed for cost.

See also [Unknown is not green](../principle-unknown-is-not-green/SKILL.md).

## Where it comes from

A long series of changes to a command-scanning safety check. A new terminator
took a 32 KB line from milliseconds to over a second; a predicate order put a
backward scan ahead of a cheap word check and turned 44 ms into 46 seconds; a
start-of-text lookbehind made the engine silently return no matches on files
over a couple of hundred lines; and a pattern built per call passed locally but
timed out CI on a multi-million-line input. Every one had passed the
correctness tests.
