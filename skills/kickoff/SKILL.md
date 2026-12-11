---
name: kickoff
description: Start a new project the standard way. Makes the plan document (PRD), the tracker project with issues, and the repo layout (CLAUDE.md, README.md, docs/adr, docs/dev, docs/spikes, optional runbook and PR reviewer). Use when the user says "new project", "kick off", "start a project", or types /kickoff. Add "dry run" to make only the local repo layout.
argument-hint: "<project name and one-line goal> [dry run]"
---

# Kickoff

This skill starts a project in three layers:

1. **Plan**: a PRD is the single source of truth for scope (the what and the why).
2. **Track**: one tracker project, with one issue for each piece of work.
3. **Repo**: the repo holds the how (rules, commands, decisions, setup notes).

The person who runs the skill is "the owner". The owner makes all decisions. You build, research and verify.

## Settings

Read the settings file `~/.claude/kickoff/settings.md` before you start.

- If the file does not exist, copy `${CLAUDE_SKILL_DIR}/settings.example.md`. Then ask the owner for each value in one message. Write the answers to `~/.claude/kickoff/settings.md`. Do not continue until the file is complete.
- If a value is `none`, skip the step that uses it.
- The settings file is personal. Never copy it into a repo.

## Dry run

If the request contains "dry run", do Step 0 and Step 3 only. Write the repo into a new folder in the scratchpad or `/tmp`, not in the code folder. Do not create anything in the plan home, the tracker or the code host. At the end, show the file tree.

## Step 0: Confirm the plan (one message, then wait)

Get these facts from the request. Ask only for the facts that are missing, in one message.

1. Name and slug (lowercase, hyphens). If `naming` in the settings says `puns`, offer 3–4 punny names with a one-line reason for each. The owner picks.
2. Goal: one sentence.
3. Side: one of the `sides` in the settings (for example work or personal).
4. Kind: app, site, hardware/device, migration, client work, or no code.
5. Repo: none, private, or public, and the owner account from the side.
6. Risky work (flash, wipe, migrate, device changes)? If yes, the repo gets a runbook.

Then show the plan: the PRD title, the tracker project name, the repo path and owner account, and the optional parts. Wait for the owner's go. You must have this go before you create anything outside the local disk.

## Step 1: Plan

Make the PRD in the `plan_home` from the settings. Title: `<Name> — PRD` (for hardware or migration work: `<Name> — Plan`).

- `claude-docs`: make a Claude Docs doc.
- `repo`: write `docs/PRD.md` in the repo (Step 3 makes the repo first).

The PRD has these sections. Fill the sections that the request already answers:

- **Summary**: the goal and why it matters, in 2–3 sentences.
- **Goals and non-goals**.
- **Users and context**.
- **Scope**: requirements as a numbered list.
- **Milestones**: what ships in which order, and the gate for each.
- **Risks**: risk, impact, mitigation.
- **Open questions**: one line each.
- **Decisions**: "Decision (<owner>, YYYY-MM-DD): …". Empty at the start.

Do not invent requirements, design or copy. Write `TODO:` and add the item to Open questions.

If the side has a `backup` folder, save a Markdown copy of the PRD there as `<PRD title>.md`. Do this again each time you change the PRD.

## Step 2: Track

Skip this step if `tracker` is `none`.

1. Make the project in the tracker team from the settings. Name: the project name. Summary: the goal. Description: the PRD link.
2. Make one issue for each milestone in the PRD. Each issue links to its PRD section. Before you create issues, search for duplicates.
3. Branch names come from the tracker (`branch_format` in the settings).

## Step 3: Repo

Skip this step if Step 0 says no repo.

1. Check free disk (`df -h .`).
2. Run the scaffold script. It copies the templates, fills the name and date, and runs `git init`. It never overwrites a folder that has files.

   ```sh
   "${CLAUDE_SKILL_DIR}/scripts/scaffold.sh" --dest <path> --name "<Name>" \
     [--prd-url <url>] [--tracker-url <url>] [--public] [--runbook] [--pr-reviewer]
   ```

   - `--public` removes every line with a PRD or tracker link. Public repos get nothing private.
   - `--runbook` adds `PLAN.md` (risky work only).
   - `--pr-reviewer` adds the Gemini PR reviewer workflow (if `pr_reviewer` is `gemini`).
3. Fill the remaining `{{…}}` placeholders from the request. Where you do not know the value, write `TODO:`.
4. Add a `.gitignore` entry for the stack.
5. Do not commit, push or create the remote repo until the owner asks.

## Step 4: Report

Give the owner a short message:

- the PRD link, the tracker project link and the repo path;
- the open questions from the PRD;
- the owner's own steps as a numbered list, with exact values and where to click (for example: add the `GEMINI_API_KEY` repository secret under GitHub → repo → Settings → Secrets and variables → Actions).

End with the next step as a choice.

## Rules

- Write as the `identity` in the settings, never as the owner. Where a tool only has the owner's login, sign the text with the identity name.
- Write docs, issues and commit messages in the `writing` style from the settings.
- Never read, write or show a secret. Secrets stay in the owner's keychain.
