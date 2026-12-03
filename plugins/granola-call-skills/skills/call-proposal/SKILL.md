---
name: call-proposal
description: "Turn a first sales call in Granola into a proposal: a short structure doc for your corrections, the proposal document in your own layout and prices, and the follow-up email with the proposal attached, written in your voice and left as a draft. Every number said on the call is kept exactly; anything not said is asked, never invented. Use for \"build the proposal for [client]\", \"turn this call into a proposal\", \"proposal from my call with [name]\", \"draft the proposal email\", or \"follow-up with proposal\". Not for a plain follow-up with no proposal (use call-follow-up), invoices or contracts. Never sends."
metadata:
  version: "1.0.0"
---

# Call proposal

One sales call becomes a proposal package: a structure doc, the proposal, and the cover email. This skill owns the content and the document. The person's voice skill owns every word that goes out under their name.

Every step ends in a checkpoint. Don't move on until the person answers.

## Reference files

- `references/proposal-rules.md`: default proposal layout, option patterns, price checks, final checks.
- `references/granola.md`: finding the call and reading the transcript.
- `references/settings.md`: the settings file, the first run, and writing in their voice.

## Settings (saved on the first run)

`~/granola-skills/call-proposal.md` holds:

- **Offer and prices:** where the current price list lives (a doc, a Notion page, a pricing page), or the prices themselves. Read it by link every time; prices change.
- **Past proposals:** 1 or 2 they're happy with. These set the layout, length and tone. Without any, use the default layout in `references/proposal-rules.md`.
- **Document format:** Google Doc, Word, PDF, Notion page or Canva.
- **Brand:** logo, colours and fonts, or "plain".
- **Proof:** client names and results they're allowed to show. Never assume a name said on a call is cleared.
- **Email tool:** Gmail, Outlook, or none.

## Steps

### 0. One batch of questions

Ask everything at once (AskUserQuestion when available), skipping anything the call already answered:

- How many options and which ones.
- Prices they want to use. Every number said on the call is binding; the person sets the rest.
- Add-ons, and whether to include them.
- Anything to leave out.

### 1. Pull the facts

Read the **full transcript**, never only the notes. Pull out:

- Company, contact, who decides and who signs, when they decide.
- Their situation and what they asked for, in their own words, with timestamps.
- Size numbers that drive price (team size, volume, seats).
- Every number, price, date and promise said out loud, by either side.
- Objections, and who raised them. If the person keeps an objection bank, look up how they answered the same objection before.
- What's owed after the call (recording, links, intros).

### 2. Structure doc (checkpoint)

Write `YYYY-MM-DD-<client>-proposal-structure.md`: the client picture with quotes, the options, the price table, open questions. Run the price checks in `references/proposal-rules.md` first. Show it and wait for corrections. Log every later correction at the bottom of this doc.

### 3. Build the proposal (checkpoint)

Use the layout of their past proposals, or the default in `references/proposal-rules.md`. Then load their voice skill for every sentence. Plain words, their own nouns, no selling adjectives. Render it in the format from the settings, look at every page, fix anything broken, and send it to the person.

### 4. Cover email (checkpoint)

The cover email is the follow-up with the proposal attached. Content brief:

- What is attached.
- The options as a numbered list: name, one line, price.
- One line of logic per option only where it isn't obvious.
- The call recording or links, only if they were promised.
- One next step: a short call to finalise, or "reply with the option you lean towards".

Load their voice skill for the wording. Show the full draft in chat. After a yes, create the draft as a reply in the thread with this person (a new draft only if there's no thread). Email connectors usually can't attach files: tell the person which file to attach.

### 5. Final checks

Run the checks at the end of `references/proposal-rules.md`. Save the final email next to the structure doc.

## Never

- Never send the email.
- Never invent a price, a client name, a result or a review count. Write `[placeholder]` and flag it.
- Never state legal, security or privacy facts from memory.
