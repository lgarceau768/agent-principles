# Zoom walkthrough: agent-principles on opencode

Ten minutes: four minutes of slides, four of live install and demo, two for questions.
Slides are [`docs/deck.html`](deck.html). Open it in a browser, share that window, and use
the arrow keys. `F` goes full screen.

## The one-sentence pitch

Writing code is cheap now. Knowing it works is the scarce part. These are short skills that make
your agent prove its work, and stop you repeating yourself while it does.

## Run of show

| Min | What | Where |
|---|---|---|
| 0:00 | The shift: code is cheap, proof is not | slides 1-2 |
| 1:30 | How skills load (trigger in the description, so context stays small) | slide 3 |
| 2:30 | Install on opencode, live | slide 4, terminal |
| 4:00 | Demo: make the agent prove something | slide 5, opencode |
| 7:30 | Not repeating yourself: standing orders and write-it-down-once | slide 6 |
| 9:00 | Questions, and how to add your own skill | slide 7 |

## Before the call (10 minutes, do it once)

1. **Run the install on a clean profile first.** Not on your own machine.
   ```bash
   export HOME=$(mktemp -d)
   curl -fsSL https://raw.githubusercontent.com/lgarceau768/agent-principles/main/install.sh | bash -s -- --standing-orders
   ls ~/.config/opencode/skills | wc -l                       # expect 59
   opencode debug skill > "$HOME/skills.json"                 # redirect to a file: piping truncates it
   grep -c '"name": "principle-' "$HOME/skills.json"          # expect 51
   ```
   If a count is off, fix the install before the call. Never run `opencode debug skill` on screen: it prints 230 KB of JSON.
2. Open a throwaway project with a tiny function and a test (a discount calculator works well).
3. Close anything with client names in it. Share one window, not the screen.
4. Keep a recording of one clean pass of steps 1-3 as the fallback if the network or the model misbehaves.

## Live install (say this while it runs)

```bash
curl -fsSL https://raw.githubusercontent.com/lgarceau768/agent-principles/main/install.sh | bash -s -- --standing-orders
```

- It clones once and symlinks, so `git pull` or a re-run updates everything.
- opencode already scans `~/.config/opencode/skills`, so there is no config to edit.
- `--standing-orders` adds the always-on rules to `AGENTS.md` between markers. Your own text is untouched, and `--uninstall` removes it.
- Prove it: `ls ~/.config/opencode/skills | wc -l` (59), then ask the agent "which principle skills do you have?"

## Demo prompts (in order)

In opencode, `@skill-id` in a prompt loads that skill explicitly. In normal use the agent picks them up by itself.

1. **Prove it works.**
   `Add a guard so the discount can never go above 100%. @principle-prove-it-works`
   Look for: it breaks the code on purpose and shows the new test failing before it says done.
2. **A check that cannot fail.**
   `This script prints "0 failures". Is that worth trusting? @principle-verify-the-verifier`
   Look for: it asks for a known-bad input and a count of what was actually read.
3. **Rehearse before you demo.**
   `I am demoing this setup tomorrow. Plan the rehearsal. @principle-rehearse-the-live-run`
   Look for: a scripted sequence, a disposable copy, a recording, a teardown step.

If a demo prompt gets a vague answer, that is the story: tighten the skill, push the change, and
re-run the install line. Skills are plain Markdown.

## Not repeating yourself

- **Standing orders** (`templates/standing-orders.md`): the few rules that must always be on.
- **Write it down once** (`principle-write-it-down-once`): when you restate a fact, the agent
  records it in the project's notes in the same turn, tells you which line, and reads the notes
  before it asks you again.
- **Encode lessons in structure**: if the rule can be a check or a script, it should be.

## Likely questions

- *Does this work with Claude Code?* Yes. `--target both`, or use the plugin (see the README).
- *Does it slow the agent down?* Only the skill's short description is always in context. The body loads when the task matches.
- *Can we add our own?* One folder, one `SKILL.md`, `node scripts/lint.mjs` to check it.
- *Where did these come from?* Corrections that kept getting typed by hand, turned into skills.
