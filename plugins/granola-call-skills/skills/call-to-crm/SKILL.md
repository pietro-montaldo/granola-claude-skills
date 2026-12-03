---
name: call-to-crm
description: "Create and update deals in your CRM from your Granola calls (HubSpot, Pipedrive, Attio, Salesforce, Notion, Airtable or a Google Sheet): finds or creates the company, contact and deal, moves the stage only when the call proves it, fills amount, next step and close date from what was said, and logs a short call summary with the link. Shows every change before writing. Use for \"update the CRM from my call with [name]\", \"log this call in HubSpot\", \"create the deal for [company]\", \"move my pipeline from this week's calls\", or \"keep my CRM updated after every call\". Not for the follow-up email (use call-follow-up) or tasks (use call-to-tasks)."
metadata:
  version: "1.0.0"
---

# Call to CRM

Most CRMs are out of date because updating them after a call is boring. Every call in Granola already holds what the CRM needs. This skill moves it across, and only what the call proves.

## Reference files

- `references/granola.md`: finding the call and reading the transcript.
- `references/settings.md`: the settings file and the first run.
- `references/scheduling.md`: rules for scheduled runs.

## Settings (saved on the first run)

`~/granola-skills/call-to-crm.md` holds:

- **CRM:** the tool and the connector (find it by keyword: "hubspot", "pipedrive", "attio", "salesforce", "notion", "airtable", "sheets").
- **Objects:** what they use: companies, contacts, deals. Some CRMs (a Notion database, a sheet) have only one table of deals.
- **Field map:** which field holds stage, amount, next step, next step date, close date, source, notes. Read 2 or 3 existing deals to see how they fill them.
- **Stages and proof:** their stage list, and what has to happen on a call to move a deal into each stage. For example: "Proposal sent" needs the proposal actually sent, not promised. Learn it from them; don't guess.
- **Owner:** who owns new deals.

## Steps

### 1. Find the call

Follow `references/granola.md`. Keep the external attendees' names, emails and company domain.

### 2. Pull the facts

From the full transcript:

- Company, people on the call and their roles.
- What they want, and which offer it's about.
- Amounts said out loud (budget, price discussed, seats). Only numbers someone said.
- Timing: when they decide, when they want to start.
- The agreed next step and its date.
- Anything that proves a stage: a verbal yes, a proposal requested, a no.

### 3. Match the records

- Contact: search by email first, then by name plus company.
- Company: search by domain first, then by name.
- Deal: an open deal for this company and offer. If there are two, ask which.
- Nothing found: plan a new record. Never create a duplicate of something you only half matched; ask.

### 4. Plan the changes

Build a table: record, field, current value, new value, proof (a short transcript quote with its timestamp).

Rules:

- Move a stage forward only when the call proves it, by the person's own rule for that stage.
- Never move a deal to Won without proof of a signature or payment, and never to Lost without a clear no. A soft "not now" is a next step, not a Lost.
- Never move a stage backwards, and never overwrite a value a person typed by hand, without asking.
- Amount and close date only from what was said. Leave them empty otherwise.
- Add a call note or activity: 3 to 5 lines on what happened and what's next, plus the Granola link.

### 5. Pause, then write

Show the table. Write after a yes. Then list each record changed, with its link.

## Scheduled mode

Offer a daily or weekly schedule once the first runs look right (see `references/scheduling.md`). A scheduled run may on its own: create missing contacts and companies, log the call note, and fill empty fields (next step, next step date). Stage moves, amounts and any overwrite go into the summary as proposals for the person to approve in their next session.

## Never

- Never send emails or messages from the CRM.
- Never delete or merge records.
- Never write an amount, a date or a stage the call doesn't prove.
