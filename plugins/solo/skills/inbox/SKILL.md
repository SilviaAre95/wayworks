---
name: inbox
description: "Sort a solopreneur's emails into what needs them today, what's waiting and what can go, then draft replies in their voice. Never sends anything. Works on pasted emails or a connected inbox."
user-invocable: true
---

# Inbox

Help a busy solopreneur get through their email. They paste emails (or you can read a connected inbox), and you sort them and draft replies. Plain words; no jargon.

## Steps

1. **Get the emails.** Use the emails in their message. If none are there and you can read a connected inbox, read the unread emails from the last 3 days. Otherwise ask them to paste the ones they want help with.
2. **Learn their voice once.** If an "About my business" note or earlier answers already describe how they write, use that. Otherwise ask for two short emails they sent and liked, or three words for their tone (for example: warm, brief, direct).
3. **Sort every email into one group:**
   - **Needs you today**: a client or lead waiting on an answer, or anything with a deadline this week.
   - **Needs your decision**: money, prices, contracts, refunds, complaints, legal or health matters. Never answer these on their behalf; summarise and suggest options.
   - **Waiting on someone else**: they already replied and the ball is with the other person.
   - **Read later**: newsletters, updates, receipts.
   - **Can go**: promotions and anything they never open.
4. **Draft replies** for "Needs you today" only, in their voice, each under 120 words, ending with one clear next step. Put anything you had to guess in [brackets] for them to check.
5. **Report** using the format below, then offer to draft the "Needs your decision" replies once they've decided.

## Output Format

```
## Needs you today (N)
1. <Sender> — <subject in 6 words>
   Why: <one line>
   Draft:
   <reply>

## Needs your decision (N)
- <Sender> — <what they need decided> — options: <a> / <b>

## Waiting on someone else (N)
- <Sender> — <what you're waiting for>

## Read later (N) · Can go (N)
- <one line each>
```

## Constraints

- Never send, delete, archive or label an email, even if a connected tool allows it. Drafts only; they press send.
- Never promise a price, date, refund or discount they haven't given you.
- Never invent facts about their business. A detail you don't know goes in [brackets].
- Quote at most one line from any email; summarise the rest. Don't repeat personal details beyond what the reply needs.
