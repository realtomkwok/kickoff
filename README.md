# kickoff

A Claude Code skill that starts a new project the same way every time:

1. **Plan**: a PRD that is the single source of truth for scope.
2. **Track**: a tracker project (Linear) with one issue for each milestone.
3. **Repo**: a documented layout: `CLAUDE.md`, `README.md`, `docs/adr/`, `docs/dev/`, `docs/spikes/`, and an optional runbook and PR reviewer.

The skill asks before it creates anything outside your disk. A dry run makes only the local repo layout.

## Install

### As a plugin (recommended for most people)

In Claude Code:

```text
/plugin marketplace add realtomkwok/kickoff
/plugin install kickoff@kickoff
```

Or from a shell:

```sh
claude plugin marketplace add realtomkwok/kickoff
claude plugin install kickoff@kickoff
```

Plugin skills have a namespace, so the command can show as `/kickoff:kickoff`. Claude also loads the skill when you say "start a new project".

### As a plain skill (for development)

Clone the repo and link the skill folder. Your edits apply in the next session, with no reinstall.

```sh
git clone https://github.com/realtomkwok/kickoff.git ~/Developer/kickoff
ln -s ~/Developer/kickoff/skills/kickoff ~/.claude/skills/kickoff
```

With this route, the command is `/kickoff`.

## First run

The skill reads `~/.claude/kickoff/settings.md`. If the file does not exist, the skill asks you for the values and writes the file. You can also make it yourself:

```sh
mkdir -p ~/.claude/kickoff
cp ~/Developer/kickoff/skills/kickoff/settings.example.md ~/.claude/kickoff/settings.md
```

See [docs/configuration.md](docs/configuration.md) for each setting.

## Use

```text
/kickoff Pantry tracker: an iOS app that tracks what is in the pantry
/kickoff Pantry tracker dry run
```

The skill:

1. Asks only for the facts it is missing (name, side, kind, repo visibility, risky work), then shows the plan and waits for your go.
2. Makes the PRD, the tracker project and its issues, and the repo.
3. Reports the links, the open questions and the steps that only you can do.

It does not commit, push or create the remote repo until you ask.

See [docs/how-it-works.md](docs/how-it-works.md) for each step and what it creates.

## Commands

Run these from the root of the repository.

```sh
claude plugin validate .                              # check the plugin and marketplace files
skills/kickoff/scripts/scaffold.sh --help             # show the scaffold options
skills/kickoff/scripts/scaffold.sh --dest /tmp/demo --name Demo --runbook --pr-reviewer   # try the repo layout
```

## Layout

| Path | Contents |
| --- | --- |
| `.claude-plugin/` | Plugin manifest and marketplace file |
| `skills/kickoff/SKILL.md` | The skill instructions |
| `skills/kickoff/settings.example.md` | Example personal settings |
| `skills/kickoff/scripts/scaffold.sh` | Copies the templates into a new repo |
| `skills/kickoff/templates/` | The files a new repo starts with |
| `docs/` | How it works, configuration, customising, ADRs |

## Requirements

- Claude Code.
- For `plan_home: claude-docs`: the Claude Docs connector. Otherwise use `plan_home: repo`.
- For `tracker: linear`: a Linear connector or MCP server. Otherwise use `tracker: none`.
- `git` and `bash`.

## Licence

MIT. See [LICENSE](LICENSE).
