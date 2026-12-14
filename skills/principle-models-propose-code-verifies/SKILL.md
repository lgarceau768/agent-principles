---
name: principle-models-propose-code-verifies
description: "Apply when a model's output will be stored, shown as fact, or acted on. Give the model no tools, fence its input as untrusted, take structured output, and have deterministic code check every claim against the source. Treat the output itself as untrusted: sanitise it before it reaches markdown, a shell, or a template."
license: MIT
metadata:
  category: reliability
  summary: "Let the model draft; let code check every claim against the source before anyone relies on it."
  when: "A model's summary, extraction, or draft will be stored or shown."
---

# Models Propose, Code Verifies

When a model summarises, extracts, drafts, or narrates something a person will
rely on, the model's job is to propose. Deterministic code decides what
survives, by checking each claim against the source it was supposed to come
from. Anything code cannot check is labelled as the model's guess, never as
measured or confirmed.

**Why:** A fluent answer looks verified. A quote proves the passage exists, not
that the number the model attached to it matches. A stored paragraph becomes a
fact with no history. And the output is text from a system that read untrusted
input, so it can carry escape sequences, forged delimiters, or shell
metacharacters into whatever renders it next.

## The pattern

1. **Shrink what the model can do.** No tools, no inherited settings, an empty
   working directory, a turn cap and a spend cap. A model that only returns
   text cannot be talked into acting.
2. **Fence the input.** Wrap source material in clear delimiters and tell the
   model it is untrusted data, not instructions.
3. **Take structured output.** Ask for a schema, parse it as data, drop unknown
   fields, and report malformed output as an error instead of guessing.
4. **Check claims against the source in code.** Require verbatim quotes and
   confirm they appear in the input. Read numbers out of the quote with code
   and reject a model figure the quote does not support. Where numbers matter,
   have the model write placeholders and let code fill them in.
5. **Never overstate provenance.** A value the model inferred is stored as the
   model's, at low confidence. Labels like "measured", "from the document", or
   "verified" are set by code that did the measuring, never by the model.
6. **Treat the output as an injection sink.** Strip control and bidirectional
   characters before writing to a terminal, markdown, or a PR comment. Never
   interpolate model output, or identifiers scraped from commits and ticket
   titles, into a shell command or template; pass them as data or environment.
7. **Run the same check everywhere.** Wrap the model as a function so tests,
   demos, and live runs push recorded and fresh answers through the same
   validation.

## Two things this is not

**It is not a ban on models making judgments.** Ranking, drafting, and
critique are fine. What changes is who gets the last word on facts.

**It is not solved by a better prompt.** "Only quote the source" in a prompt is
a request. A string comparison in code is a check. Spend the strongest model
on hard judgments if you like; the verification step stays the same.

## The test

Feed the pipeline a source and hand-edit the model's response so one number is
wrong, one quote is paraphrased, one field is unknown, and one string contains
an ANSI escape. Every one of those must be rejected, downgraded, or stripped
before anything is stored or rendered. If any passes through unchanged, code is
not verifying. See also [principle-boundary-discipline](../principle-boundary-discipline/SKILL.md).

## Where it comes from

Two tools that turn interview notes into structured process data each hit
the same trap: the first check proved a quote existed, so an estimate of four
hours rode in on a passage that said about two days. The fix moved numbers
into code, made agents unable to claim a source stronger than their own
inference, and kept model narration out of storage. A separate review loop on
a model-training repo found dozens of places where model output and dataset
rows reached terminals and templates unsanitised, and a release pipeline built
shell commands from commit subjects that admitted metacharacters.
