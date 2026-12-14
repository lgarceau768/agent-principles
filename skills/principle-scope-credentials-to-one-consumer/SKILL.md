---
name: principle-scope-credentials-to-one-consumer
description: "Apply when handling any token, key, or secret, adding a tool that needs one, or publishing material mined from private work. Give each credential one consumer and one target, pass references not values, keep it off argv and out of logs and transcripts, disable dependent features visibly when it is missing, rotate anything pasted into a chat, and scrub before publishing."
license: MIT
metadata:
  category: reliability
  summary: "Each secret reaches exactly one consumer, and nothing sensitive leaves in what you publish."
  when: "You wire up a token or key, or you are about to publish something drawn from private work."
---

# Scope Credentials to One Consumer

A credential should reach exactly the one process that needs it, for exactly
the one target it is for. Everything else about handling secrets follows from
that: where they are stored, how they are passed, how you check they work, and
what happens when one is missing.

**Why:** Secrets spread by default. A child process inherits the whole parent
environment, so a key exported for one tool is readable by every server the
shell starts. A machine-wide store is readable from every repository, so one
client's token sits on the path of every other project. A value on a command
line is visible in the process list for the life of the process. A secret
echoed to check it, or pasted into a chat, lands in a transcript that outlives
the session. None of these look like a leak at the moment they happen.

## The pattern

1. **One file per key per target.** Store secrets outside every repository,
   split so that a tool working on one target can only reach that target's
   keys. The repository carries key names, never values.
2. **Pass references.** Config holds a pointer (an environment variable name,
   a keychain item, a command that fetches it) resolved at the moment of use.
   Tools that generate config emit the fetch expression, not the value.
3. **Never on argv, never echoed.** Read secrets from a file descriptor, stdin,
   or the environment of the one child that needs them. To check one works,
   use a status command that reports valid or invalid without printing it.
4. **Missing means visibly off.** If a credential is unset or declined, the
   feature that needs it is registered disabled and says so. It does not run
   in a degraded mode that quietly skips the part the key was for.
5. **Rotate what was exposed.** If a secret appears in a chat, a log, or a
   transcript, use it if you must, say plainly that it needs rotating, and put
   the replacement in the store.
6. **Scrub before publishing.** Before anything drawn from private work goes
   public, make a deliberate pass for secrets, personal data, and client or
   business identifiers. Abstract to the idea, not the instance.

## Boundaries

**This is not a mandate for a vault product.** Files with tight permissions in
a per-target directory meet the bar. The scope is the property, not the tool.

**Scrubbing is a pass, not a regex.** A secret scanner catches tokens. It does
not catch a client's name in a sentence. Read what you publish as a stranger
would.

## The test

Start the consumer, then from a sibling process look at the process list and
the inherited environment: the secret should appear in neither. Grep your
logs, the transcript, and the diff for a canary value you planted in the
store: zero hits. Unset the credential and run the feature: it should refuse
with a message naming what is missing.

## Where it comes from

A set of developer tools that each needed tokens for different services and
clients. The rules grew one incident at a time: one file per key because every
server inherited the parent environment, then one directory per target because
one client's token must not be reachable from another's repository. A design
check that ran without its token compared against ticket text instead, said
nothing, and missed real differences. Separately, a live token was pasted into
a chat and had to be rotated. See also
[Boundary discipline](../principle-boundary-discipline/SKILL.md).
