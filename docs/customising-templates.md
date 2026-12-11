# Customising the templates

The files a new repo starts with are in `skills/kickoff/templates/`. Change them to suit your projects.

## Placeholders

The scaffold script fills these:

| Placeholder | Value |
| --- | --- |
| `{{Name}}` | The project name |
| `{{YYYY-MM-DD}}` | Today's date |
| `{{PRD_URL}}` | `--prd-url`, or `TODO: PRD link` |
| `{{TRACKER_URL}}` | `--tracker-url`, or `TODO: tracker link` |

With `--public`, the script removes each line that has `{{PRD_URL}}` or `{{TRACKER_URL}}`. Put private links on their own line, so the rest of the text stays.

Claude fills the other `{{…}}` placeholders from your request, or writes `TODO:`.

## Add a template

1. Add the file under `skills/kickoff/templates/`, in the folder it must go to in the new repo.
2. Use the placeholders above where you need them.
3. Test it with a dry run:

   ```sh
   skills/kickoff/scripts/scaffold.sh --dest "$(mktemp -d)/demo" --name Demo
   ```

## Optional files

`PLAN.md` and `.github/` are removed unless you pass `--runbook` or `--pr-reviewer`. To add another optional file, add a flag to `scripts/scaffold.sh` in the same way.

## Keep your changes when you update

If you installed the plugin, an update replaces the templates. To keep your own templates, fork the repo and install from your fork:

```text
/plugin marketplace add <you>/kickoff
```
