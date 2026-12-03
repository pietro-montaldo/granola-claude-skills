---
name: call-follow-up
description: "Write the follow-up email after a call from your Granola notes, in your own format and your own voice, and leave it as a draft in the right email thread. It lists what you shared, what you promised to send and the next step with a date, never what the other person told you or anything that wasn't said. Can run on a schedule so every call gets a follow-up. Use for \"follow up on my call with [name]\", \"draft the follow-up for the [company] call\", \"post-call email\", \"recap email\", \"send [name] the recap\", or \"follow up on every call automatically\". Not for proposals (use call-proposal) or cold outreach. Never sends."
metadata:
  version: "1.0.0"
---

# Call follow-up

A short, factual email after every call. The kind the other person can forward to their boss. This skill finds the call in Granola, pulls the facts from the transcript, and builds the email in the person's own format. Their voice skill writes the words.

## Reference files

- `references/granola.md`: finding the call and reading the transcript.
- `references/settings.md`: the settings file, the first run, and writing in their voice.
- `references/scheduling.md`: rules for scheduled runs.

## Settings (saved on the first run)

`~/granola-skills/call-follow-up.md` holds:

- **Email tool:** Gmail, Outlook, or none (then the email is shown in chat to copy).
- **Format:** the sections, in order. Default: one opener line, "What I shared", "As promised", "Next steps". Learn it from 2 or 3 follow-ups they wrote by hand when an email tool is connected.
- **Language:** same as the call, or always one language.
- **Which calls:** for example only calls with external attendees, or only calls in one Granola folder.
- **Never:** the person's own banned lines and rules.

## Steps

### 1. Find the call

Follow `references/granola.md`. Keep the Granola note link, the date and the external attendees' emails.

### 2. Pull the content

Read the notes, then the full transcript. Build three lists, in the person's terms:

1. **What they shared:** the advice, options, prices, formats and examples they gave. Not what the other person said about their own situation.
2. **What they promised:** only things they said they would send or prepare (a link, a deck, a proposal, a recording, an intro). Advice is not a promise.
3. **Next steps:** who does what, by when. If a step was vague on the call, write it as a proposal ("Shall we speak again next Thursday?"), not as a fact.

If an email tool is connected, search the thread with this person now. Anything already sent since the call comes off the list. Tell the person.

### 3. Ask for the real links (checkpoint)

Granola knows something was promised, but not where the file is. Ask for every real link or file in one message. Never leave a placeholder in a draft that's ready to send. If something isn't ready yet, hold the draft and say so. If nothing was promised, drop that section.

### 4. Write it

Follow the format in the settings file. Default content brief:

- One opener line that refers to the call. No "It was a pleasure", no "I hope you're well".
- What I shared: one line per point.
- As promised: the links, clean and direct (no redirect links).
- Next steps: with the date.

Section labels are plain text with a colon. Keep it short: a note to forward, not meeting minutes. Then load their voice skill for the wording (see `references/settings.md`).

Never include what the other person said about themselves, an opinion on whether they're a fit, or a date, price or promise that wasn't said on the call.

### 5. Approval, then the draft

Show recipients, subject and body in chat. Wait for a yes and fold in edits. Then:

1. Search the email tool for the latest thread with this person.
2. A thread exists: draft a reply to its latest message, subject "Re: ...".
3. No thread: a new draft to the external attendees. A short, specific subject.

### 6. Close

Say where the draft is (threaded or new) and give the Granola link so they can check. Say nothing was sent. If the draft fails, paste the full email in chat.

## Scheduled mode: a follow-up after every call

When the person wants this to run by itself (see `references/scheduling.md`), the scheduled run:

1. Lists the calls since the last run (default: the last 24 hours) that match "Which calls" in the settings.
2. Skips a call when there's already a draft or a sent email to that person after the call, when it's internal, or when it's under 5 minutes.
3. Drafts each remaining follow-up in its thread, as in steps 2, 4 and 5, without the checkpoints.
4. Doesn't ask for links. Where a promised file is missing, it writes `[ADD: what was promised]` in capitals, so the gap is impossible to miss before anything goes out.
5. Ends with a summary: one line per call (drafted, skipped and why), plus every `[ADD: ...]` to fill in.

A good schedule: every weekday at 6pm, or every 2 hours during work hours.

## Never

- Never send. Drafts only.
- Never invent a commitment, a date, a price or a company name.
- Never quote Granola's notes as if someone said them.
