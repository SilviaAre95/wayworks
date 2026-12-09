---
description: Bootstrap this repo as a wayworks workspace — plugin fleet, AGENTS.md header, harness handoff
allowed-tools: Read, Edit, Write, Bash(cat:*), Bash(ls:*), Bash(jq:*)
---

Turn the current repo into a wayworks-configured workspace. Make each change visible, merge with existing files, and never overwrite without asking.

1. **Detect the stack** — read `package.json`, `pyproject.toml`, `go.mod`, lockfiles, and framework configs. Summarize the detected stack in one line and confirm with the user.

2. **Plugin fleet** — merge into `.claude/settings.json` (create it if missing; preserve every existing key):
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
   Then add stack-specific plugins: `frontend-dev` + `design` for web frontends, `backend-dev` for API/DB code, `data-engineer` for pipelines, `devops` when there is CI/infra config. Ask before enabling anything you are unsure about. (For live browser verification, use Claude's built-in browser tooling or the official `chrome-devtools-mcp` plugin.)

3. **AGENTS.md header** — project instructions live in `AGENTS.md`, which Claude Code (v2.1.277+) and other agents read natively. If the repo has no `AGENTS.md`, create one from this template; if it exists, offer to prepend the missing sections:
   ```markdown
   # <repo-name>

   <one-line purpose>

   ## Wayworks config
   - **Stack**: <detected stack, one line>
   - **Vault note**: <e.g. 02-Projects/<repo>.md — relative name only>
   - **Linear project**: <project name or "none">
   - **Verify**: <the green-gate command, same as .cc-verify>
   - **MCPs used**: <e.g. Supabase (project X), Stripe test mode, or "none">

   ## Constraints
   - <hard rules: "German-first UI", "never touch prod DB", ...>
   ```
   Fill what you detected; use `<ask user>` placeholders for the rest and ask for them in one batch. NEVER put absolute personal paths (vault location, home dirs) in this file — it is committed and shared; personal paths belong in the user's global `~/.claude/CLAUDE.md`.

   **Keep AGENTS.md loading.** Claude Code skips `AGENTS.md` whenever a `CLAUDE.md`, `.claude/CLAUDE.md` or `CLAUDE.local.md` sits in the repo root (or above it). Check for all three:
   - None → write no `CLAUDE.md`. AGENTS.md alone is enough.
   - A `CLAUDE.md` or `.claude/CLAUDE.md` → add the line `@AGENTS.md` at its top unless it already imports it. Never rewrite or migrate the rest of it; the user decides what moves.
   - Only a `CLAUDE.local.md` → write a one-line `CLAUDE.md` containing `@AGENTS.md`. Do not edit `CLAUDE.local.md` — it is personal and uncommitted.

4. **Harness handoff** — if `.cc-verify` does not exist, tell the user to run `/harness-init` to set up the verify gate and loop config, or offer to run it now.

## Constraints

- Merge JSON with existing content — replacing `.claude/settings.json` wholesale is forbidden.
- Declare only stable, unguessable facts in AGENTS.md (pointers, commands, constraints). Do not inventory code structure — it rots.
- **Branch discipline**: check `git branch --show-current` before committing. If the repo has a remote, commit on a `chore/wayworks-init` branch from the default branch and open a PR; without a remote, commit to the default branch. If the repo is mid-feature or dirty, say so and let the user choose.
- Report a final summary table: file → created/updated/skipped.
