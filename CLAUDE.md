# CLAUDE.md

- This repo is public. Put nothing private here: no PRD or tracker links, no personal settings, no emails, no device serial numbers.
- Personal values live in `~/.claude/kickoff/settings.md`, never in the skill or the templates. Use the settings names in `skills/kickoff/settings.example.md`.
- `skills/kickoff/SKILL.md` refers to its own files with `${CLAUDE_SKILL_DIR}`, so it works both as a plugin and as a symlinked skill.
- `scripts/scaffold.sh` must never overwrite files. Test template changes with it in a temporary folder.
- When you change a setting, a step or a template, update the docs in `docs/` and `README.md` in the same change.
- Before each release: bump `version` in `.claude-plugin/plugin.json`, add a CHANGELOG entry, and run `claude plugin validate .`. The only expected warnings are the root CLAUDE.md (it is for contributors, not plugin context) and the missing icon.
