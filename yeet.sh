#!/usr/bin/env bash

set -e

PROMPT='You generate conventional git commit messages from a git diff.

Rules:
- Format: <type>(<scope>): <short summary>
- Summary: max 72 chars
- Use lowercase
- Use present tense
- No period at the end
- Output ONLY the commit message

Types:
feat
fix
chore
docs
style
refactor
test
perf'

# validate repo
git rev-parse --git-dir >/dev/null 2>&1 || {
  echo "Not a git repository"
  exit 1
}

# set the commit stages in entire repository..
git add -A

# require staged files
git diff --cached --quiet && {
  echo "No staged changes"
  exit 1
}

MSG="${1:-}"

# generate commit message if none provided
if [ -z "$MSG" ]; then
  DIFF=$(git diff --cached)
  BRANCH=$(git branch --show-current)

  while true; do
    MSG=$(printf "%s" "$DIFF" | opencode run "$PROMPT

Current branch:
$BRANCH")

    echo
    echo "Generated:"
    echo "$MSG"
    echo

    read -rp "[Enter]=use | r=regen | e=edit | q=quit: " ACTION

    case "${ACTION,,}" in
    "")
      break
      ;;
    r)
      continue
      ;;
    e)
      read -rp "Commit message: " MSG
      break
      ;;
    q)
      exit 0
      ;;
    esac
  done
fi

BRANCH=$(git branch --show-current)
BASE=$(gh repo view --json defaultBranchRef --jq .defaultBranchRef.name)

echo
echo "Committing:"
echo "$MSG"
echo

git commit -m "$MSG"

if [[ "$BRANCH" == "main" || "$BRANCH" == "master" ]]; then
  echo "Pushing to $BRANCH..."
  git push origin "$BRANCH"
  exit 0
fi

git push origin "$BRANCH"

gh pr create \
  --base "$BASE" \
  --head "$BRANCH" \
  --title "$MSG" \
  --body "$MSG"

read -rp "Merge PR? [Y/n]: " MERGE

if [[ -z "$MERGE" || "$MERGE" =~ ^[Yy]$ ]]; then
  gh pr merge --squash --delete-branch
fi
