# Running it on a schedule

Some skills work best when nobody has to remember to run them. In the Claude desktop app, a scheduled task runs a prompt on a timer (in Claude Code, use `/schedule`). The computer must be on and the app open.

## Rules for scheduled runs

Nobody is watching, so the run is stricter than a normal one:

- It never sends, posts or messages anyone. Emails stay as drafts.
- It only does what the person allowed when they set up the schedule. Anything else goes in the run summary as a question.
- It never asks questions mid-run. When something is unclear, it skips that item and says why in the summary.
- It never does the same thing twice. Before writing, it checks whether the draft, row, task or update already exists.
- It ends with a short summary: what it did, what it skipped and why, and what needs the person.

## Setting it up

When the person asks for a schedule, show them the task prompt and the timing, and create it only after a yes. The prompt names the skill, the scope (for example "calls in my Sales folder") and what the run may do on its own.
