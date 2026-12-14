---
name: principle-probe-the-seam
description: "Apply when you are about to design on a hook, SDK event, extension point, catalogue default or \"supported\" option you have not seen work. A declared type or a doc page is not a working channel. Probe it with a real request in a throwaway, version-pinned experiment, measure real limits, and record host defects you find."
license: MIT
metadata:
  category: design
  summary: "A documented hook or listed option is not proof it works. Send it a real request first."
  when: "A design rests on an extension point, limit or option you have not exercised."
---

# Probe the Seam

A seam is any point where your design meets something you do not control: a
plugin hook, an SDK event, an API option, a model in a gateway's catalogue, a
context window, a quota, a cloud console path, a fallback in a plan. Before you
design on a seam, send it a real request and watch what comes back. A type
declaration, a doc page or a catalogue entry tells you what someone intended.
It does not tell you what happens.

**Why:** Seams fail in ways that look like success on paper. A hook can be fully
typed and documented and still have no call site that ever fires it. A model
can be listed in a gateway and fail when called, because access was never
enabled. A catalogue can claim a context window that the gateway cuts off well
before. A fallback written into a plan can turn out to need approval nobody has.
Each of these would have been built on, and each would have failed in
production, where the cost is highest and the cause is hardest to see.

## The pattern

1. **List the seams the design depends on.** For each one, write down what you
   are assuming: it fires, it carries this payload, it accepts this size, this
   option is available to us, this fallback is approved.
2. **Probe each one in a throwaway experiment.** Keep it small, isolated and
   pinned to the exact version you will ship on. Use a scratch store and a stub
   where you can, and redact what you log. Make one real call and record what
   actually happened.
3. **Measure limits instead of reading them.** Push context size, request rate
   or payload size until the real ceiling shows, or until you clear the margin
   you need. Use the number you measured, not the default.
4. **Check at the right level of detail.** Approval for a family is not quota
   for one instance type. "Version 3 supports it" is not this image's version.
   Probe the exact thing you will use.
5. **Record what you found, including defects.** Note what works, what does
   not, and on which version. Keep a host-defects note so the next session does
   not re-diagnose a known host bug as a config or credential problem. Re-probe
   after a host upgrade.

## Boundaries

**It is not a full test suite.** One honest probe per assumption is enough to
design on. Proving the finished feature works is
[prove it works](../principle-prove-it-works/SKILL.md).

**It is not distrust of everything.** Seams your code already exercises in
production, under the same version, need no new probe. The target is the seam
you are about to rely on for the first time.

## The test

For every external hook, option, limit or catalogue entry the design relies on,
point to a probe: the command or script, the version it ran against, and the
observed result. If a seam's only evidence is a type definition, a doc page or
a list entry, it is unproven, and the design should say so or wait.

## Where it comes from

A design for a permission guard was built around a typed, documented "ask" hook
in an agent host. A probe plugin logged nothing, and a search of the binary
found no code that ever triggered it. The design moved to a git hook, where a
non-zero exit really does refuse. Elsewhere, models listed in a gateway failed
when they were actually called, and a configured context limit turned out to be
wrong compared with where the gateway really cut off.
