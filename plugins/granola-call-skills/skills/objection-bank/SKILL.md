---
name: objection-bank
description: "Build and keep an objection bank from your Granola calls and webinars: every reason people hesitate or say no, their exact words, how you answered, and whether it worked. Saves it in a Notion database, a Google Sheet or a CSV file, adds new objections on a schedule, and lets your other skills look up the answer that worked before. Use for \"build my objection bank\", \"what objections do I get\", \"log the objections from my calls\", \"how did I answer [objection] before\", \"update the objection bank\", or \"save objections automatically\". Not for handling one live objection in a deal you're writing to right now (ask your follow-up or proposal skill to look it up)."
metadata:
  version: "1.0.0"
---

# Objection bank

Objections are the most useful thing in your calls and the first thing you forget. This skill pulls every objection out of your Granola transcripts, with the buyer's exact words, what you answered and whether it moved the deal. Then it saves them where your other skills can query them.

## Reference files

- `references/bank-columns.md`: the columns, the themes and what counts as an objection.
- `references/granola.md`: finding calls and reading transcripts.
- `references/settings.md`: the settings file and the first run.
- `references/scheduling.md`: rules for scheduled runs.

## Settings (saved on the first run)

`~/granola-skills/objection-bank.md` holds:

- **Where the bank lives:** a Notion database, a Google Sheet, or a CSV file, with its link or path.
- **Which calls:** sales calls only, a Granola folder, webinars too.
- **Offers:** the products or services objections can be about, when there's more than one.
- **Themes:** the defaults in `references/bank-columns.md`, or their own.

If they already keep objections somewhere (a doc, a sheet, a database), use it as the bank and write in its own columns. Don't build a second one.

## Steps

### 1. Set up the bank (first run only)

Show the columns from `references/bank-columns.md` and where the bank will live. Create it only after a yes. Save the link in the settings file.

### 2. Collect

- Window: since the newest date in the bank. If the bank is empty, the last 90 days.
- List the calls in the window that match "Which calls". Use `search_transcripts` with hesitation words to find the right passages fast ("expensive", "budget", "not sure", "later", "need to check with", "we already use", "too much", "not the right time"), then read the passages around each match.
- With more than 10 calls, split them across subagents. Each returns the table below for its calls, so your context holds rows, not transcripts.
- Webinars and live sessions: the transcript and the chat both count. Questions that hide a doubt ("does this work if I'm not technical?") are objections too.

For each objection, one row: what it's about in plain words, the exact quote, the theme, the stage, what the person answered on the call, whether the deal moved forward, the date and the Granola link. "Did it work" is `yes` only when something visible followed: a next call booked, a yes, a purchase. Otherwise `unknown`.

### 3. Dedupe

Run **one** query on the bank per batch: the themes in this batch, the last 120 days. Compare by meaning, not wording. The same person on the same call saying it twice is one row. Never run one query per objection.

### 4. Pause: show the changes

Show the new rows in a short table. Ask the person to check every answer marked `draft`: those are the lines they'll actually use. Write only after a yes.

### 5. Write

Add the rows. Tell the person how many, and the top three themes this time.

## Scheduled mode

Once the person is happy with the first run, offer a weekly schedule (see `references/scheduling.md`). The scheduled run adds new rows on its own (the person allows this once when they set it up), never edits rows they wrote or approved, and ends with a summary: rows added, top themes, any objection that came up 3 or more times this week with no answer that works.

## How other skills use the bank

When a follow-up, proposal or reply needs to handle an objection, query the bank by theme and offer, with "Did it work = yes" first. Use the answer that worked, in the person's voice. Never read the whole bank.

## Never

- Never store names, emails or phone numbers. Use the role and the kind of company ("Head of Sales, 50-person agency").
- Never invent an answer and mark it as one that worked. A new answer you suggest is `draft`.
- Never quote Granola's notes as the buyer's words. Quotes come from the transcript.
