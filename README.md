# Granola + Claude skills

Your calls already hold everything: what clients keep asking, the objections you get, and how you really talk. These skills connect your [Granola](https://go.granola.ai/pietro-montaldo) notes to Claude and turn them into work you'd otherwise do by hand, at better quality.

Made by [Pietro Montaldo](https://www.linkedin.com/in/pietromontaldo/) ([NotLinear](https://www.notlinear.ai)). Free, MIT licensed.

## What's inside

| Skill | What comes out |
|---|---|
| [voice-miner](plugins/voice-miner/skills/voice-miner) | **Start here.** Your own voice skill, built from your Granola transcripts and your sent emails, with anything AI-written filtered out. Every other skill uses it to write as you. |
| [call-follow-up](plugins/granola-call-skills/skills/call-follow-up) | After a call, the follow-up email in your format, from what you actually said, left as a draft in the right thread. Runs on a schedule, so every call gets one. |
| [call-proposal](plugins/granola-call-skills/skills/call-proposal) | The follow-up with a proposal attached, built from the first call: options, prices, and the cover email. |
| [objection-bank](plugins/granola-call-skills/skills/objection-bank) | Every objection from your calls and webinars, the buyer's exact words, how you answered and whether it worked. Saved in Notion, a Google Sheet or a CSV, updated every week. |
| [call-to-tasks](plugins/granola-call-skills/skills/call-to-tasks) | One task per commitment on your board (Notion, ClickUp, Asana, Linear, Trello...), with every detail needed to do it without reopening the call. |
| [call-to-crm](plugins/granola-call-skills/skills/call-to-crm) | Deals created and updated in your CRM (HubSpot, Pipedrive, Attio, Notion...): stage, amount, next step, call note. Only what the call proves. |
| [More ideas](IDEAS.md) | 15 more things to do with your Granola notes, each with a prompt you can paste. |

## How it works

```
Granola (your calls)  ──►  Claude + these skills  ──►  drafts, docs, rows, tasks, deals
                                    ▲
                    your voice skill (from voice-miner)
```

1. **Granola** records and transcribes every call.
2. **The Granola connector** lets Claude search your calls and read the full transcripts.
3. **A skill** knows the job: what to pull from the call, the format, the checks.
4. **Your voice skill** writes every line that goes out under your name.

The skills are starting points, not finished products. Your follow-up format, your CRM stages and your task board are different from mine. So the first time each skill runs, it looks at your recent calls and what you already wrote by hand, proposes a setup, asks only what it couldn't work out, and saves your answers in `~/granola-skills/<skill>.md`. You can edit that file any time.

## Before you start

- **Granola** on your calls. [Try it free](https://go.granola.ai/pietro-montaldo) (my partner link).
- **Claude** with the Granola connector on. In the Claude app: Settings, then Connectors, then Granola.
- **The tools the skill writes to:** Gmail or Outlook for drafts, Notion or Google Sheets for the objection bank, your task board, your CRM. Each one is a connector in the same place. Without a connector, the skill shows the result in chat for you to copy.

## Install

**Claude app:** add `pietro-montaldo/granola-claude-skills` as a plugin marketplace in the app's plugin settings, then install **Voice Miner** and **Granola Call Skills** from it.

Prefer single skills? Download this repo, zip one skill folder (for example `plugins/granola-call-skills/skills/call-follow-up`), and upload it under Settings, then Capabilities, then Skills.

**Claude Code:**

```
/plugin marketplace add pietro-montaldo/granola-claude-skills
```

```
/plugin install voice-miner@granola-claude-skills
```

```
/plugin install granola-call-skills@granola-claude-skills
```

## Start with your voice

Everything else sounds like AI until Claude knows how you talk. Ask:

> Learn my voice from my sent emails and my Granola calls.

voice-miner pulls 150 to 300 of your sent emails and 5 to 10 calls, removes anything that looks AI-written (you confirm), measures how you write in numbers (length, greetings, sign-offs, phrases), reads how you sell out loud, and builds `<yourname>-voice`. It ends with a blind test: a few drafts plus one real email of yours. If you can't spot the real one, it's ready. Details in [its folder](plugins/voice-miner/skills/voice-miner/SKILL.md).

## Then put it on autopilot

Scheduled tasks run a prompt on a timer. In the Claude desktop app, create a scheduled task with one of these prompts. Run each skill once by hand first, so its setup is saved.

**A follow-up after every call** (weekdays, 6pm):

> Run call-follow-up in scheduled mode for today's calls with external attendees. Draft each follow-up in its email thread, never send, skip calls that already have a follow-up, and give me a summary with anything I need to fill in.

**Objection bank** (Mondays, 8am):

> Run objection-bank in scheduled mode on last week's sales calls and webinars. Add new objections to the bank, don't edit existing rows, and tell me the top themes and any objection that came up 3 or more times without an answer that works.

**Fresh voice** (1st of the month):

> Run voice-miner in refresh mode using only my Granola calls from the last month. Prepare the changes to my voice skill and list them for me to approve. Don't change any rule I already approved.

**Tasks from every call** (weekdays, 7pm):

> Run call-to-tasks in scheduled mode on today's calls. Create one task per commitment with all the details, skip duplicates, and give me a summary.

Scheduled runs never send anything and never contact anyone. Emails stay drafts.

## Make a skill fully yours

The settings file covers most differences. When your process is really different, ask Claude:

> Copy the call-follow-up skill into my own skills and rewrite it for how I work. Look at my last 5 follow-up emails first.

## Privacy

- Transcripts are read, not stored. The skills save only what you approve: drafts, rows, tasks, CRM fields.
- The objection bank keeps role and kind of company, never names or emails.
- voice-miner keeps raw emails and transcripts in a local `voice-mining/` folder and deletes it at the end. Your voice skill holds only short excerpts with names, companies and amounts replaced, and you approve each one.
- Nothing is ever sent from your inbox. You press send.

## License

MIT. Use it, change it, share it.
