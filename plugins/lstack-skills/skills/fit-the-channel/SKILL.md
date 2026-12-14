---
name: fit-the-channel
description: "Use when writing any message a person will read: a chat answer, review verdict, tracker comment, tester note, status report, console output, or decision request. Size and shape it for that reader and slot, then cut hard. When told to shorten, cut whole items, not words."
license: MIT
metadata:
  category: writing
  summary: "Size each message for its reader and slot, then cut it in half."
  when: "A draft is longer or more technical than its reader needs."
---

# Fit the Channel

Every message has a reader and a slot. A reviewer wants a verdict. A tester
wants things to try. Someone asking for status wants to know if it is running
and whether it needs them. Decide who reads the message and where it lands,
pick the shape that slot calls for, and then cut.

The first draft is almost always too long and too technical. Plan to cut it.

**Why:** Long, dense output is the complaint that comes back most often. The
reader has to dig for the one line they needed, skims past the rest, and asks
again. Every "too long" or "make it human readable" reply is a round trip the
writer could have saved.

## Shapes by slot

| Slot | Shape |
|------|-------|
| Chat answer | The answer in the first line. Detail after, only if asked or needed. |
| Review verdict | One ship or send-back line. Findings tagged **blocking** or **nit**. |
| Tracker comment | A few short sentences, plain words, no tooling or agent detail. |
| Tester note | A bullet list of behaviours to try and what should happen. No implementation. |
| Status report | Running or not, progress (done of total, percent), ETA, what needs you, the command to watch it. |
| Console output | One line per item, a status marker, aligned columns, long text truncated. |
| Decision request | One batched page. Each question has lettered options and a recommended pick. |

## The pattern

1. **Name the reader and the slot** before writing. A PM, a tester and a
   reviewer reading the same change need three different messages.
2. **Pick the shape** from the table, or the nearest one.
3. **Strip what the slot does not need.** Tooling, process and how you found
   it rarely belong outside an engineering channel.
4. **Batch questions.** Two or more open questions go on one page with lettered
   options, so the reader can answer "1A, 2C" once instead of in fragments.
5. **Cut hard before sending.** Read it as the reader and delete anything they
   would skip.
6. **When told "shorter", cut whole items.** Drop the slide, the paragraph,
   the section. Tightening wording on every line keeps the same load and
   usually comes back a second time.

## Boundaries

**Short does not mean vague.** Keep the real names, numbers and commands. A
status report without an ETA is short and useless.

**Do not invent content to fill a shape.** If there is nothing that needs the
reader, say so in one line. Do not add asks or stakeholders nobody mentioned.

For sentence-level rules see [technical writing](../technical-writing/SKILL.md);
to strip machine tells see [unslop](../unslop/SKILL.md).

## The test

Show the message to its intended reader, or imagine it in the slot. They should
find what they came for in the first line and stop reading without missing
anything they needed. If you could delete a whole section and they would not
notice, delete it.

## Where it comes from

Across months of sessions, the most repeated correction was some version of
"too long", "too technical" or "hard for me to read": review comments that
should have been a verdict, tracker comments full of tooling detail, a test
plan that overwhelmed a tester, raw training logs in a terminal, and status
answers that left out the ETA. Each fix was the same: decide the reader, use
the slot's shape, cut.
