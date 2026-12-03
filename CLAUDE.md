# CLAUDE.md

Guidance for Claude Code when working in this repo.

## What this repo is

A public Claude Code plugin marketplace, `granola-claude-skills`, given away with a Granola partner post. Two plugins:

- `plugins/voice-miner`: a copy of the voice-miner plugin. The source of truth is `pietro-montaldo/AI-Growth-System-Bootcamp` (`plugins/voice-miner`). Edit it there, then copy the whole plugin folder here and keep the version equal in both repos and both `marketplace.json` files.
- `plugins/granola-call-skills`: five starter skills that read Granola calls (`call-follow-up`, `call-proposal`, `objection-bank`, `call-to-tasks`, `call-to-crm`). Each learns the person's setup on the first run and saves it in `~/granola-skills/<skill>.md`.

`IDEAS.md` lists more uses as paste-in prompts. The README is the landing page from the post: keep its table in step with the skills.

## Commands

```bash
scripts/sync-shared.sh            # copy shared/*.md into every call skill's references/
scripts/sync-shared.sh --check    # fail if a copy is stale
claude plugin validate .
claude plugin validate plugins/granola-call-skills
# must find nothing before committing
grep -rniE "notlinear\.ai/|nforce|collection://|mcp__[0-9a-f]{6}|/Users/|@notlinear" plugins shared
```

Edit `shared/` (Granola reading, settings file, scheduling rules), never the copies in `references/`.

For any change meant to reach users, bump `version` in the plugin's `plugin.json`, its `marketplace.json` entry and each changed skill's `metadata.version`.

## Rules

- Public and anonymous: no client names, prices, Notion or tool IDs, hardcoded `mcp__<id>` tool names, or local paths. Pietro's name and links appear only as author and in the README.
- Readers are non-technical. Plain language, short sentences, no em dashes or double dashes.
- Frontmatter `description` is one quoted string: what it does, quoted trigger phrases, then "Not for X". SKILL.md under about 150 lines.
- Skills draft and never send. Every write has an approval pause, except scheduled runs doing what the person allowed when they set up the schedule.
- Every connector step has a paste fallback.
