#!/bin/bash
MSG="$1"

# validate the commit message
[ -z "$MSG" ] && {
  echo "Commit message required"
  exit 1
}

# set the branch to current branch
BRANCH=$(git branch --show-current)
BASE=$(gh repo view --json defaultBranchRef --jq .defaultBranchRef.name)

# get the user of the repo
# commit first
git add .
git commit -m "$MSG" || exit 1

# validate if the current branch is master or main
if [ "$BRANCH" == "master" ] || [ "$BRANCH" == "main" ]; then
  # automatically push the changes
  echo "push the changes to origin $BRANCH"
  git push origin "$BRANCH"
  exit 0
fi

# push the changes to origin
git push origin "$BRANCH"

# create PR
gh pr create \
  --base "$BASE" \
  --head "$BRANCH" \
  --title "$MSG" \
  --body "$MSG"

# Ask user to merge PR
read -rp "Do you want to merge the PR? [Y/n]: " MERGE_PR

if [[ -z "$MERGE_PR" || "$MERGE_PR" =~ ^[Yy]$ ]]; then
  gh pr merge --squash --delete-branch
else
  echo "Skipping Merging PR"
  exit 0
fi
