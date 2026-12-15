---
name: research
description: "Research a topic for someone deciding, writing, or presenting — parallel angles, every finding sourced, a plain-language brief ending in 'What this changes'. No code, repo, or tracker needed."
user-invocable: true
argument-hint: "<topic or question>"
---

# Research

Research **$ARGUMENTS** for a reader who may never have used a terminal: plain words, no jargon, no commands for them to type.

## Steps

1. **Get the topic.** If empty, ask for it in one line. Given only a subject, suggest one sharper question and go with their choice.
2. **Ask what it's for**, one question, unless the wording already says: *deciding*, *writing*, or *presenting*. That picks the angles:
   - **Deciding** — the options people actually take; the strongest case against the leading option; the evidence that would settle it.
   - **Writing** — what's already been said; the strongest counter-argument; the evidence a sceptical reader needs.
   - **Presenting** — what the audience has already heard; who is in the room and what would change what they do next.
3. **Find where briefs live.** If the user's global CLAUDE.md declares a notes vault, follow its `_agent/INSTRUCTIONS.md`. Otherwise use a `research/` folder in the current folder.
4. **Reuse a recent brief.** If one on this topic is under 30 days old, reuse it and research only what changed.
5. **Research each angle.** One subagent per angle in parallel where available, each returning sources and findings for its angle only; otherwise one angle at a time. Use web search when available.
6. **Merge.** An angle that fails or finds nothing is named, never dropped, and marks the brief `partial`.
7. **Write the brief** to `<folder>/<slug>.md`, the slug being the topic in kebab-case (`[a-z0-9-]` only).
8. **Report** the "What this changes" lines, where the brief is saved, and one next step to offer (an outline, talking points).

## Output Format

```
---
topic: <topic>
for: deciding | writing | presenting
date: <today>
research: complete | partial
---

# <Topic as a question>

## <Angle name>
Sources: <title — link or publication, date>
Findings: <plain sentences>

## What this changes
- <a claim the reader can act on>
```

"What this changes" holds 3–7 standalone claims a reader can act on without reading the rest.

## Constraints

- Never invent a source, quote, statistic, or link. A finding without a source is labelled as general knowledge.
- Without web search, say so at the top of the brief and in chat, and date the knowledge it relies on.
- Only the slug reaches a file path; never the raw topic.
- A new brief is `<slug>.md`. Only when a brief over 30 days old already has that name, keep it and name the new one `<slug>-<today>.md`.
