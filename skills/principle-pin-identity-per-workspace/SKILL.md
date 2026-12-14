---
name: principle-pin-identity-per-workspace
description: "Apply when a machine has more than one identity for the same tool (two GitHub accounts, several cloud profiles, a model gateway and a direct provider), or when a call fails with not-found or access-denied. Build a map of which identity each workspace uses, keep it in one file, pin the identity per command, and let a hook say so when a call would run as the wrong one."
license: MIT
metadata:
  category: reliability
  summary: "Map which account, profile and gateway each workspace uses; pin it per call."
  when: "A machine has two accounts for one tool, or a call 404s that should not."
---

# Pin Identity per Workspace

A developer with a work account, a personal account, five cloud environments
and a model gateway has a fact the agent cannot see: which identity this repo
needs. Write that fact down once per workspace, and make every call carry the
identity it needs instead of relying on whatever is active.

**Why:** The wrong identity rarely says so. A private repo answers "not found",
a cloud call returns an empty list or "access denied", and a model call bills
to the wrong account. Each looks like a different bug, so the agent investigates
the repo, the code or the network. The owner then types the same correction
("switch accounts", "use the read-only profile", "go through the gateway") in
session after session. Switching the global identity to fix one call breaks
the next call in another workspace, and an exported token silently outranks
the login either way.

## The pattern

1. **Inventory the identities.** List what the machine can act as: logged-in
   CLI accounts (`gh auth status`), cloud profile *names* (never their
   secrets), gateway and provider environment variables, SSH host aliases, and
   any token exported in the shell profile. Note which one wins when several
   are present.
2. **Inventory the targets.** Group repositories by remote owner, and note which
   folders hold which kind of work. Search past sessions or memory for
   corrections like "wrong account", "switch to", "use the X profile" and
   "read only". Each one is a row the map is missing.
3. **Write one map, then point at it.** Keep the owner-to-account table in one
   file a script can read. Put a short environment note in an instructions
   file at the root of each workspace folder (one the agent loads for every
   repo below it, kept outside the repos so nothing personal is committed).
   The note covers the account, the environments with their profile and
   whether writes are allowed, the model route, and commit rules.
4. **Pin per command, never switch globally.** Run each call with its identity
   set for that call only (for example a per-command token or `--profile`).
   Unset ambient tokens for that call when they would outrank the login.
5. **Let structure say it.** Add a pre-command hook that reads the map, works
   out the target from the command or the working directory, and tells the
   agent the exact pinned form when the call would run as the wrong identity.
   It should hint, not block: reads against public resources work with any
   account.
6. **Record unknowns instead of guessing.** If the evidence does not name an
   environment's account, write "not recorded, ask" in the map. Ask once, then
   add the answer.

## Boundaries

**The map holds references, not secrets.** Account names, profile names,
environment names and which secret store holds a key. Never the token or key
itself (see [scope credentials to one consumer](../principle-scope-credentials-to-one-consumer/SKILL.md)).

**Write permission is part of the map.** "This environment is read-only" is the
row that prevents the expensive mistake. Default every environment to read-only
unless the owner says otherwise (see [preview then apply](../principle-preview-then-apply/SKILL.md)).

## The test

From a repo in each workspace, run one read through every tool that has more
than one identity, without setting anything by hand. Each either runs as the
identity the map names, or the hook prints the pinned command that does. A
"not found" is then explained before anyone debugs the repo.

## Where it comes from

A machine with two GitHub accounts, several short-lived cloud profiles per
environment, and a policy that tooling calls go through a gateway. Across a few
months of sessions the owner wrote about sixty corrections of the same kind:
switch the account and switch it back, use this profile and only read, route
through the gateway, unset the token that outranks the login. A memory note
about the accounts existed in four separate projects, each slightly different.
A single owner-to-account file, per-workspace notes, and a hint hook replaced
all of them.
