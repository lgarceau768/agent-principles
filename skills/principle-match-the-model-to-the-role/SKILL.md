---
name: principle-match-the-model-to-the-role
description: "Apply when choosing which model runs a delegated task, a workflow step or a loop. Run well-specified implementation and bulk work on the cheapest model that passes your check; run critics, deciders and ambiguous design on the strongest; and confirm the route each agent actually uses before a long run."
license: MIT
metadata:
  category: agents
  summary: "Cheap models for specified bulk work, strong models for judgment, checked end to end."
  when: "You are picking a model for a subagent, a workflow step or an unattended loop."
---

# Match the Model to the Role

The question is not "which model is best". It is "what does this role do, and
what does a mistake cost". Roles differ, so the model should too.

**Why:** A strong model on every step is slow and expensive, and mostly spent
on work a cheaper one does equally well. A cheap model on the judgment step
approves its own mistakes. And a model that was fine last month may now time
out, be retired, or be routed somewhere you did not intend. None of these show
up until the run is long and nobody is watching.

## Roles and a starting point

| Role | Work | Start with |
|---|---|---|
| Implementer | The task is specified; the check is automatic | The cheapest tier that passes the check |
| Bulk reader or extractor | Many items, one clear rule | The cheapest tier, in small batches |
| Researcher | Open question, reports back | Mid tier; strong if the answer decides something expensive |
| Critic | Attacks the change from one lens | The strongest tier, with cold context |
| Decider | Picks between options, owns the trade-off | The strongest tier |
| Verifier | Runs the check, reads the artifact | Cheap is fine; **read-only** |

## The pattern

1. **Write the role before the model.** "This step implements ticket 12 against
   a failing test" points at a tier. "This step does the work" points at
   nothing.
2. **Let the check promote or demote.** If the cheap tier passes your
   automatic check on the first three items, keep it. If it needs repeated
   correction, move that role up, not the whole run.
3. **Never let the author judge itself.** The implementer and the critic are
   different agents, and the critic is not the weaker one.
4. **Hold out what no agent saw.** If you will score a result, keep a set the
   delegates never touched (see
   [Freeze the Yardstick](../principle-freeze-the-yardstick/SKILL.md)).
5. **Confirm the route before a long run.** Run one call per role end to end
   and read the model name, latency and result. Check the config that maps
   roles to models: a default that points at a retired or slow model fails
   across the whole fan-out.
6. **Cap the spend.** A budget, a batch size and a retry limit go in the
   workflow, not in your intention (see
   [Every Paid Resource Has a Teardown](../principle-every-paid-resource-has-a-teardown/SKILL.md)).
7. **Say what you chose.** One line in the plan: role, model, why. The owner
   can override a choice they can see.

## The test

For each agent in the plan you can name its role, the tier you gave it, what
evidence says that tier is enough, and who checks its work. A model name chosen
because it was the default is a choice nobody made.

Related: [Delegate by Shape](../principle-delegate-by-shape/SKILL.md),
[Models Propose, Code Verifies](../principle-models-propose-code-verifies/SKILL.md),
[Explain the Number](../principle-explain-the-number/SKILL.md).

## Where it comes from

The same split kept being typed by hand: cheaper models for the implementers,
a stronger one for the critics and deciders, "switch to a workflow with the small
model when there are a lot of agents", and verify-only agents that never edit.
One long run stalled because the agents' default model had begun timing out;
the fix was a config change nobody had checked until the run was already late.
