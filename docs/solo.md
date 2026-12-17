# Free AI workflows for solopreneurs

Four workflows that take the busywork out of running a one-person business. They're free, and they work in **Claude** and in **ChatGPT**.

| Workflow | What you get |
|---|---|
| **Inbox** | Your emails sorted into "needs you today", "needs your decision", "waiting", "read later" and "can go", plus replies drafted in your voice. Nothing is ever sent for you. |
| **Onboard client** | A welcome email, intake questions, a kickoff agenda and a first-week checklist for a new client, in one go. |
| **Repurpose** | One post, talk or call turned into three LinkedIn posts, a newsletter section and two short-video scripts, using only what you said. |
| **Weekly review** | A 15-minute check-in on wins, stuck work, money, leads and energy, ending with next week's top 3. |

## Step 1: Write your "About my business" note (5 minutes, once)

Every workflow reads this so its writing sounds like you. Copy this, fill it in, and keep it handy:

```text
About my business
- What I do, in one sentence:
- Who my clients are:
- How I usually work with a client (steps, length, how we meet):
- My prices or packages (optional):
- How I write: three words (e.g. warm, brief, direct), plus one email I sent and liked:
- Channels I post on:
```

## Step 2a: Use them in Claude

**Desktop app:** in the sidebar open **Customize**, then **Plugins**. Click **Add**, then **Add marketplace**, and type `SilviaAre95/wayworks`. Open it, install **solo**, and make sure it's switched on.

**Claude Code (terminal):**

```bash
claude plugin marketplace add SilviaAre95/wayworks
claude plugin install solo@wayworks
```

Then start a chat, paste your "About my business" note once, and use a workflow by typing its name:

```text
/solo:inbox
/solo:onboard-client new client Ana, bought my 3-month coaching package, starts Monday
/solo:repurpose
/solo:weekly-review
```

Paste emails or content straight after the command, or in your next message.

Tip: in a Claude **Project**, put your note in the project's instructions or files, so every chat in it already knows your business.

## Step 2b: Use them in ChatGPT

ChatGPT doesn't install Claude plugins, but there are two ways to give it the same workflows.

**Option 1: upload a file.** Some ChatGPT plans (business and team plans, at the time of writing) let you upload a skill as a zip file. If yours shows an option to upload a skill, download the workflow you want and upload it as it is, without unzipping it:

[Inbox](https://github.com/SilviaAre95/wayworks/releases/download/solo-workflows/solo-inbox.zip) · [Onboard client](https://github.com/SilviaAre95/wayworks/releases/download/solo-workflows/solo-onboard-client.zip) · [Repurpose](https://github.com/SilviaAre95/wayworks/releases/download/solo-workflows/solo-repurpose.zip) · [Weekly review](https://github.com/SilviaAre95/wayworks/releases/download/solo-workflows/solo-weekly-review.zip)

Then paste your "About my business" note at the start of your chat.

**Option 2: copy and paste (works on every plan).** Do this once per workflow:

1. In ChatGPT, create a **Project** (or a custom GPT) and name it after the workflow, for example "Inbox".
2. Open the workflow's file: [Inbox](../plugins/solo/skills/inbox/SKILL.md) · [Onboard client](../plugins/solo/skills/onboard-client/SKILL.md) · [Repurpose](../plugins/solo/skills/repurpose/SKILL.md) · [Weekly review](../plugins/solo/skills/weekly-review/SKILL.md).
3. Copy everything **below the second `---` line** (the part starting with `#`).
4. Paste it into the project's **instructions**, and add your "About my business" note underneath.
5. Start a chat in that project and say what you need, for example "here are today's emails" and paste them.

The same files power the Claude version, so both stay in step whenever a workflow improves. The download links always serve the latest version.

## Step 2c: Other AI tools (for developers)

The workflows follow the open [Agent Skills](https://agentskills.io) format, so coding agents that read it (Codex, Cursor, GitHub Copilot and others) can install them with one command:

```bash
npx skills add SilviaAre95/wayworks --skill inbox
```

Run it once per workflow: `inbox`, `onboard-client`, `repurpose`, `weekly-review`. Leave out `--skill` to choose from every Wayworks skill instead.

## Good to know

- **Nothing is sent or deleted for you.** Inbox only drafts; you press send.
- **Guesses are marked.** Anything a workflow doesn't know (a price, a date, a link) appears in [brackets] for you to fill in.
- **Your data stays in your AI account.** These are instructions, not a service: nothing goes anywhere except the Claude or ChatGPT account you use them in.

## Want more workflows?

These four are a start. If your business has other repeat work that eats your week, such as proposals, invoicing follow-ups or bookings, that's what I help solopreneurs automate: [silviadata.dev](https://www.silviadata.dev/#contact).
