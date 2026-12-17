---
name: principle-write-it-down-once
description: "Apply when the user restates a fact, preference or constraint you should already have known, or corrects you in a way that will recur. Write it to the durable place this project keeps standing context in the same turn, say where, and read that place at the start of the next task before asking."
license: MIT
metadata:
  category: agents
  summary: "A correction said twice goes in the project's standing notes, now."
  when: "The user says 'I've told you this' or repeats a fact from an earlier session."
---

# Write It Down Once

A person should state a fact about their work once. The second time they say
it, the failure was yours, not theirs, and the fix is to put it where the next
session will read it, before you do anything else with it.

**Why:** A session's memory is the transcript, and the next session starts
empty. Corrections that live only in a conversation are lost with it. People
learn to repeat themselves in every prompt, which is the cost this skill
exists to remove. "I'll keep that in mind" does not persist.

## What counts as standing context

- **Facts about the environment.** Which stack the test setup mimics, which
  ports are taken, which account owns which repo, which command starts the
  thing.
- **Preferences about the work.** Length of answers, when to commit, what never
  to push, what to ask first.
- **Constraints.** What is read-only, what is billed, what must be torn down.

A one-off instruction for this task is not standing context. If you cannot tell
which it is, ask once: "keep this as a standing rule, or just for this task?"

## The pattern

1. **Notice the repeat.** Phrases like "I've said this", "again", "as before",
   or a fact you can find in an earlier session. A correction you expect to
   recur counts too, even the first time.
2. **Write it in the same turn.** In the file this project reads at session
   start (the agent instructions file, or a memory note), as one line with the
   reason, not as a paragraph. Search first and update the existing line
   instead of adding a near-duplicate.
3. **Say where you put it.** One sentence: what you recorded and in which file.
   The user can then see it, correct it, or move it.
4. **Read before you ask.** At the start of a task, read the standing notes and
   the project instructions. Do not ask a question the notes already answer.
5. **Promote what can be enforced.** If the rule can be a check, a hook or a
   script, it should be, and the note shrinks to a pointer (see
   [Encode Lessons in Structure](../principle-encode-lessons-in-structure/SKILL.md)).
6. **Keep the notes short and true.** Delete a line that has gone stale. A long
   file is read less, and a wrong line is worse than a missing one.

## Keep the secrets out

Standing notes are copied, committed and shared. Record that a credential
exists and where it is kept, never its value (see
[Scope Credentials to One Consumer](../principle-scope-credentials-to-one-consumer/SKILL.md)).

## The test

If the user restates the same fact in a later session, it is because the note
was wrong or unread, and you can say which. Otherwise the second telling never
happens.

Related: [Brief a Cold Reader](../principle-brief-a-cold-reader/SKILL.md),
[Guard the Context Window](../principle-guard-the-context-window/SKILL.md).

## Where it comes from

Across months of sessions, the same facts came back in prompt after prompt:
which environment the test server should copy, what an agent may touch, how long
an answer should be. "I've said this a bunch, we keep forgetting" was said
almost word for word in several projects. The global instructions file now
exists because those lines were typed by hand so often.
