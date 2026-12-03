# Your settings file

Each skill in this plugin is a starting point. The first time it runs, it learns how you work and saves that in one small file:

`~/granola-skills/<skill-name>.md`

That's a folder called `granola-skills` in your home folder. It lives outside the plugin, so updates never overwrite it. You can open and edit it in any text editor.

## First run (setup)

1. Look before asking. Read what already exists: 2 or 3 recent calls in Granola, and when an email tool is connected, the last few emails of the same kind the person sent by hand. Propose settings from what you find.
2. Ask only about real gaps, all questions in one go (AskUserQuestion when available).
3. Show the settings file in chat. Save it only after a yes.
4. Then run the skill once, with the person watching.

## Every run

- Read the settings file first. If it's missing, run the setup.
- When the person corrects something that will happen again ("always put next steps first", "never mention price in the email"), offer to add it to the settings file as a rule. Don't add it without a yes.

## Writing in their voice

If the person has a voice skill (built with voice-miner, usually called `<firstname>-voice`), load it for every line of text they will send. Content comes from this skill: facts, structure, dates. Wording comes from the voice skill: length, greeting, rhythm, sign-off.

If there is no voice skill, write plainly and short, and suggest running voice-miner once. Never make up a voice.
