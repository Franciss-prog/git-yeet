# 🚀 git-yeet — Commit, Push & PR in One Shot

Because typing `git add . && git commit && git push && gh pr create` every time is a crime against humanity.

---

## What It Does

`git-yeet` (or whatever you name it) is a tiny Bash script that automates your entire Git workflow:

1. **Stages all changes** (`git add .`)
2. **Commits** with your message
3. **Pushes** to the current branch
4. **Creates a Pull Request** via GitHub CLI — if you're not on `main`/`master`
5. **Asks if you want to merge** the PR right then and there (squash + branch delete included)

If you _are_ on `main` or `master`, it just pushes directly. No PR, no fuss.

---

## Requirements

- **Git** — obviously
- **[GitHub CLI (`gh`)](https://cli.github.com/)** — for PR creation and merging
- A GitHub repo with a remote named `origin`
- `gh` authenticated (`gh auth login`)

---

## Setup

### 1. Clone or copy the script

```bash
curl -o git-yeet https://raw.githubusercontent.com/your-username/your-repo/main/git-yeet.sh
```

Or just copy the script content into a new file:

```bash
nano ~/bin/git-yeet
# paste the script, save and exit
```

### 2. Make it executable

```bash
chmod +x ~/bin/git-yeet
```

### 3. Add it to your PATH (if not already)

```bash
export PATH="$HOME/bin:$PATH"
# Add the above line to your ~/.bashrc or ~/.zshrc to make it permanent
```

### 4. Authenticate GitHub CLI (if you haven't)

```bash
gh auth login
```

---

## Usage

```bash
git-yeet "your commit message here"
```

### On a feature branch

```
$ git-yeet "feat: add dark mode toggle"

[main abc1234] feat: add dark mode toggle
Pushing to origin feat/dark-mode...
Creating PR...
✓ Created pull request #42

Do you want to merge the PR? [Y/n]:
```

- Press **Enter** or **Y** → squash merges the PR and deletes the branch
- Press **N** → leaves the PR open for review

### On `main` or `master`

```
$ git-yeet "chore: update dependencies"

[main def5678] chore: update dependencies
push the changes to origin main
```

Pushes directly, no PR created.

---

## Behavior Summary

| Branch          | Behavior                                   |
| --------------- | ------------------------------------------ |
| `main`/`master` | Commit → Push (direct, no PR)              |
| Any other       | Commit → Push → Create PR → Optional merge |

---

## Tips

- The PR title and body are both set to your commit message. Keep it descriptive!
- Squash merge keeps your `main` history clean 🧹
- Branch is auto-deleted after merge

---

## License

Do whatever you want with it. It's a bash script. Live your life.
