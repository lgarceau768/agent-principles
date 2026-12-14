---
name: principle-preview-then-apply
description: "Apply when running or building any bulk, destructive, or shared-data operation: a fix script, seeder, cleanup, migration, or cloud write. Plan, print a read-only preview with a fingerprint, and apply only that same fingerprint after a human confirms it, per target, inside a transaction, with a rollback manifest. Tag what you create."
license: MIT
metadata:
  category: reliability
  summary: "Preview the exact change with a fingerprint; apply only what was previewed and confirmed."
  when: "You are about to write, delete, or repair data that other people also use."
---

# Preview Then Apply

Every operation that changes shared data has two modes. The default mode is a
read-only preview that prints exactly what would change and a fingerprint of
that plan. The apply mode takes the fingerprint back, refuses if the plan it
would run now differs, and needs an explicit confirmation naming the
environment. Nothing writes on the first run.

**Why:** A wrong filter in a hand-run bulk statement is destructive, and it is
destructive on the first try. Reviewing the script does not help much, because
the damage comes from the data the script meets, not the text of the script.
The other failure is quieter: a human approves plan A, the data moves, and the
tool runs plan B. A fingerprint makes "approved A, ran B" a refusal instead of
an incident.

## The pattern

1. **Plan without side effects.** Compute the full set of targets and the
   change for each. Pin targets by explicit id where a rule like "no link means
   orphaned" could sweep up legitimate rows.
2. **Preview.** Print the exact changes (counts, ids, before and after values)
   and a fingerprint, a hash of the plan. A dry run against a database runs the
   real statements inside a transaction that ends in rollback.
3. **Apply only the previewed plan.** Apply takes the fingerprint and an
   explicit confirmation naming the environment. Recompute the plan; if the
   fingerprint differs, refuse with "stale plan" and preview again.
4. **Apply per target, in a transaction or savepoint**, so one bad target rolls
   back alone and the rest are not left half-done.
5. **Write a rollback manifest** before each write: the prior values, keyed by
   id, in a file the undo step reads. Log every apply to an audit trail.
6. **Tag everything you create.** Seeded or fabricated records carry a marker
   (a run id, a prefix) so cleanup can find them. Check that the marker
   survives the insert path; triggers and rewrites can strip it. Records that
   cannot carry a tag go into a local ledger and are removed by exact id.
7. **Default to read-only on shared and cloud accounts.** Credentials handed
   over "for reading" stay read-only. A write happens only when the human asked
   for that specific action. Some environments are never writable from the
   tool at all, whatever flags are passed.

## Boundaries

**It is not a confirmation prompt on a script that already ran its plan.** The
preview must be the plan that will run, and the fingerprint is what ties them
together. A "continue? (y/n)" before an unseen change approves nothing.

**One confirmation covers one plan.** Answering a different question, or
approving step one of a sequence, does not license the next write. See
[never block on the human](../principle-never-block-on-the-human/SKILL.md) for
where the human gate belongs, and
[make operations idempotent](../principle-make-operations-idempotent/SKILL.md)
for reruns after an ambiguous failure.

**When the tool falls short, extend the tool.** A one-off statement typed
straight into a shared environment skips every protection above. Add the
operation to the tool, with its guard and preview, and run it from there.

## The test

Run the operation with no flags: nothing in the target changes, and you get a
list of exact changes plus a fingerprint. Change one target row, then apply
with the old fingerprint: it refuses. Apply with the fresh fingerprint and
confirmation, then run the undo from the manifest: the data matches the
pre-apply snapshot. Query by your tag afterwards: every created record is
found.

## Where it comes from

A test-data tool for lower environments of a shared database. People kept
asking for one-off fix statements, and one proposed cleanup rule would have
wiped about a thousand legitimate rows. The tool grew named operations, a
preview with a fingerprint, apply with an environment confirmation, per-target
savepoints, rollback manifests, and a hard refusal to write to the higher
environment. Separately, seeded records lost their tag to an id-rewriting
trigger, and a randomly valued test record leaked into a real calculation.
