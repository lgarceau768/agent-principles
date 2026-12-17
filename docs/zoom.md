# Zoom walkthrough: agent-principles on opencode

Eight minutes. Slides are [`docs/deck.html`](deck.html): open it in a browser, share that window,
arrow keys to move, `F` for full screen.

**Pitch, one sentence:** writing code is cheap now, knowing it works is the scarce part, and these
are short skills that make your agent prove its work, delegate sensibly, and stop you repeating yourself.

## Run of show

| Min | Slide | Say |
|---|---|---|
| 0:00 | 1. Hero | Code is cheap, proof is not. Four habits. |
| 1:00 | 2. Four habits | Prove it, rehearse it, delegate it, say it once. One example each. |
| 2:30 | 3. How it works | One trigger line per skill is always in context. The body loads only on a match. |
| 3:30 | 4. Install | Run the line live. |
| 5:00 | 5. Try it live | Run the three prompts. |
| 7:30 | | Questions, how to add your own. |

## Before the call (10 minutes, once)

1. **Run the install on a clean profile first, not on your own machine.**
   ```bash
   export HOME=$(mktemp -d)
   curl -fsSL https://raw.githubusercontent.com/lgarceau768/agent-principles/main/install.sh | bash -s -- --standing-orders
   ls ~/.config/opencode/skills | wc -l                       # expect 61
   opencode debug skill > "$HOME/skills.json"                 # redirect to a file: piping truncates it
   grep -c '"name": "principle-' "$HOME/skills.json"          # expect 53
   ```
   Never run `opencode debug skill` on screen: it prints 230 KB of JSON.
2. Open a throwaway project with a tiny function and a test (a discount calculator works well).
3. Close anything with client names in it. Share one window, not the screen.
4. Run each demo prompt once. Discovery is checked; the agent's behaviour on these prompts is not.
5. Keep a recording of one clean pass as the fallback.

## Live install

```bash
curl -fsSL https://raw.githubusercontent.com/lgarceau768/agent-principles/main/install.sh | bash -s -- --standing-orders
```

- It clones once and symlinks, so a re-run updates everything.
- opencode already scans `~/.config/opencode/skills`: no config to edit.
- `--standing-orders` adds the always-on rules to `AGENTS.md` between markers. Your text is untouched; `--uninstall` removes the block.

## Demo prompts

In opencode, `@skill-id` loads a skill explicitly. Normally the agent picks it up by itself.

1. `Add a guard so the discount can never go above 100%. @principle-prove-it-works`
   Look for: it breaks the code on purpose and shows the new test failing before it says done.
2. `Fix these five small tickets. @principle-delegate-by-shape`
   Look for: it names the shape (independent pieces), keeps shared state local, forbids verifiers from editing, and reads the artifacts.
3. `I am demoing this tomorrow. Plan the rehearsal. @principle-rehearse-the-live-run`
   Look for: a scripted sequence, a disposable copy, a recording, a teardown step.

If an answer is vague, that is the story: tighten the skill, push, re-run the install line.

## Likely questions

- *Claude Code too?* Yes: `--target both`, or the plugin (see the README).
- *Slows the agent?* Only each skill's one-line trigger is always in context.
- *Our own skills?* One folder, one `SKILL.md`, `node scripts/lint.mjs`.
- *Where from?* Corrections that kept being typed by hand, turned into skills.
