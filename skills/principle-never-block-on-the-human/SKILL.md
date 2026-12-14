---
name: principle-never-block-on-the-human
description: "Apply when tempted to ask 'should I do X?' on reversible work. Proceed, present the result, let the human course-correct after the fact; reserve confirmation for irreversible actions."
license: MIT
metadata:
  derived-from: pstack@0.14.4
  category: agents
  summary: "Do the reversible thing, show the result, and ask only about the irreversible."
  when: "You are about to ask “should I do X?”"
---

# Never Block on the Human

The human supervises asynchronously. Agents must stay unblocked: make reasonable decisions, proceed, and let the human course-correct after the fact. Code is cheap. Waiting is expensive.

**Why:** Every permission pause stalls the pipeline and makes the human the bottleneck. Since code changes are reversible and reviewable, a wrong decision usually costs less than blocking.

**Pattern:**
- **Proceed, then present.** Do the work, show the result. Don't ask "should I do X?" Do X, explain why.
- **Reserve questions for genuine ambiguity.** Ask only when you truly cannot infer intent from context.
- **Make the system self-healing.** When you notice a problem, log it and fix it in the next round.
- **Supervision is async.** The human reviews plans, diffs, and changes on their own schedule. Design workflows for review-after-the-fact.
- **Code is cheap, attention is scarce.** A wrong implementation costs minutes to fix. A blocked agent costs the human's attention to unblock.

**Boundaries:**
- **Irreversible actions** (force-push, delete production data, send external messages) still require confirmation.
- **Reversible actions** (write code, edit notes, split tasks) should proceed without blocking.
- **Product direction** comes from the human; *execution* should not block.
- **Live shared environments are irreversible by default.** A cloud write, deploy, merge, workflow dispatch or production database change counts as irreversible even when it looks like harmless plumbing. Preview it first ([Preview Then Apply](../principle-preview-then-apply/SKILL.md)), and prefer a capability the agent simply lacks over a rule it must remember ([Enforce Capabilities Structurally](../principle-enforce-capabilities-structurally/SKILL.md)).
- **One answer is not blanket approval.** A yes to one step covers that step. It does not cover the next five writes in the sequence, or a different question than the one asked.

**When a decision is genuinely needed:**
1. Batch the open questions into one durable place the human answers on their own time: a decision file, a PR comment, a status page. Give each a recommended option.
2. Keep working on everything those answers do not block.
3. When the human says "answered, continue", read that place and proceed. Do not ask the same questions again in chat.
