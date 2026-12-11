# 0001 — Ship as a plugin, with a personal settings file

- **Status:** proposed (2026-12-11)

## Context

The kickoff skill started as a personal skill in `~/.claude/skills/kickoff`. It held personal values: the agent's name, the Linear team, GitHub owners and notes folders. The goal is a repo that other people can install and that the owner can use on more than one Mac.

Facts from the Claude Code plugin docs (code.claude.com, checked 2026-12-11):

- One repo can be both the marketplace and the plugin (`marketplace.json` with `"source": "./"`).
- A plugin skill finds its own files with `${CLAUDE_SKILL_DIR}`.
- Plugins can declare `userConfig`, stored in the user's `settings.json`. It applies only to plugin installs.
- A skill folder can be a symlink in `~/.claude/skills/`.

## Decision

- Ship the repo as a Claude Code plugin and its own marketplace.
- Keep personal values in `~/.claude/kickoff/settings.md`, not in `userConfig`. The same file works for plugin installs and for a symlinked skill. It is Markdown, so it is easy to read, and it can hold lists (sides).
- Put the repo layout steps in `scripts/scaffold.sh`, so they are repeatable and testable without Claude.

## Consequences

- Easier: one install command for other people. The owner symlinks the skill and edits it in place.
- Easier: the public repo holds no personal data.
- Harder: the plugin UI does not show the settings. The skill asks for missing values on first run.
- Harder: a plugin install shows the command as `/kickoff:kickoff`.
