# Kickoff settings

Copy this file to `~/.claude/kickoff/settings.md` and fill in the values. The kickoff skill reads it each time it runs. Keep it out of every repo: it is personal.

Write `none` to skip a feature.

## Owner and identity

- owner: Alex                     # the person who makes the decisions
- identity: Claude                # the name the agent works and signs as
- sign_off: "— Claude"            # used where a tool only has the owner's login

## Plan

- plan_home: claude-docs          # claude-docs | repo (writes docs/PRD.md)

## Tracker

- tracker: linear                 # linear | none
- tracker_team: ENG               # team key
- branch_format: "alex/eng-<n>-slug"

## Sides

Each side is a separate area of work, with its own code host account and notes folder.

### work
- description: clients and commercial apps
- code_owner: my-company          # GitHub org or user
- default_visibility: private
- backup: none                    # folder for Markdown copies of the PRD, or none

### personal
- description: personal and open-source projects
- code_owner: alex
- default_visibility: public
- backup: ~/Notes/Backups

## Repo

- code_folder: ~/Developer
- pr_reviewer: gemini             # gemini | none (needs the GEMINI_API_KEY repo secret)

## Writing

- writing: plain English, short sentences, lists over paragraphs
- spelling: en-US                 # en-US | en-GB | en-AU
- naming: plain                   # plain | puns (offer punny project names)
