---
name: principle-one-owner-per-fact
description: "Apply when you are about to type a list, count, mapping, version or config value that already exists somewhere else, or claim something about \"all\" of a set. Give each fact exactly one definition; derive every other copy from it or test that the copies agree, and get counts and catalogues from a command, not from memory."
license: MIT
metadata:
  category: design
  summary: "Each fact is defined once; every other copy is derived or tested."
  when: "You are about to retype a list, a number or a mapping."
---

# One Owner Per Fact

A fact is anything the system depends on being true in more than one place: the
list of gates a change must pass, a role-to-handler mapping, a line format, a
version, a roster of tools, a count, the models a service offers. Each one gets
exactly one definition. Every other place either derives from that definition or
is a test that fails when it disagrees.

**Why:** Two spellings of the same fact drift, and when they do, nothing looks
wrong. The caller reading the stale copy gets a confident, wrong answer. A test
count written into a doc goes stale the week after it is written. A forward map
and a hand-built inverse disagree on one entry, and routing quietly sends that
case to the wrong place. A hardcoded list of "what exists" cannot know about the
thing added yesterday.

## The pattern

1. **Before writing a list, constant or mapping, search for it.** If it already
   exists, import it, call it, or generate from it. If you must restate it in
   prose, add a test that parses the prose and compares.
2. **Pick the owner where the fact is enforced.** The manifest that runs the
   gates owns the list of gates; docs derive from it. The table that routes owns
   the routing; the inverse is computed from it, never hand-written.
3. **Never hand-type a number a command can print.** Counts of tests, files,
   repos, rules or models come from running the command. If a doc needs the
   number, generate the doc or drop the number.
4. **Probe catalogues a remote service owns.** Model ids, limits, quotas and
   feature lists belong to the service. Fetch them from it, dedupe, and give
   anything you cannot confirm an explicit `unknown` state, never a guessed
   default.
5. **Generate repeated tool config from one source.** When the same setting has
   to exist in several tools, write it once and generate each tool's file from
   it. Add a check that reports drift.
6. **Get "all" and "every" from a command that returns the whole set.** Start a
   sweep by listing the population. Each element is then either handled or
   excused with a reason, and at the end handled plus excused equals the list.
   Count in the unit the work is done in: packages if the work is per package,
   repos if it is per repo.

## Boundaries

**Duplication is fine when the meanings differ.** Two constants that happen to
equal 30 today but mean different things should stay separate. The rule is one
owner per *fact*, not one occurrence per value.

**A copy you cannot remove still counts if a test guards it.** Sometimes a
second spelling has to exist, in a doc, a data file or another language. Keep
it, and make it fail loudly when it drifts. This is how
[encode lessons in structure](../principle-encode-lessons-in-structure/SKILL.md)
applies to facts.

## The test

For each list, count, mapping or catalogue your change touches, answer two
questions. Where is the one place it is defined? And for every other appearance,
what derives it or what test fails if it changes? If any appearance has no
answer, or if a number in prose came from memory and not from a command you can
name, the principle was not applied.

## Where it comes from

Across several projects the same failure kept recurring. Test counts in a doc
went stale twice. The list of required gates lived in two docs and an agent's
memory, all slightly different. A routing table had two hand-derived inverses
and could not be graded until one computed inverse replaced both. A hardcoded
model list held about a sixth of what the gateway actually served. A sweep
reported success after touching most of the repos, while the rest were never
mentioned because nobody had listed the full set first.
