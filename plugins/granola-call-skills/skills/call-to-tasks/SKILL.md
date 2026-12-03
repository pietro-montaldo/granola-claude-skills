---
name: call-to-tasks
description: "Turn a Granola call into tasks on your task board (Notion, ClickUp, Asana, Linear, Trello, Todoist, Monday or any board Claude can reach), one task per commitment, each with everything needed to do it without reopening the call: what, for whom, the details, the deadline that was said, and the link to the call. Works for sales calls and team meetings, and can run on a schedule. Use for \"add the tasks from my call with [name]\", \"log the action items\", \"what did I promise on that call\", \"put the to-dos from today's meetings on my board\", or \"create tasks from every call automatically\". Not for the follow-up email (use call-follow-up)."
metadata:
  version: "1.0.0"
---

# Call to tasks

Granola's notes list action items. They rarely hold enough to do the work: which file, which version, what number was agreed, what "send it over" meant. This skill reads the transcript and writes tasks that stand on their own.

## Reference files

- `references/granola.md`: finding the call and reading the transcript.
- `references/settings.md`: the settings file and the first run.
- `references/scheduling.md`: rules for scheduled runs.

## Settings (saved on the first run)

`~/granola-skills/call-to-tasks.md` holds:

- **Board:** the tool, and the exact board, list or project. Find its connector by keyword ("notion", "clickup", "asana", "linear", "trello", "todoist", "monday").
- **Fields:** how a task maps onto their board: title, status, due date, assignee, description or notes, tags, link. Read one existing task first and copy how they fill it.
- **Title format:** default `<Person or company>: <action>`, for example "Acme: send the pricing for 40 seats".
- **Whose tasks:** only their own commitments, or every attendee's (useful for team meetings, when the board has an assignee field).
- **Default status:** for example "To do".

## Steps

### 1. Find the call

Follow `references/granola.md`. For "today's meetings", list today's calls and confirm which ones.

### 2. Pull the commitments

Read the full transcript. A commitment is something someone said they would do: send, prepare, check, introduce, decide, book. For each one, note:

- Who said they'd do it.
- The exact action and the thing it's about (which document, which version, which number).
- Every detail needed to do it: amounts, names of files or tools, what the other side asked for, what was agreed.
- The deadline, only if one was said. "By Friday" said on a Tuesday is that Friday's date.
- Whether it depends on something ("if they pick option B").

### 3. Turn them into tasks

- One task per commitment. Don't bundle three things in one task.
- The description holds the details from step 2, plus the Granola link. Someone who wasn't on the call can do the task from it.
- Due date only when one was said. Never invent one.
- Conditional tasks say so in the title: "(if they pick option B)".
- The other side's commitments (a client who will "check with finance") become one task for the person: "<Company>: chase decision on <topic>", with what they promised listed in the description. Don't create tasks owned by someone outside the team.
- Team meetings with "every attendee" on: assign each task to the teammate who said it, matching names to board members. When a name doesn't match one member, leave it unassigned and say so.

### 4. Check for duplicates

Run one search on the board for open tasks with this person or company in the title. Skip a task that's already there and say so.

### 5. Pause, then create

Show the tasks in a short table: title, due, assignee, first line of the description. Create them after a yes. Then list what was created, with links.

## Scheduled mode

Offer a daily schedule once the first run looks right (see `references/scheduling.md`). The scheduled run takes the day's calls that match the settings, creates the tasks on its own (the person allows this once when they set it up), skips duplicates, and ends with a summary: tasks created per call, and anything it skipped because a detail was unclear.

## Never

- Never invent a deadline, an amount or a commitment.
- Never assign a task to someone who isn't on the board.
- Never delete or close existing tasks.
