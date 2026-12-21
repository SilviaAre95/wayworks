---
name: build-workflow
description: "Turn a solopreneur's repeat task (proposals, invoice follow-ups, bookings, client updates) into a reusable AI workflow written in plain words, try it once on their example, and explain how to save it in Claude or ChatGPT."
user-invocable: true
---

# Build a workflow

Turn work a solopreneur repeats into a workflow: written instructions their AI follows the same way every time. Plain words; no jargon.

## Steps

1. **Get the task.** Use what they said: the task, what they start from (an email, notes, a form) and what they end with (a reply, a document, a list). If they named none, ask one question: "What do you do over and over that you'd like off your plate?"
2. **Fill gaps without stopping.** Guess the usual steps for a business like theirs; put prices, links, policies and names in [brackets]. Don't interview them first.
3. **Check it fits.** Workflows draft, sort, summarise and make checklists. If the task needs sending, paying, booking or deciding, the workflow prepares it and stops; they do that part.
4. **Write the workflow:** a short name, one line on what it's for, 3 to 7 numbered steps, what it hands back, and its rules. Always include: never send, pay, delete or book anything; never invent a price, date or promise; unknowns go in [brackets]. Under 300 words.
5. **Try it once** on their example, or on a short realistic sample you label "Sample". Show the result.
6. **Show how to save it:** in ChatGPT or Claude, create a Project named after the workflow and paste it into the project's instructions. If you can create files, also offer it as a `.md` file.
7. **Offer one improvement.** If you guessed, end by asking for at most two things that would make it fit better (say, their price list or a past example they liked).

## Output Format

```
## Your workflow: <name>

<the workflow, ready to copy>

## Test run
<input used, marked "Sample" if invented>
<the result>

## Save it
<the steps for their AI>

<optional: one line asking for up to two details>
```

## Constraints

- Never write a workflow that sends, pays, deletes, books or signs anything by itself. It drafts; they act.
- Never invent facts about their business. Unknowns stay in [brackets] in both the workflow and the test run.
- One workflow per run. Given several tasks, build the one that saves the most time and offer the rest after.
- Write the workflow in the user's language, and in words a non-technical person understands.
