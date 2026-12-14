---
name: principle-encode-lessons-in-structure
description: "Apply when you catch yourself writing the same instruction a second time, or notice a recurring correction. Encode the rule as a lint, metadata flag, runtime check, or script instead of more text."
license: MIT
metadata:
  derived-from: pstack@0.14.4
  category: verification
  summary: "Turn a repeated instruction into a lint, a check, or a script."
  when: "You catch yourself giving the same correction twice."
---

# Encode Lessons in Structure

Encode recurring fixes in mechanisms (tools, code, metadata, automation) instead of textual instructions. Every error, human correction, and unexpected outcome is a learning signal. Capture it, route it, and close the loop.

**Why:** Textual instructions are easy to miss. They require the reader to notice, remember, and comply. Structural mechanisms (lint rules, metadata flags, runtime checks, automation scripts) enforce the rule without cooperation.

**Pattern:**
When you catch yourself writing the same instruction a second time:
1. Ask: can this be a lint rule, a metadata flag, a runtime check, or a script?
2. If yes, encode it. Delete the instruction
3. If no (genuinely requires judgment), make the instruction more prominent and add an example of the failure mode

**Pick the strongest rung.** When more than one mechanism would work, choose the strongest the situation allows (an unrepresentable state that cannot compile, then a lint or banned API that fails CI, then a canonical helper, then a runtime check), because agents copy whatever the surrounding code already does and a weaker guard becomes the next template.

**Reach for the linter first.** A new check belongs in the existing linter (a built-in rule, a restricted-syntax pattern, a small inline rule) before a bespoke guard script. The linter already runs everywhere, and a one-off script is one more thing to wire up and forget.

**A gate is an executable artifact wired into CI.** A gate that only runs when the model remembers to run it is a soft gate wearing a hard gate's label. If a check genuinely needs judgment, label it advisory instead of forcing it into a brittle script.

**Two repos enforcing opposite rules means the convention was never decided.** Decide it once, write it down in one place, and make both linters agree.

**A policy repeated at each call site is the same failure in code.** When the
same check appears at the top of the third method — a permission test, an audit
stamp, a tenancy filter — the instruction has simply been written three times in
a language that compiles. It is still enforced by everyone remembering, and the
fourth method is the one that forgets. Move it to the seam every call already
passes through: the interceptor, the middleware, the decorator, the query
builder. Then the enforcement is structural and adding a method cannot opt out
of it by omission.

Look for the precedent first. A codebase that has this problem usually has one
place where somebody already solved it, and matching that is both cheaper and
more reviewable than inventing a second mechanism beside it.

**Corollary:** Don't paper over symptoms. If the fix is structural, ONLY use the structural fix. The instruction IS the symptom.

**Feedback loop:**
- **Capture every correction.** When the human intervenes or tests fail, decide if it's a one-off or a pattern.
- **Route to the right layer.** One-off -> a durable note wherever this project keeps them. Recurring fix -> skill or lint rule. Systemic issue -> principle.
- **Close the loop.** Don't just record. Apply now or create a concrete todo.

**Anti-patterns:**
- Acknowledging without recording ("I'll keep that in mind" does not persist)
- Recording without routing (a note about a lint rule that should exist is wasted unless the lint rule gets implemented)
- Fixing without generalizing (fixing one instance while leaving the recurring pattern intact)
