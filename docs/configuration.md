# Configuration

The skill reads `~/.claude/kickoff/settings.md`. Start from [settings.example.md](../skills/kickoff/settings.example.md). The file is Markdown, so it is easy to read and edit. Write `none` to turn a feature off.

The file is personal. Do not put it in a repo.

## Owner and identity

| Setting | Meaning | Example |
| --- | --- | --- |
| `owner` | The person who makes the decisions. Used in "Decision (owner, date)". | `Alex` |
| `identity` | The name the agent works as. | `Claude` |
| `sign_off` | The signature for text the agent writes with the owner's login. | `— Claude` |

## Plan

| Setting | Values |
| --- | --- |
| `plan_home` | `claude-docs`: a Claude Docs doc (needs the connector). `repo`: `docs/PRD.md` in the repo. |

## Tracker

| Setting | Meaning |
| --- | --- |
| `tracker` | `linear` or `none`. |
| `tracker_team` | The team key, for example `ENG`. |
| `branch_format` | The branch name the tracker generates, for example `alex/eng-<n>-slug`. |

## Sides

A side is an area of work with its own code host account and notes folder, for example `work` and `personal`. Add one `###` heading for each side.

| Setting | Meaning |
| --- | --- |
| `description` | What goes on this side. The skill uses it to suggest a side. |
| `code_owner` | The GitHub org or user for new repos. |
| `default_visibility` | `private` or `public`. |
| `backup` | A folder for Markdown copies of the PRD (for example an Obsidian vault), or `none`. |

## Repo

| Setting | Meaning |
| --- | --- |
| `code_folder` | Where new repos go. |
| `pr_reviewer` | `gemini` adds a GitHub Action that reviews each PR with Gemini. It needs the `GEMINI_API_KEY` repository secret. `none` skips it. |

## Writing

| Setting | Meaning |
| --- | --- |
| `writing` | The style for docs, issues and commits. |
| `spelling` | `en-US`, `en-GB` or `en-AU`. |
| `naming` | `plain`, or `puns` to get punny name suggestions. |
