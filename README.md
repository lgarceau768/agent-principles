<div align="center">

<img src="docs/assets/hero.svg" alt="agent-principles: the house rules, kept in good order" width="100%">

<br>

[![lint](https://github.com/lgarceau768/agent-principles/actions/workflows/lint.yml/badge.svg)](https://github.com/lgarceau768/agent-principles/actions/workflows/lint.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-16181d?style=flat-square)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/format-Agent%20Skills-16181d?style=flat-square)](https://agentskills.io)
[![opencode](https://img.shields.io/badge/opencode-one%20line%20install-16181d?style=flat-square)](#-install)
[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-d97757?style=flat-square&logo=claude&logoColor=white)](#-install)
[![Dependencies: none](https://img.shields.io/badge/dependencies-none-3fb950?style=flat-square)](scripts/lint.mjs)

<h3><i>"The rules of the house, madam, are posted in the hall."</i></h3>

[Install](#-install) · [Principles](#-agent-principles) · [Craft](#-lstack-skills) · [How it works](#%EF%B8%8F-how-it-works) · [Contributing](#-contributing)

</div>

---

## 📜 Good evening

**Engineering principles and craft skills your coding agent loads exactly when the work calls for them.**

<table>
<tr>
<td width="33%" valign="top">

### 🧭 Principles
How to think about a problem: design, simplicity, verification, reliability, and working as an agent.

</td>
<td width="33%" valign="top">

### 🧰 Craft
How the work is written: test-first, TypeScript, comment audits, and plain prose.

</td>
<td width="33%" valign="top">

### 🎯 Loaded on demand
Each skill carries an "Apply when…" trigger, so your context stays small and the advice arrives when it is relevant.

</td>
</tr>
<tr>
<td valign="top">

### 🔌 Portable
Each file uses only the five portable frontmatter fields, so it loads unchanged in any Agent Skills host.

</td>
<td valign="top">

### 🧪 Linted
`node scripts/lint.mjs` checks every skill and that this README is current. CI runs it on every push and pull request.

</td>
<td valign="top">

### 📦 No dependencies
The lint script needs nothing beyond Node.

</td>
</tr>
</table>

---

> These are a collection of the skills I've curated, use daily, and find to fit for my workflow best.
>
> — [Luke Garceau](https://github.com/lgarceau768)

Each skill is one short, opinionated `SKILL.md` about a class of problem: where
validation belongs, when a test actually proves anything, what to delete before
you add something new. They work as a checklist for an agent and as a reminder
for a person.

The marketplace holds two plugins. Install either, or both:

| Plugin | What it covers |
|---|---|
| 🧭 [**agent-principles**](#-agent-principles) | How to think about a problem: design, simplicity, verification, reliability, and working as an agent. |
| 🧰 [**lstack-skills**](#-lstack-skills) | How the work is written: test-first, TypeScript, comment audits, and plain prose. |

> [!TIP]
> These skills are not loaded all the time. Each one carries a trigger
> ("Apply when…"), so the agent loads a principle only when the task in front of
> it matches. Your context stays small, and the advice arrives when it is relevant.

### Verification is the scarce part

Writing code is cheap now. Knowing it works is not. The ✅ [Verification](#-verification) group
is the centre of this repo: prove the real artifact, show a check can fail before you trust it,
rehearse the live run, test setup from a clean machine, and hand the reviewer a budget instead of
a wall of diff. The 🤖 [agents](#-working-as-an-agent) group covers how to delegate: when to fan out,
and which model fills which role. See the [Zoom walkthrough](docs/zoom.md) for a ten-minute tour.

## 🚀 Install

**opencode** (one line, no plugin system needed):

```bash
curl -fsSL https://raw.githubusercontent.com/lgarceau768/agent-principles/main/install.sh | bash
```

That clones the repo to `~/.local/share/agent-principles` and links every skill into
`~/.config/opencode/skills`, where opencode finds them on its own. Restart opencode, then
ask it which skills it has. Run the same line again to update.

Add the always-on rules too (the few that must not wait for a trigger, such as "done means
you showed the output"). They go between markers in `~/.config/opencode/AGENTS.md`, and your
own text there is left alone:

```bash
curl -fsSL https://raw.githubusercontent.com/lgarceau768/agent-principles/main/install.sh | bash -s -- --standing-orders
```

<details>
<summary><b>More installer options</b></summary>

| Flag | Effect |
|---|---|
| `--project` | Install into `./.opencode/skills` for this repo only. |
| `--target claude` or `both` | Install into `~/.claude/skills` as well, or instead. |
| `--copy` | Copy the folders instead of symlinking them. |
| `--only principles` or `craft` | Install one of the two sets. |
| `--list` | Show what would be installed and change nothing. |
| `--uninstall` | Remove the skills and the standing-orders block. |

Prefer to do it by hand? opencode also reads `~/.claude/skills` and `.claude/skills`, so the
plain-skills copy below works for it unchanged.

</details>

**Claude Code, as a plugin:**

```text
/plugin marketplace add lgarceau768/agent-principles
/plugin install agent-principles@agent-principles
/plugin install lstack-skills@agent-principles
```

<details>
<summary><b>Claude Code, as plain skills</b> (no plugin namespace)</summary>

```bash
git clone https://github.com/lgarceau768/agent-principles.git
cp -rf agent-principles/skills/* ~/.claude/skills/                         # principles
cp -rf agent-principles/plugins/lstack-skills/skills/* ~/.claude/skills/   # craft
# use .claude/skills/ instead to scope them to one project
```

</details>

<details>
<summary><b>Any other Agent Skills host</b></summary>

Copy the directories under [`skills/`](skills/) and
[`plugins/lstack-skills/skills/`](plugins/lstack-skills/skills/) into the host's
skills folder.
Each file uses only the five portable frontmatter fields, so it loads unchanged.

Keep the directories together, because several skills link to each other by
relative path.

</details>

## 🧭 agent-principles

How to think about a class of problem.

<!-- skills:begin -->
<p>
  <img alt="skills" src="https://img.shields.io/badge/skills-53-6f42c1">
  <img alt="derived from pstack" src="https://img.shields.io/badge/derived%20from-pstack%200.14%E2%80%930.15-555">
  <img alt="original" src="https://img.shields.io/badge/original-29-2ea44f">
</p>

| | Group | What it's about |
|---|---|---|
| 🧱 | [Design and structure](#-design-and-structure) | Shape the code before you write it. |
| ✂️ | [Simplicity](#%EF%B8%8F-simplicity) | Less code, fewer layers, smaller diffs. |
| ✅ | [Verification](#-verification) | Know it works, and leave proof a reviewer can rerun. |
| 🛡️ | [Reliability and security](#%EF%B8%8F-reliability-and-security) | Behave correctly under retries, races, and hostile callers. |
| 🤖 | [Working as an agent](#-working-as-an-agent) | Spend context and the human's attention carefully. |

### 🧱 Design and structure

> Shape the code before you write it.

| Skill | The idea | Reach for it when… |
|---|---|---|
| **[Boundary discipline](skills/principle-boundary-discipline/SKILL.md)** | Validate at the edges, trust the inside, keep business logic pure. | Wiring validation, error handling, or a framework adapter. |
| **[Copy the working neighbor](skills/principle-copy-the-working-neighbor/SKILL.md)** 🆕 | Before inventing a way, find the way that already works nearby and follow it. | A step fails and you are about to invent a workaround. |
| **[Exhaust the design space](skills/principle-exhaust-the-design-space/SKILL.md)** | Prototype two or three real alternatives before you commit. | The decision is novel and the codebase has no precedent. |
| **[Experience first](skills/principle-experience-first/SKILL.md)** | The product is the experience. Choose delight over convenience. | Scope, UX, or polish trade-offs come up. |
| **[Foundational thinking](skills/principle-foundational-thinking/SKILL.md)** | Get the data structures right first and the code that follows becomes obvious. | Choosing core types, or deciding what to scaffold before features. |
| **[Model the domain](skills/principle-model-the-domain/SKILL.md)** | Put the domain in a data structure, not in a pile of if/else. | A feature adds one more branch or one more boolean to keep in sync. |
| **[One owner per fact](skills/principle-one-owner-per-fact/SKILL.md)** 🆕 | Each fact is defined once; every other copy is derived or tested. | You are about to retype a list, a number or a mapping. |
| **[Probe the seam](skills/principle-probe-the-seam/SKILL.md)** 🆕 | A documented hook or listed option is not proof it works. Send it a real request first. | A design rests on an extension point, limit or option you have not exercised. |
| **[Redesign from first principles](skills/principle-redesign-from-first-principles/SKILL.md)** | Build it as if the new requirement had been there on day one. | A new requirement is about to be bolted onto an old design. |
| **[Type system discipline](skills/principle-type-system-discipline/SKILL.md)** | Use the compiler as a proof assistant and make illegal states impossible to write. | Designing types or reviewing a signature in any typed language. |

### ✂️ Simplicity

> Less code, fewer layers, smaller diffs.

| Skill | The idea | Reach for it when… |
|---|---|---|
| **[Laziness protocol](skills/principle-laziness-protocol/SKILL.md)** | Borrow a tired maintainer's instincts: the least code that solves it. | You feel the urge to add a layer, abstraction, or new signal. |
| **[Migrate callers then delete legacy apis](skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md)** | Move every caller to the new API and delete the old one in the same pass. | A new internal API lands while old callers still exist. |
| **[Minimize reader load](skills/principle-minimize-reader-load/SKILL.md)** | Count the layers to trace and the state to hold, then shrink both. | Code is hard to follow, or you are about to add indirection. |
| **[Subtract before you add](skills/principle-subtract-before-you-add/SKILL.md)** | Delete dead weight first, then build on the smaller base. | Sequencing an addition, refactor, or rewrite. |
| **[Trace every hunk to the ask](skills/principle-trace-every-hunk-to-the-ask/SKILL.md)** 🆕 | Every changed line should answer part of the request; anything else is named or removed. | A diff is ready and you are about to open or approve the PR. |

### ✅ Verification

> Know it works, and leave proof a reviewer can rerun.

| Skill | The idea | Reach for it when… |
|---|---|---|
| **[Attack the premise](skills/principle-attack-the-premise/SKILL.md)** | After two failed fixes, test the assumption they share, not a third fix. | A second fix built on the same idea has just failed the same check. |
| **[Build the lever](skills/principle-build-the-lever/SKILL.md)** | Write the codemod or script instead of doing it by hand. | The work is more than a couple of obvious edits. |
| **[Characterize before you change](skills/principle-characterize-before-you-change/SKILL.md)** 🆕 | Pin what the code does now, with a test that runs it, before you change it. | The suite is green but nothing executes the lines you are about to edit. |
| **[Design guards people keep on](skills/principle-design-guards-people-keep-on/SKILL.md)** 🆕 | Build guards clear and quiet enough that nobody switches them off. | You add a blocking check, or you are about to use a skip flag. |
| **[Done means converged everywhere](skills/principle-done-means-converged-everywhere/SKILL.md)** 🆕 | Merged on one branch is not done; done is every copy of the change caught up. | You are about to say a change is shipped or merged. |
| **[Encode lessons in structure](skills/principle-encode-lessons-in-structure/SKILL.md)** | Turn a repeated instruction into a lint, a check, or a script. | You catch yourself giving the same correction twice. |
| **[Explain the number](skills/principle-explain-the-number/SKILL.md)** | Know what bounds a measured number and what else it could be measuring. | You are about to quote a speedup, latency, throughput or eval score. |
| **[Fix root causes](skills/principle-fix-root-causes/SKILL.md)** | Reproduce, ask why until you reach the cause, and fix it there. | Debugging, especially when a nil check would make it go away. |
| **[Fix the whole class](skills/principle-fix-the-whole-class/SKILL.md)** 🆕 | Fixing one instance of a bug leaves its siblings; fix the class and its source. | Your diff patches one handler that has near-identical neighbours. |
| **[Freeze the yardstick](skills/principle-freeze-the-yardstick/SKILL.md)** 🆕 | Fix the grader, the held-out set and your prediction before you look at results. | You are about to run a benchmark, eval or comparison and say what improved. |
| **[Independent adversarial review](skills/principle-independent-adversarial-review/SKILL.md)** 🆕 | Have reviewers who don't share your context each attack the change from one angle. | A change is done and you are about to call it ready. |
| **[Prove it works](skills/principle-prove-it-works/SKILL.md)** | Check the real artifact, and show each guard test failing on purpose. | You are about to say “done”. |
| **[Refute before you repeat](skills/principle-refute-before-you-repeat/SKILL.md)** 🆕 | A report is a pointer to evidence. Try to disprove it before you act on it or pass it on. | A short claim is about to drive a fix or go into a comment. |
| **[Rehearse the live run](skills/principle-rehearse-the-live-run/SKILL.md)** 🆕 | Run the exact live sequence once, privately, and keep the recording. | A demo, deploy or handoff is coming and you have only tested the parts. |
| **[Sequence verifiable units](skills/principle-sequence-verifiable-units/SKILL.md)** | Small steps that each end green, ordered so the history proves itself. | Running a sweep or migration, or stacking commits and PRs. |
| **[Test behavior not implementation](skills/principle-test-behavior-not-implementation/SKILL.md)** | Assert what callers observe; survive refactors, fail on real breakage. | You write, change or decide whether to keep a test. |
| **[Verify from a clean room](skills/principle-verify-from-a-clean-room/SKILL.md)** 🆕 | Test setup instructions on a machine that has none of your state. | You wrote install or setup steps and have only run them where you already work. |
| **[Verify the verifier](skills/principle-verify-the-verifier/SKILL.md)** 🆕 | A clean result counts only after you've shown the check could fail. | A check says zero failures, nothing found, or fixed, and you're about to quote it. |

### 🛡️ Reliability and security

> Behave correctly under retries, races, and hostile callers.

| Skill | The idea | Reach for it when… |
|---|---|---|
| **[Authorize before you look up](skills/principle-authorize-before-you-look-up/SKILL.md)** 🆕 | Check permission before the fetch, or 403 vs 404 leaks what exists. | An endpoint or handler takes an id from the caller. |
| **[Every paid resource has a teardown](skills/principle-every-paid-resource-has-a-teardown/SKILL.md)** 🆕 | Anything that bills gets its stop step planned at launch and run before you leave. | You are about to launch a cloud resource or a long unattended run that costs money. |
| **[Make operations idempotent](skills/principle-make-operations-idempotent/SKILL.md)** | Running it twice, or after a crash, ends in the same state. | Designing commands, startup steps, or retry loops. |
| **[Measure cost on adversarial inputs](skills/principle-measure-cost-on-adversarial-inputs/SKILL.md)** 🆕 | Time regex and scanner changes on hostile inputs, because tests only check answers. | A diff touches a regex, a scanner loop or per-line work on big inputs. |
| **[Models propose code verifies](skills/principle-models-propose-code-verifies/SKILL.md)** 🆕 | Let the model draft; let code check every claim against the source before anyone relies on it. | A model's summary, extraction, or draft will be stored or shown. |
| **[Operable unattended loops](skills/principle-operable-unattended-loops/SKILL.md)** 🆕 | A loop that runs without you needs controls, self-cleanup, explicit signals, and a status answer. | You build or run a loop, drain, or daemon, or someone asks for its status or ETA. |
| **[Pin identity per workspace](skills/principle-pin-identity-per-workspace/SKILL.md)** 🆕 | Map which account, profile and gateway each workspace uses; pin it per call. | A machine has two accounts for one tool, or a call 404s that should not. |
| **[Preview then apply](skills/principle-preview-then-apply/SKILL.md)** 🆕 | Preview the exact change with a fingerprint; apply only what was previewed and confirmed. | You are about to write, delete, or repair data that other people also use. |
| **[Scope credentials to one consumer](skills/principle-scope-credentials-to-one-consumer/SKILL.md)** 🆕 | Each secret reaches exactly one consumer, and nothing sensitive leaves in what you publish. | You wire up a token or key, or you are about to publish something drawn from private work. |
| **[Separate before serializing shared state](skills/principle-separate-before-serializing-shared-state/SKILL.md)** | Give each writer its own target before reaching for locks. | Concurrent actors might write the same file, key, or branch. |
| **[Unknown is not green](skills/principle-unknown-is-not-green/SKILL.md)** 🆕 | Pass only on a positive observation; missing or errored readings block. | A check's error, empty or catch path returns the same value as its pass path. |

### 🤖 Working as an agent

> Spend context and the human's attention carefully.

| Skill | The idea | Reach for it when… |
|---|---|---|
| **[Brief a cold reader](skills/principle-brief-a-cold-reader/SKILL.md)** 🆕 | A handoff is a brief someone with no context can execute, not a chat summary. | You stop mid-task, delegate, or move work to a fresh session. |
| **[Budget the reviewers attention](skills/principle-budget-the-reviewers-attention/SKILL.md)** 🆕 | Spend the reviewer's attention only on what needs a human, and say how much it costs. | You open a PR or report too big for a person to read line by line. |
| **[Delegate by shape](skills/principle-delegate-by-shape/SKILL.md)** 🆕 | Fan out independent, bulky or adversarial work; keep the rest in the main thread. | You are about to dispatch subagents, or are doing a many-part job alone. |
| **[Enforce capabilities structurally](skills/principle-enforce-capabilities-structurally/SKILL.md)** 🆕 | Make forbidden actions impossible for the agent, not merely discouraged in its prompt. | You are about to tell an agent \"never do X\" in a prompt. |
| **[Guard the context window](skills/principle-guard-the-context-window/SKILL.md)** | Every token has to earn its place. Send bulk output to subagents. | Large files, long outputs, or wide fan-out fill the context. |
| **[Match the model to the role](skills/principle-match-the-model-to-the-role/SKILL.md)** 🆕 | Cheap models for specified bulk work, strong models for judgment, checked end to end. | You are picking a model for a subagent, a workflow step or an unattended loop. |
| **[Never block on the human](skills/principle-never-block-on-the-human/SKILL.md)** | Do the reversible thing, show the result, and ask only about the irreversible. | You are about to ask “should I do X?” |
| **[Outcome oriented execution](skills/principle-outcome-oriented-execution/SKILL.md)** | Converge on the target design. No throwaway compatibility shims. | Running a planned rewrite or migration in phases. |
| **[Write it down once](skills/principle-write-it-down-once/SKILL.md)** 🆕 | A correction said twice goes in the project's standing notes, now. | The user says 'I've told you this' or repeats a fact from an earlier session. |
<!-- skills:end -->

🆕 Original to this repository. Every other skill is derived from pstack (see
[Provenance](#-provenance)).

## 🧰 lstack-skills

How a thing is written. The principles say what good looks like; these are the
day-to-day habits that get there. `no-comments` and `typescript-best-practices`
lean on principles from the other plugin, so the two work best together.

<!-- lstack-skills:begin -->
<p>
  <img alt="skills" src="https://img.shields.io/badge/skills-8-6f42c1">
  <img alt="derived from pstack" src="https://img.shields.io/badge/derived%20from-pstack%200.14%E2%80%930.15-555">
  <img alt="original" src="https://img.shields.io/badge/original-2-2ea44f">
</p>

| | Group | What it's about |
|---|---|---|
| 🛠️ | [Writing code](#%EF%B8%8F-writing-code) | Tests that can fail, types that mean something, no comments as crutches. |
| ✍️ | [Writing prose](#%EF%B8%8F-writing-prose) | Text a tired engineer reads once and understands. |

### 🛠️ Writing code

> Tests that can fail, types that mean something, no comments as crutches.

| Skill | The idea | Reach for it when… |
|---|---|---|
| **[No comments](plugins/lstack-skills/skills/no-comments/SKILL.md)** | Delete comments the code should have said itself, and fix what they hid. | A diff is ready for review and carries comments or suppressions. |
| **[Tdd](plugins/lstack-skills/skills/tdd/SKILL.md)** | Write the failing test first, then attack the assertion you just wrote. | Fixing a bug or building a unit whose check is a test. |
| **[Typescript best practices](plugins/lstack-skills/skills/typescript-best-practices/SKILL.md)** | Type-system discipline in TypeScript syntax: brands, unions, unknown over any. | Writing or reviewing any .ts or .tsx file. |

### ✍️ Writing prose

> Text a tired engineer reads once and understands.

| Skill | The idea | Reach for it when… |
|---|---|---|
| **[Bro](plugins/lstack-skills/skills/bro/SKILL.md)** | Say it again, plainly, without softening anything. | The last reply was thick with jargon. |
| **[Fit the channel](plugins/lstack-skills/skills/fit-the-channel/SKILL.md)** 🆕 | Size each message for its reader and slot, then cut it in half. | A draft is longer or more technical than its reader needs. |
| **[Prompt craft](plugins/lstack-skills/skills/prompt-craft/SKILL.md)** 🆕 | Write the prompt so the follow-up corrections never have to be sent. | You are about to hand a task to a subagent, a workflow, a routine or a fresh session. |
| **[Technical writing](plugins/lstack-skills/skills/technical-writing/SKILL.md)** | Writing a tired engineer understands on the first read. | Writing docs, records, PR descriptions, or commit messages. |
| **[Unslop](plugins/lstack-skills/skills/unslop/SKILL.md)** | Strip the AI tells out of prose and put a human voice back in. | Writing anything a person will read: PRs, commits, READMEs, replies. |
<!-- lstack-skills:end -->

## ⚙️ How it works

```mermaid
flowchart LR
    T["Task in front of the agent"] --> M{"Matches a skill's<br/>'Apply when…' trigger?"}
    M -- no --> W["Work as usual"]
    M -- yes --> L["Load that SKILL.md"]
    L --> A["Apply the principle,<br/>then run its test"]
```

Every skill uses the same small shape:

```yaml
---
name: principle-prove-it-works
description: "Apply when a task is complete and you are about to declare it done. …"
license: MIT
metadata:
  derived-from: pstack@0.14.4   # present only on derived skills
  category: verification        # the README group
  summary: "…"                  # "The idea" column above
  when: "…"                     # "Reach for it when…" column above
---
```

The `description` is what the agent reads to decide whether to load the skill.
The `metadata` lines are for people: they generate the tables above.

## 🔖 Provenance

Both plugins come from **LStack**, a private agent stack where these skills are
the principle and craft layers its roles and workflows load by name. This
repository publishes only those layers, with references to the rest of the
stack removed. In `no-comments`, the stack's named roles became a generic
reviewer and implementer.

The second round was mined from about two months of the author's own agent
sessions: the corrections given more than once, the incidents behind them, and
the decision records of the tools built along the way. Those skills are
original (🆕). Their "Where it comes from" sections describe each incident in
general terms, with no project, client or person named.

Most are derived from [pstack](https://github.com/cursor/plugins/tree/main/pstack)
v0.14.4 by Lauren Tan (MIT), with three principles ported later from v0.15.51, and several have been extended since: `tdd` gained
"Attack the assertion you just wrote", and `prove-it-works` gained the guard-test
section. Each derived
skill names its source in its own frontmatter, so the attribution travels with
the file. [NOTICE.md](NOTICE.md) has the full notice.

## 🤝 Contributing

```bash
node scripts/lint.mjs          # check every skill, and that this README is current
node scripts/lint.mjs --write  # regenerate the skill tables after a change
```

| The lint enforces | Why |
|---|---|
| Only `name`, `description`, `license`, `compatibility`, `metadata` | Hosts silently drop fields they don't know |
| `name` matches its directory | Hosts resolve skills by name |
| `description` starts "Apply when" or "Use when" | It is a trigger, not a summary |
| `metadata.category`, `summary` and `when` are set and short | They generate the tables above |
| Every relative link resolves, and stays inside its plugin | Each plugin is installed on its own |
| Every plugin in `marketplace.json` is linted | A new plugin can't skip the checks |

CI runs the same check on every push and pull request.

## 📄 Licence

[MIT](LICENSE). The derived material also carries pstack's MIT notice, in
[NOTICE.md](NOTICE.md).

---

## 🏰 The household

<sub>Every tool in the manor, and who keeps what.</sub>

| | Staff | Keeps |
|---|---|---|
| 🎩 | [alfred](https://github.com/lgarceau768/alfred) · the Butler | every AI tool pointed at the right gateway and models |
| 🤓 | [four·eyes](https://github.com/lgarceau768/four-eyes-review) · the Reader | a second pair of eyes on every pull request |
| 🔦 | [snyk-round](https://github.com/lgarceau768/snyk-round-main) · the Night Watchman | the weekly dependency-fix rounds |
| 🦇 | [sonar-round](https://github.com/lgarceau768/sonar-round) · the Bat | the SonarQube backlog, burned down by campaign |
| 🧙 | [wiz-round](https://github.com/lgarceau768/wiz-round) · the House Wizard | Wiz findings, fixed and proven |
| 🧭 | [test·scout](https://github.com/lgarceau768/test-scout) · the Scout | "how do I test this best?", answered with four eyes |
| 🧑‍🍳 | [qip-data](https://github.com/lgarceau768/qip-data) · the Cook | lower-env test data, previewed before it's served |
| 🧮 | [tool-metrics](https://github.com/lgarceau768/tool-metrics) · the Steward | the ledger of what every tool actually saved |
| 📜 | [**agent-principles**](https://github.com/lgarceau768/agent-principles) · the Governess | the house rules every agent loads |
| ☎️ | [qip-mcp-server](https://github.com/lgarceau768/qip-mcp-server) · the Operator | the switchboard between agents and the QIP workspace |
| 👔 | [qip-agentic-tools](https://github.com/lgarceau768/qip-agentic-tools) · the Valet | each agent's skills and configs |
| 🗺️ | [qip-ai](https://github.com/lgarceau768/qip-ai) · the Estate Map | how the QIP AI tooling fits together |
| 🍎 | [household-report-card](https://github.com/lgarceau768/household-report-card) · the Schoolmaster | the household's monthly grade |
| 🏹 | [mc-agents](https://github.com/lgarceau768/mc-agents) · the Gamekeeper | bug hunts on the far estate |

<div align="center"><br><sub>📜 <i>"Do mind the rules on your way out."</i> 📜</sub></div>
