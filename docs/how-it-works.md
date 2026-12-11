# How it works

The skill runs five steps. It waits for your go after Step 0. Nothing outside your disk changes before that.

## The three layers

| Layer | Holds | Where |
| --- | --- | --- |
| Plan | The what and the why: goals, scope, milestones, risks, decisions | The PRD (`plan_home`) |
| Track | Progress: one project, one issue for each piece of work | The tracker (`tracker`) |
| Repo | The how: rules, commands, decisions, setup, spikes, runbooks | Git |

Each layer links to the others. A requirement lives in the PRD only. The repo does not add requirements.

## Step 0: Confirm

The skill gets these facts from your request and asks only for the missing ones:

- name and slug;
- goal (one sentence);
- side (from your settings, for example work or personal);
- kind (app, site, hardware, migration, client work, no code);
- repo (none, private, public);
- risky work (yes or no).

Then it shows the plan and waits.

## Step 1: Plan

The PRD has these sections: Summary, Goals and non-goals, Users and context, Scope, Milestones, Risks, Open questions, Decisions.

The skill fills only what your request says. Everything else is `TODO:` and goes into Open questions. Decisions are recorded as "Decision (owner, date)".

If the side has a `backup` folder, the skill saves a Markdown copy of the PRD there.

## Step 2: Track

The skill makes one tracker project and one issue for each milestone. It searches for duplicate issues first. Branch names come from the tracker.

## Step 3: Repo

`scripts/scaffold.sh` copies the templates and runs `git init`. It stops if the folder has files.

```text
<slug>/
├── CLAUDE.md            short project rules for agents
├── README.md            what it is, plus every command
├── PLAN.md              runbook (risky work only)
├── .gitignore
├── .github/workflows/
│   └── gemini-pr-review.yml   (if pr_reviewer is gemini)
└── docs/
    ├── adr/
    │   ├── README.md    index of decisions
    │   └── 0000-template.md
    ├── dev/setup.md     setup, secrets, CI
    └── spikes/          spike write-ups
```

For a public repo, the script removes every line with a PRD or tracker link.

## Step 4: Report

The skill gives you the links, the open questions, and a numbered list of the steps only you can do (for example, add a repository secret).

## Dry run

Say "dry run" to do Step 0 and Step 3 only, in a temporary folder. Use it to see the layout or to test changed templates.

## Safety

- The skill asks before it creates anything outside your disk.
- It does not commit, push or create the remote repo until you ask.
- It never reads, writes or shows secrets.
- Your settings file stays outside every repo.
