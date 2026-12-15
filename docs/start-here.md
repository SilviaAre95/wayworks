# Start here: wayworks for everyone

**For people who don't code.** Most of wayworks is for building software. The `everyday` plugin is for everyone else: it researches a topic for you, and keeps each of your projects on one tidy page. You don't need code, GitHub, or any other app.

Setup takes about ten minutes, once.

## 1. Install it (once)

wayworks runs inside Claude, Anthropic's assistant, and needs a paid Claude plan.

**In the Claude desktop app (recommended):**

1. In the sidebar, open **Customize**, then **Plugins**. Some versions show **Plugins** directly.
2. Click **Add**, then **Add marketplace**, and type `SilviaAre95/wayworks`.
3. Open the wayworks marketplace, find **everyday**, and install it. Make sure it's switched on.
4. Start a new task and type `/every`: you should see **everyday:research** and **everyday:project**.

Install it from the marketplace, not by uploading a downloaded zip of this repository. The repository holds every wayworks plugin, and an upload takes exactly one.

**In Claude Code (the terminal version):** open the **Terminal** app (Mac) or **PowerShell** (Windows), paste these two lines, and press Enter after each one:

```bash
claude plugin marketplace add SilviaAre95/wayworks
claude plugin install everyday@wayworks
```

Then make a folder for your work, for example on your Desktop, and work in it: choose it for your task in the desktop app, or in the Terminal type `cd ~/Desktop/my-work` and then `claude`. Briefs and project pages are saved inside it.

## 2. Research a topic

Type `/everyday:research` and then your question in plain words:

```text
/everyday:research should my book club switch to audiobooks
```

Claude asks one thing first: are you **deciding**, **writing** or **presenting**? That decides what it looks into:

| You're... | It looks at |
|---|---|
| Deciding | The options people actually take, the strongest case against the favourite, the evidence that would settle it |
| Writing | What's already been said, the best counter-argument, the evidence a sceptic needs |
| Presenting | What your audience has already heard, and what would change what they do next |

It researches each angle, then saves a short brief in a `research` folder. **Read the last section first: "What this changes"**: 3 to 7 takeaways you can act on. Everything above it shows where each finding came from. If it couldn't search the web, it tells you.

Ask about the same topic again within 30 days and it reuses the brief, checking only for anything new.

## 3. Give a project a home

Type `/everyday:project` and a name or a one-sentence idea:

```text
/everyday:project plan the spring garden
```

It asks up to three short questions (what it's for, what done looks like, any deadline), suggests a few first to-dos, and creates the page only after you say yes. The page lives in a `projects` folder and holds the goal, the to-dos and a short log.

Then keep it current:

- `/everyday:project add order seeds by March` adds a to-do
- `/everyday:project done order seeds` ticks one off
- `/everyday:project review` shows what's open, what's overdue, and what to do next

## Tips

- **Ask a question, not a subject.** "Should my book club switch to audiobooks" gets a sharper brief than "audiobooks".
- **Keep talking afterwards.** Once a brief exists, ask follow-ups in the same chat: "Which takeaway is weakest?" or "Turn this into a one-page summary."
- **Stuck?** Ask Claude in plain words, for example "What can everyday do?"

## What you can ignore

Everything else in wayworks (`harness`, `shared`, the testing, security and design plugins) is for building software. If you see talk of repositories, tests or a "verify gate", you're on the builders' side, and you don't need any of it.
