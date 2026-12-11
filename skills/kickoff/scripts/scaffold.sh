#!/usr/bin/env bash
# Copy the kickoff templates into a new repo folder and fill the basic placeholders.
# It never overwrites: the destination must not exist or must be empty.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: scaffold.sh --dest DIR --name NAME [options]

Options:
  --prd-url URL       Link to the PRD (private repos only)
  --tracker-url URL   Link to the tracker project (private repos only)
  --public            Remove every line that has a PRD or tracker link
  --runbook           Add PLAN.md (risky work)
  --pr-reviewer       Add the Gemini PR reviewer workflow
  --no-git            Do not run git init
  -h, --help          Show this help
EOF
}

dest="" name="" prd_url="" tracker_url="" public=0 runbook=0 reviewer=0 git=1
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dest) dest="$2"; shift 2 ;;
    --name) name="$2"; shift 2 ;;
    --prd-url) prd_url="$2"; shift 2 ;;
    --tracker-url) tracker_url="$2"; shift 2 ;;
    --public) public=1; shift ;;
    --runbook) runbook=1; shift ;;
    --pr-reviewer) reviewer=1; shift ;;
    --no-git) git=0; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "scaffold.sh: unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
done

[[ -n "$dest" && -n "$name" ]] || { usage >&2; exit 2; }
if [[ -e "$dest" && -n "$(ls -A "$dest" 2>/dev/null)" ]]; then
  echo "scaffold.sh: $dest exists and is not empty. Nothing changed." >&2
  exit 1
fi

src="$(cd "$(dirname "${BASH_SOURCE[0]}")/../templates" && pwd)"
today="$(date +%F)"

mkdir -p "$dest"
# Copy the template tree, including dotfiles.
(cd "$src" && tar cf - .) | (cd "$dest" && tar xf -)
mkdir -p "$dest/docs/spikes" && touch "$dest/docs/spikes/.gitkeep"
[[ $runbook -eq 1 ]] || rm -f "$dest/PLAN.md"
[[ $reviewer -eq 1 ]] || rm -rf "$dest/.github"

# Escape a value for use as a sed replacement.
esc() { printf '%s' "$1" | sed -e 's/[\/&|]/\\&/g'; }

while IFS= read -r -d '' f; do
  if [[ $public -eq 1 ]]; then
    sed -i.bak -e '/{{PRD_URL}}/d' -e '/{{LINEAR_URL}}/d' -e '/{{TRACKER_URL}}/d' "$f"
  fi
  sed -i.bak \
    -e "s|{{Name}}|$(esc "$name")|g" \
    -e "s|{{YYYY-MM-DD}}|$today|g" \
    -e "s|{{PRD_URL}}|$(esc "${prd_url:-TODO: PRD link}")|g" \
    -e "s|{{LINEAR_URL}}|$(esc "${tracker_url:-TODO: tracker link}")|g" \
    -e "s|{{TRACKER_URL}}|$(esc "${tracker_url:-TODO: tracker link}")|g" \
    "$f"
  rm -f "$f.bak"
done < <(find "$dest" -type f \( -name '*.md' -o -name '*.yml' \) -print0)

if [[ ! -f "$dest/.gitignore" ]]; then
  printf '.DS_Store\n.env\n.env.*\nnode_modules/\n' > "$dest/.gitignore"
fi

if [[ $git -eq 1 ]] && [[ ! -d "$dest/.git" ]]; then
  git -C "$dest" init -q -b main
fi

echo "Scaffolded $name in $dest"
left="$(grep -rl '{{' "$dest" --include='*.md' 2>/dev/null || true)"
if [[ -n "$left" ]]; then
  echo "Placeholders still to fill:"
  grep -rn '{{' "$dest" --include='*.md' | sed "s|$dest/||"
fi
