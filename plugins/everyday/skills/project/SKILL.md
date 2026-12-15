---
name: project
description: "Give a project a home — one page with its goal, what done looks like, to-dos and a log — then add, tick off and review to-dos. Works in a plain folder or a notes vault; no repo or tracker needed."
user-invocable: true
argument-hint: "<project name or idea> | add <to-do> | done <to-do> | review"
---

# Project

Keep a project on one plain page for someone who may never have used a terminal. Plain words in chat.

## Steps

1. **Pick the mode** from `$ARGUMENTS`:
   - starts with `add ` → add a to-do; starts with `done ` → tick one off; exactly `review` → review;
   - anything else → a project name or idea; empty → ask what the project is, in one line.
2. **Find where pages live.** If the user's global CLAUDE.md declares a notes vault, follow its `_agent/INSTRUCTIONS.md` and project template. Otherwise use a `projects/` folder in the current folder.
3. **Find the page.**
   - A name or idea whose page exists → show a short status (open to-dos, last log line) and stop. Never recreate it.
   - `add`, `done` or `review` → use the only page there is; with several, ask which, listing their titles.
4. **Start a new project.** Ask at most three short questions, one at a time: what it's for, how they'll know it's done, and any date it must meet (optional). Propose 3–5 starter to-dos from the answers. Show the page and create it only after they say yes.
5. **Add** the to-do as `- [ ]` under To-dos. **Done**: match the to-do loosely, confirm when more than one matches, tick it `- [x]`, and add a log line.
6. **Review.** List open to-dos, flag any past its date or untouched for 14+ days, suggest the next 1–3, and log the review.
7. **Report** in one or two lines: what changed and the page's name.

## Output Format

```
---
title: <Project name>
created: <YYYY-MM-DD>
updated: <YYYY-MM-DD>
status: active | paused | done
---

# <Project name>

## Goal
<one or two sentences>

## Done when
<what finished looks like>

## Context
<anything they told you worth keeping>

## To-dos
- [ ] <to-do> (by YYYY-MM-DD)

## Log
- YYYY-MM-DD — <what happened>
```

## Constraints

- Ask before creating a page; never overwrite or reorder an existing one. Edit only the lines a step names, and bump `updated:`.
- Dates are `YYYY-MM-DD`, today's local date.
- The file name is the project name in kebab-case (`[a-z0-9-]` only); never the raw text.
- No repo, tracker, or account is required. Never push to a connected tracker unasked.
- Never ask the user to type markdown; they read the page, not the format.
