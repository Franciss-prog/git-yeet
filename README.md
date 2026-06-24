#  git-yeet — Commit, Push & PR in One Shot
Because typing `git add . && git commit && git push && gh pr create` every time is a crime against humanity.

---

## What It Does

`git-yeet` is a tiny Bash script that automates your entire Git workflow:

1. **Stages all changes** (`git add -A`)
2. **Generates a commit message** using AI (via `opencode`) — or uses yours if you provide one
3. **Commits** with your message
4. **Pushes** to the current branch
5. **Creates a Pull Request** via GitHub CLI — if you're not on `main`/`master`
6. **Asks if you want to merge** the PR right then and there (squash + branch delete included)

If you _are_ on `main` or `master`, it just pushes directly. No PR, no fuss.

---

## What's New — AI Commit Messages 

Skip writing commit messages entirely. When you run `git-yeet` without a message, it:

1. Diffs your staged changes
2. Sends the diff to `opencode` with a conventional commit prompt
3. Shows you the generated message
4. Lets you **accept**, **regenerate**, **edit**, or **quit**

```
Generated:
feat(auth): add dark mode toggle to user settings

[Enter]=use | r=regen | e=edit | q=quit:
```

Commit messages follow the [Conventional Commits](https://www.conventionalcommits.org/) format — `type(scope): summary` — and are always lowercase, present-tense, and under 72 characters.

---

## Requirements

- **Git** — obviously
- **[GitHub CLI (`gh`)](https://cli.github.com/)** — for PR creation and merging
- **[opencode](https://opencode.ai/)** — for AI-generated commit messages
- A GitHub repo with a remote named `origin`
- `gh` authenticated (`gh auth login`)

---

## Setup

### 1. Clone or copy the script

```bash
curl -o git-yeet https://raw.githubusercontent.com/your-username/your-repo/main/git-yeet.sh
```

Or copy the script content into a new file:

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

### 5. Install opencode (for AI commit messages)

Follow the [opencode installation guide](https://opencode.ai/) and make sure it's available in your PATH.

---

## Usage

```bash
# Let AI generate the commit message
git-yeet

# Provide your own commit message (skips AI generation)
git-yeet "your commit message here"
```

### AI-generated message flow

```
$ git-yeet

Generated:
feat(ui): add dark mode toggle to settings panel

[Enter]=use | r=regen | e=edit | q=quit:
```

- Press **Enter** → uses the generated message
- Press **r** → regenerates a new message from the same diff
- Press **e** → prompts you to type your own message
- Press **q** → exits without committing

### On a feature branch

```
$ git-yeet "feat: add dark mode toggle"
Committing:
feat: add dark mode toggle

[main abc1234] feat: add dark mode toggle
Pushing to origin feat/dark-mode...
Creating PR...
✓ Created pull request #42
Merge PR? [Y/n]:
```

- Press **Enter** or **Y** → squash merges the PR and deletes the branch
- Press **N** → leaves the PR open for review

### On `main` or `master`

```
$ git-yeet "chore: update dependencies"
Committing:
chore: update dependencies

[main def5678] chore: update dependencies
Pushing to origin main...
```

Pushes directly, no PR created.

---

## Behavior Summary

| Branch          | Behavior                                                        |
| --------------- | --------------------------------------------------------------- |
| `main`/`master` | Stage → Commit → Push (direct, no PR)                          |
| Any other       | Stage → Commit → Push → Create PR → Optional squash merge      |

| Commit message  | Behavior                                                        |
| --------------- | --------------------------------------------------------------- |
| Not provided    | AI generates one from the diff; you review before committing    |
| Provided        | Used as-is, AI generation is skipped                            |

---

## Tips

- The PR title and body are both set to your commit message. Keep it descriptive!
- Squash merge keeps your `main` history clean 
- Branch is auto-deleted after merge
- AI messages use Conventional Commits types: `feat`, `fix`, `chore`, `docs`, `style`, `refactor`, `test`, `perf`
- Hit **r** as many times as you want — each regen re-reads the same diff

---

## License

Do whatever you want with it. It's a bash script. Live your life.
