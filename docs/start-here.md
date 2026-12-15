# Start here: research any topic with wayworks

**For people who don't code.** Most of wayworks is for building software, but one piece is useful to anyone: **discover**. You give it a topic. It researches the topic from several angles at once and hands you a short brief that ends with the takeaways you can act on.

Three steps, about fifteen minutes. No coding required.

## 0. Have Claude Code ready

wayworks runs inside [Claude Code](https://claude.com/claude-code), Anthropic's assistant that works with files on your computer. You need a paid Claude plan to use it. Install it and sign in once.

You'll type a few commands into the **Terminal** app (Mac) or **PowerShell** (Windows). Copy them exactly as written here.

## 1. Add wayworks (once)

Paste these two lines into the Terminal, pressing Enter after each one. The first tells Claude Code where wayworks lives. The second installs the one plugin you need.

```bash
claude plugin marketplace add SilviaAre95/wayworks
claude plugin install shared@wayworks
```

## 2. Ask it to research your topic

Make a new folder for this topic, for example on your Desktop. In the Terminal, go into that folder and start Claude Code:

```bash
cd ~/Desktop/my-topic
claude
```

Claude Code opens. Type `/shared:discover`, then your topic in plain words, then a preset. For example (the topic is just an example, so use your own):

```text
/shared:discover "a four-day week for small bakeries" --preset article
```

The preset tells it which angles to research:

| Preset | Use it for | It looks at |
|---|---|---|
| `article` | Writing or deciding something | What's already been said, the strongest case against, the evidence that would convince a sceptic |
| `talk` | A presentation or a meeting | What's already been said, who's in the room and what would change their mind |
| `code` | Building software | Skip this one |

It sends a few helpers to research in parallel, then writes up what they found. It may ask you to allow things as it goes, such as searching the web or saving a file. Say yes to those.

## 3. Read your brief

When it finishes, a new file named after your topic appears in your folder, for example `a-four-day-week-for-small-bakeries.md`. It opens in any text editor.

**Read the last section first: "What this changes".** It holds 3 to 7 takeaways, each one you can act on. The sections above it show the sources and findings behind them.

If a research angle came up empty, the brief says so instead of hiding it. If you run the same topic again within 30 days, it reuses the brief and only checks for anything new.

## Optional: give a bigger project a home

For a project that will run for weeks, type `/shared:wayworks-onboard` followed by a name or a one-sentence idea. It sets up a place to keep notes and a to-do list. It's built for tools like Obsidian and Linear, but it works without them: when it asks, choose the simplest option, a plain checklist file. It asks before it creates anything.

## What to skip

- The rest of wayworks is for building software: `/harness:shape`, the build and deploy loops, and the testing, security and design plugins. You don't need any of it to research and think.
- You don't need Obsidian, Linear or GitHub accounts. The discover step works in a plain folder.
- If you see a message about missing plugins or a "verify gate", you've wandered into the coding side. Type `/exit` and start again from step 2.

## Tips for good results

- **Name the question, not just the subject.** "Should my book club switch to audiobooks" gets a sharper brief than "audiobooks".
- **Keep talking afterwards.** Once the brief exists, ask Claude follow-up questions in the same session: "Which of these takeaways is weakest?" or "Draft an outline from this."
- **One folder per topic** keeps briefs from mixing.
- **Stuck?** Ask Claude directly, in plain words: "What can the discover command do?"
