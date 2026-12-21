<div align="center">

# 🛤️ wayworks

**An open-source way of work for AI-assisted building.**

Claude Code plugins with second-brain (Obsidian) support and tracker (Linear) integration —
your agent plans, builds, reviews, tests, ships, and documents. You review and merge.

[![marketplace](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2FSilviaAre95%2Fwayworks%2Fmain%2F.claude-plugin%2Fmarketplace.json&query=%24.metadata.version&label=marketplace&color=6d28d9)](CHANGELOG.md)
[![plugins](https://img.shields.io/badge/plugins-16-2563eb)](#-plugin-catalog)
[![skills](https://img.shields.io/badge/skills-59-0891b2)](#-plugin-catalog)
[![license](https://img.shields.io/github/license/SilviaAre95/wayworks?color=16a34a)](LICENSE)
[![PRs welcome](https://img.shields.io/badge/PRs-welcome-f59e0b)](CONTRIBUTING.md)

[Install](#-install) · [Not a developer? Start here](docs/start-here.md) · [The pipeline](#-the-pipeline) · [Daily loops](#-daily-loops) · [Plugin catalog](#-plugin-catalog) · [Setup](#-per-project-setup) · [Author](#-author)

</div>

---

**Two ways in.**

- **For builders** — everything below: a gated pipeline that plans, builds, reviews, tests and ships code.
- **For everyone** — the `everyday` plugin: research a topic and keep projects on one page, with no code, repo or tracker. [Start here](docs/start-here.md).
- **For solopreneurs** — the free `solo` plugin: inbox, client onboarding, content repurposing, a weekly review and a workflow builder, in Claude or ChatGPT. [Set it up](docs/solo.md).

Every project lives in a linked triangle — **repo ↔ second brain ↔ tracker** — and every feature travels a gated pipeline where the agent cannot declare "done" until something measurable agrees. 16 plugins, 59 skills (5 of them stack profiles), 7 commands, and 2 sub-agents.

- `/shared:wayworks-init` — bootstrap a repo: plugin fleet, AGENTS.md header, verify gate
- `/shared:wayworks-onboard` — link a project's triangle: repo ↔ second brain ↔ tracker

**Core** (enable everywhere): `shared`, `harness`, `security`, `qa`, `test-builder`, `feature-bank`. **Extended** (enable per stack): everything else except `everyday` and `solo` — `/shared:wayworks-init` picks the right set for a repo. **For everyone**: `everyday` and `solo`, each installed on its own.

> `security` and `qa` are core because `/harness:loop-dev`'s default graders need them: `security` → `security:code-audit`, `bugs` → `qa:bug-review`. Omit either and `/harness:loop-dev` stops before it builds, naming the grader that did not resolve and the plugin to install — it never runs a short panel.
>
> Graders are not limited to wayworks skills. Any name in `.cc-dev.yaml` `graders` resolves to the skill of that name, including Claude Code's **bundled** ones — `code-review` is already bundled, and `security-review` can be added the same way. This repo runs `[code-review, security, security-review, bugs]`, keeping `security:code-audit` (which falsifies its own findings) *beside* Anthropic's pass rather than instead of it. **A grader must be read-only**: never configure one that applies its own fixes, such as `/simplify`, because the panel runs concurrently and its edits would land inside the reviews marker with no grader having read them.
>
> **Second-model review (opt-in).** `codex-adversarial` and `codex-security` run OpenAI Codex as a grader: it challenges the approach, and the change's security, beside the Claude panel rather than instead of it. Each sends the diff to OpenAI, so it runs only when listed in `graders` **and** in `external_graders` in your untracked `.cc-dev.local.yaml`: a committed config is the repo's choice, not yours, so a cloned repo cannot turn it on. Codex's sandbox stops writes, not reads, so like the Claude graders it can read other local files if a repo's content steers it there; the difference is that what it reads goes to a second provider. They need the `codex@openai-codex` plugin (`/plugin marketplace add openai/codex-plugin-cc`) and the logged-in `codex` CLI; the preflight blocks if either is missing, logged out, or older than 1.0.6.

## 🔁 The pipeline

```mermaid
flowchart LR
    subgraph front["🧠 Think first"]
        A[/harness:shape<br/>discover → attack → triage<br/>→ plan → lock] --> B{{Design gate +<br/>feature bank preflight}}
    end
    subgraph loop["⚙️ /harness:loop-dev — Stop-hook enforced"]
        B --> C[Build] --> D[Parallel review graders<br/>code · security · bugs · design]
        D -->|findings| C
        D --> E[Dev test<br/>the way the product is used] -->|fails| C
        E --> F[Docs postflight] --> G[PR + CI<br/>watched to green]
    end
    G --> H([👤 Human reviews<br/>and merges])
    subgraph ship["🚀 /harness:loop-deploy"]
        H --> I[Deploy → watch<br/>→ verify prod] -->|unhealthy| J[Fix / redeploy<br/>or roll back] --> I
        I --> K[Knowledge sync<br/>repo docs · vault · tracker]
    end
```

The `Stop` hooks are the point: a loop cannot end while the verify gate is red, reviews are unstamped, or prod is unhealthy — and circuit breakers stop it from looping forever.

## ⚡ Install

```bash
claude plugin marketplace add SilviaAre95/wayworks
```

Then either bootstrap a repo with the whole fleet in one step — install `shared`, run `/shared:wayworks-init` inside the repo — or install plugins individually:

<details>
<summary><b>Install plugins one by one</b></summary>

```bash
claude plugin install shared@wayworks
claude plugin install architect@wayworks
claude plugin install backend-dev@wayworks
claude plugin install frontend-dev@wayworks
claude plugin install test-builder@wayworks
claude plugin install qa@wayworks
claude plugin install data-engineer@wayworks
claude plugin install devops@wayworks
claude plugin install security@wayworks
claude plugin install design@wayworks
claude plugin install tech-writer@wayworks
claude plugin install pm@wayworks
claude plugin install harness@wayworks
claude plugin install feature-bank@wayworks
claude plugin install everyday@wayworks
claude plugin install solo@wayworks
```

</details>

<details>
<summary><b>Local development (from a clone)</b></summary>

```bash
git clone https://github.com/SilviaAre95/wayworks.git
cd wayworks

# Load a single plugin
claude --plugin-dir ./plugins/architect

# Load multiple plugins
claude --plugin-dir ./plugins/shared --plugin-dir ./plugins/architect --plugin-dir ./plugins/backend-dev
```

</details>

## 🗺️ How it's used

**One-time setup**
1. Install the marketplace and the core plugins (above), or let `/shared:wayworks-init` do it per repo.
2. *Recommended*: point your global `~/.claude/CLAUDE.md` at your Obsidian vault (one line: where it lives and that repo CLAUDE.md files reference notes inside it). The vault is the knowledge layer — project notes, PRDs, decisions — and what `/shared:wayworks-onboard` links against.
3. *Optional*: connect a tracker. Linear (via the claude.ai connector) gets the deepest integration; GitHub Issues or a backlog inside your vault work too — the commands adapt to what you have.

**Per project**
- `/shared:wayworks-onboard <name-or-idea>` — takes inventory (repo? vault note? tracker project?), creates only what's missing, and wires the links between all three. Works from a bare idea (vault note + tracker only) up to a fully existing project (links only).
- `/shared:wayworks-init` — inside a repo: detects the stack, enables the right plugin fleet in committed `.claude/settings.json` (so your whole team gets it on clone), scaffolds the AGENTS.md config header, and hands off to `/harness:harness-init` for the verify gate.

> **Adapts to your setup**: no vault → knowledge lives in `docs/`; no Linear → pick Obsidian checkboxes, GitHub Issues, or `docs/BACKLOG.md`. Obsidian + Linear is the recommended pairing, not a requirement.

## 🔄 Daily loops

| Loop | What it does |
|------|--------------|
| Front half | `/harness:shape <topic>` → locked `docs/designs/<slug>/`, then hand the plan to the loop: `/harness:loop-dev --plan docs/designs/<slug>/plan.md` |
| `/harness:loop-build` | Build-test-fix until the verify gate is green |
| `/harness:loop-dev` | Full feature loop: spec preflight → plan → build → parallel review/security/bug (+ optional design) subagents → dev test → docs postflight → PR + CI watch |
| `/harness:loop-deploy` | Deploy → watch → verify prod → fix/redeploy or roll back → sync repo docs, vault log, and Linear |

Between loops: `feature-bank` guards scope on every code edit; review/test/security skills run on demand; browser verification via Claude's built-in browser tooling or `chrome-devtools-mcp`.

## 🧩 Plugin catalog

### For everyone — no code needed

<details>
<summary><b>everyday</b> — plain-language research and project pages</summary>

Self-contained: it needs no other wayworks plugin, repo or tracker, and works in the Claude desktop app as well as Claude Code.

| Skill | Description |
|-------|-------------|
| `/everyday:research` | Research a topic for deciding, writing or presenting; parallel angles, every finding sourced; brief ends with "What this changes" |
| `/everyday:project` | One page per project (goal, done when, to-dos, log) in a plain folder or your vault; `add`, `done` and `review` keep it current |

</details>

<details>
<summary><b>solo</b> — free workflows for solopreneurs, in Claude or ChatGPT</summary>

Self-contained, and written so each skill's instructions also work pasted into a ChatGPT Project or custom GPT. Setup for both: [docs/solo.md](docs/solo.md).

| Skill | Description |
|-------|-------------|
| `/solo:inbox` | Sort emails into today / decide / waiting / later / can go and draft replies in your voice; never sends anything |
| `/solo:onboard-client` | Welcome email, intake questions, kickoff agenda and first-week checklist for a new client |
| `/solo:repurpose` | One post, talk or transcript into LinkedIn posts, a newsletter section and short-video scripts, nothing invented |
| `/solo:weekly-review` | Five questions, one at a time, then a one-page review with next week's top 3 |
| `/solo:build-workflow` | Turn a repeat task into a reusable workflow, test it once, and show how to save it in Claude or ChatGPT |

</details>

### Core tier — enable everywhere

<details>
<summary><b>shared</b> — coding conventions, meta-skills, and stack profiles</summary>

| Skill | Description |
|-------|-------------|
| `/shared:commit-message` | Write a commit message in the house format — one logical change per commit, conventional subject under 60 chars, body says why |
| `/shared:conventions` | Apply wayworks working conventions — simplicity-first, explicit errors, root-cause fixes (language-agnostic) |
| `/shared:create-skill` | Generate a new SKILL.md with proper frontmatter and structure |
| `/shared:linear-issue` | Write a Linear issue that fits on one screen — `type - App: sentence` title; problem, evidence, refs, risk, open questions, fix, acceptance; priority and dependencies in fields; one ticket by default; specs keep their decisions |
| `/shared:linear-project` | Scaffold a Linear project — pointer-style description, one milestone, 3–5 starter issues via `linear-issue` |
| `/shared:linear-update` | Post one comment per event to a Linear issue (started, PR opened, merged, stood down, blocked, deployed, corrected) under 80 words, attach the PR, and set the state the event implies |
| `/shared:pr-description` | Write a PR body — one-liner, what changed, why, type, files, tests; under 250 words, no review chronology |
| `/shared:wayworks-init` | Bootstrap a repo as a wayworks workspace — plugin fleet in `.claude/settings.json`, AGENTS.md header, harness handoff |
| `/shared:wayworks-onboard` | Onboard a project from any starting point — create + link Linear project ↔ vault note ↔ repo, adapting to what exists |
| `/shared:discover` | Research a topic through parallel lenses (code/article/talk presets); brief ends with "What this changes", saved to the vault or docs/discovery/ |

**Stack profiles** (auto-loaded based on project files — this is where language/stack opinions live):
- `nextjs-vercel` — Next.js App Router + TypeScript style + Tailwind/Prisma + Vercel conventions
- `expo-mobile` — Expo Router, secure storage, permissions, EAS build/release
- `python-gcp` — FastAPI/Flask + GCP (Cloud Run, BigQuery, Pub/Sub)
- `terraform` — IaC module structure, state management, provider conventions
- `generic` — Language-agnostic fallback conventions

</details>

<details>
<summary><b>harness</b> — tiered autonomy + Stop-gated verification loops</summary>

Ships hooks (auto-approve reads, `Stop`-gate loop enforcement, write-time quality checks — stray-doc gate, TS type-check on edit, console.log sweep), templates, and its own test suite. See [plugins/harness/README.md](plugins/harness/README.md).

| Command / skill | Description |
|---------|-------------|
| `/harness:harness-init` | Set up the harness in a project — verify gate (`.cc-verify`), loop configs, gitignore |
| `/harness:shape` | Gated design pipeline: discover → scope → attack → questions → plan → what-ifs → byproducts → map → lock, writing `docs/designs/<slug>/design.md` + `plan.md` |
| `harness:attack` | Adversarial review of a design's scope or plan — scaled panel, top 15 findings handed to `triage` |
| `harness:triage` | Batch-decide review items with the user, written to `design.md` as gate-parseable checklist lines |
| `/harness:loop-build` | Build-test-fix loop that runs until the verify gate is green |
| `/harness:loop-dev` | Staged dev loop: spec preflight → plan (`--plan <path>`) → build → review subagents → dev test → docs postflight → PR + CI watch |
| `/harness:loop-deploy` | Prod deploy loop: deploy → watch → verify → fix/redeploy until healthy, rollback on exhaustion; knowledge sync on success |

</details>

<details>
<summary><b>feature-bank</b> — source-of-truth feature specs that stop agent drift</summary>

| Skill | Description |
|-------|-------------|
| `/feature-bank:feature-bank` | Enforce `/docs/features/` specs before any code change; interactive backfill for existing codebases |

</details>

<details>
<summary><b>security</b> — code and infrastructure security</summary>

Includes the `finding-verifier` sub-agent.

| Skill | Description |
|-------|-------------|
| `/security:code-audit` | OWASP Top 10 code audit — injection, auth, data exposure |
| `/security:dependency-check` | Audit dependencies for CVEs, outdated packages, bloat |
| `/security:iam-review` | Review auth flows, RBAC, sessions, API key management |
| `/security:security-scan` | Supply-chain scan of agent configs (requires external `ecc-agentshield` via npx) |

</details>

<details>
<summary><b>test-builder</b> — test generation across all layers</summary>

| Skill | Description |
|-------|-------------|
| `/test-builder:unit-tests` | Generate isolated unit tests with edge cases and mocks |
| `/test-builder:integration-tests` | Generate integration tests with real database |
| `/test-builder:e2e-tests` | Generate Playwright/Cypress end-to-end tests |

</details>

### Extended tier — enable per stack

<details>
<summary><b>architect</b> — system design and architecture decisions</summary>

Includes the `design-reviewer` sub-agent.

| Skill | Description |
|-------|-------------|
| `/architect:system-design` | Design system architecture — components, data flow, infra |
| `/architect:tradeoff-analysis` | Compare options with structured pros/cons/recommendation |
| `/architect:adr-writer` | Write + manage ADRs — generates records, scaffolds docs/adr/, list/status modes |

</details>

<details>
<summary><b>backend-dev</b> — API and database development patterns</summary>

| Skill | Description |
|-------|-------------|
| `/backend-dev:api-design` | Design REST/GraphQL endpoints with schemas and validation |
| `/backend-dev:db-schema` | Design or review Prisma database schemas |
| `/backend-dev:error-handling` | Implement structured error handling patterns |

</details>

<details>
<summary><b>frontend-dev</b> — React/Next.js component development and review</summary>

| Skill | Description |
|-------|-------------|
| `/frontend-dev:component-builder` | Scaffold React components with types, a11y, and Tailwind |
| `/frontend-dev:styling-review` | Review Tailwind usage, design consistency, and patterns |
| `/frontend-dev:accessibility-check` | WCAG 2.1 AA code audit + UX experience mode (screen reader, keyboard, low vision, motor, cognitive) |

</details>

<details>
<summary><b>design</b> — layout, design systems, usability, and user flows</summary>

| Skill | Description |
|-------|-------------|
| `/design:layout-review` | Visual hierarchy, spacing, alignment + responsive breakpoints and touch targets |
| `/design:design-system` | Audit, scaffold, or extend a Tailwind design system |
| `/design:heuristic-eval` | Nielsen's 10 heuristics evaluation with severity ratings |
| `/design:user-flow-analysis` | Map user flows, identify friction and drop-off risks |

</details>

<details>
<summary><b>qa</b> — quality assurance and regression analysis</summary>

| Skill | Description |
|-------|-------------|
| `/qa:edge-case-finder` | Identify edge cases, boundary conditions, and failure modes |
| `/qa:bug-review` | Analyze bug reports, find root causes, verify fixes |
| `/qa:regression-check` | Trace code changes for potential regressions |

</details>

<details>
<summary><b>data-engineer</b> — data pipeline and SQL workflows</summary>

| Skill | Description |
|-------|-------------|
| `/data-engineer:pipeline-design` | Design ETL/ELT pipelines with monitoring and error handling |
| `/data-engineer:schema-review` | Review schemas for normalization, indexes, naming |
| `/data-engineer:sql-optimizer` | Analyze and optimize SQL queries |
| `/data-engineer:pipeline-verify` | Run a pipeline against a bounded sample in dev; assert schema, row accounting, idempotency, clean logs |

</details>

<details>
<summary><b>devops</b> — infrastructure, containers, and CI/CD</summary>

| Skill | Description |
|-------|-------------|
| `/devops:dockerfile` | Generate or review multi-stage Dockerfiles |
| `/devops:ci-pipeline` | Generate CI/CD configs (GitHub Actions, Railway, Vercel) |
| `/devops:infra-review` | Review Docker, CI, deploy, env vars, production readiness |
| `/devops:repo-protection` | Branch rulesets, secret scanning, Dependabot, Actions hardening — OSS and private presets |

</details>

<details>
<summary><b>tech-writer</b> — documentation generation</summary>

| Skill | Description |
|-------|-------------|
| `/tech-writer:readme-gen` | Generate README by analyzing project code and config |
| `/tech-writer:api-docs` | Generate API docs from route handlers (markdown or OpenAPI) |

</details>

<details>
<summary><b>pm</b> — product management and planning</summary>

| Skill | Description |
|-------|-------------|
| `/pm:user-stories` | Generate user stories with acceptance criteria |
| `/pm:task-breakdown` | Break features into tasks with estimates and dependencies |
| `/pm:prd-writer` | Generate PRDs with problem, solution, scope, metrics |

</details>

### Sub-agents

| Plugin | Agent | Purpose |
|--------|-------|---------|
| architect | `design-reviewer` | Attacks a design `architect:system-design` just produced — dispatched by that skill |
| security | `finding-verifier` | Tries to disprove a Critical/High finding before it reaches a report — dispatched by `security:code-audit` |

Both are **dispatched by the skill that owns them**, not invoked directly. That is the bar an agent has to clear here: it must attack the output of a skill, not restate the skill's own checklist. Four agents that failed it were removed in marketplace 5.0.0.

## 🧰 Per-project setup

The easiest path is `/shared:wayworks-init`, which writes this for you. Manually, drop into your project's `.claude/settings.json` (committed, so the whole team gets the same fleet on clone):

```json
{
  "extraKnownMarketplaces": {
    "wayworks": { "source": { "source": "github", "repo": "SilviaAre95/wayworks" } }
  },
  "enabledPlugins": {
    "shared@wayworks": true,
    "harness@wayworks": true,
    "security@wayworks": true,
    "qa@wayworks": true,
    "test-builder@wayworks": true,
    "feature-bank@wayworks": true,
    "superpowers@claude-plugins-official": true
  }
}
```

Then add the stack-specific set:

- **Full-stack web app**: + `architect`, `backend-dev`, `frontend-dev`, `design`
- **Backend API service**: + `architect`, `backend-dev`, `data-engineer`, `devops`
- **Data platform**: + `data-engineer`, `devops`
- **Infrastructure / Terraform**: + `devops`
- **Planning & design** (no code): `architect`, `pm`, `tech-writer` only

<details>
<summary><b>Install with scope</b></summary>

```bash
# Project scope (committed, shared with team)
claude plugin install architect@wayworks --scope project

# Local scope (gitignored, personal)
claude plugin install architect@wayworks --scope local
```

</details>

## ✍️ Adding new skills

Use the `create-skill` meta-skill:

```
/create-skill my-new-skill architect "Design microservice boundaries"
```

Or see [plugins/shared/skills/create-skill/SKILL.md](plugins/shared/skills/create-skill/SKILL.md) for the full template reference. Contributions follow the release rule in [CLAUDE.md](CLAUDE.md) — see [CONTRIBUTING.md](CONTRIBUTING.md).

<details>
<summary><b>Repo structure</b></summary>

```
wayworks/
├── .claude-plugin/
│   └── marketplace.json
├── plugins/
│   ├── shared/           # Conventions, meta-skills, stack profiles
│   ├── architect/        # System design, tradeoffs, ADRs
│   ├── backend-dev/      # API, database, error handling
│   ├── frontend-dev/     # Components, styling, a11y
│   ├── test-builder/     # Unit, integration, e2e tests
│   ├── qa/               # Edge cases, bugs, regressions
│   ├── data-engineer/    # Pipelines, schemas, SQL, pipeline-verify
│   ├── design/           # Layout+responsive, design system, heuristics, user flows
│   ├── devops/           # Docker, CI/CD, infra
│   ├── security/         # Code audit, deps, IAM
│   ├── tech-writer/      # README, API docs, ADR templates
│   ├── pm/               # User stories, tasks, PRDs
│   ├── harness/          # Autonomy tiers, verify loops, hooks, templates, tests
│   └── feature-bank/     # Feature-spec governance + check-bank.sh validator
│       ├── .claude-plugin/
│       │   └── plugin.json
│       ├── skills/         # (or commands/ for harness + shared)
│       │   └── <skill-name>/
│       │       └── SKILL.md
│       └── agents/         # (plugins with sub-agents)
│           └── <agent-name>.md
├── CHANGELOG.md
├── CLAUDE.md             # Release rule: version bump + CHANGELOG on any plugins/ change
└── README.md
```

</details>

## 🐞 Something broken?

[Open an issue](https://github.com/SilviaAre95/wayworks/issues/new/choose). Include your plugin version and `claude --version` — most breakage here comes from a Claude Code release shifting behaviour underneath a plugin, and the versions are what make that diagnosable. Questions and skill requests are welcome too; the bug form is optional.

## 👋 Author

**Silvia Arellano** — data platform architect. Consults through **OBEXDATA**, builds in public at [silviadata.dev](https://www.silviadata.dev).

wayworks grew out of real production incidents — the stories behind these gates (including the app that failed to deploy for 34 days without anyone noticing) are on Medium.

[![Website](https://img.shields.io/badge/silviadata.dev-website-0ea5e9)](https://www.silviadata.dev)
[![Medium](https://img.shields.io/badge/Medium-@silvia.datadev-12100E?logo=medium)](https://medium.com/@silvia.datadev)
[![GitHub](https://img.shields.io/badge/GitHub-SilviaAre95-181717?logo=github)](https://github.com/SilviaAre95)

## 📄 License

[MIT](LICENSE) — use it, fork it, make it your own way of working.
