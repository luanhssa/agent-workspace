---
name: worktrees
description: How to create, move, list and remove task worktrees in an agent-workspace with the `awt` command (`<root>/_worktrees/<repo>/<task>`). Use before starting any change in a repo of the workspace, when the user asks for a worktree or a branch for a task, when a task spans several repos, or before cleaning up worktrees.
---

# Worktrees

All work happens in a git worktree, never in the main clone. That lets several sessions work in parallel without stepping on each other.

The command is `awt`. On macOS and Linux `wt` is the same command. On Windows, `wt` is Windows Terminal (it comes first on PATH in PowerShell and in Git Bash) and opens a terminal window instead of creating a worktree, so always call `awt` there. If a workspace's `CLAUDE.md` says `wt new`, read it as `awt new`.

## Where

```
<root>/_worktrees/<repo>/<task>
```

- `<root>`: the folder with `.claude/agent-workspace.json`. `awt root` prints it.
- `<repo>`: the exact name of the repo folder in `<root>`.
- `<task>`: the ticket key when there is one (`PROJ-123`), otherwise a short slug (`login-form`). For worktrees the desktop app created, the name it generated.
- A task that crosses repos has one worktree per repo, with the same task name (`_worktrees/api/PROJ-123`, `_worktrees/web/PROJ-123`). To work on both in one session, open the session at `<root>`.

It is the same layout the Claude desktop app uses when its **Worktree location** setting points to `<root>/_worktrees`.

## Create

```bash
awt new [--no-hook] <task> <repo> <branch> [base]
```

- `<branch>` follows the repo's pattern (`.claude/context/repos.md`, or the repo's own rules). Without a ticket key, use only the slug; never invent a key.
- An existing branch (local or on origin) is reused. A new branch starts from `origin/<default branch>`. Pass `[base]` only to start from another branch, as in a stack of pull requests.
- If `<root>/.claude/wt-hooks/<repo>` exists and is executable, `awt` runs it inside the new worktree with `<worktree path> <repo> <branch> <main repo path>` (to copy local `.env*` files or install dependencies). Pass `--no-hook` to skip it. Otherwise, check `repos.md` for the install step.

## Main clone

`<root>/<repo>` stays on its default branch and clean. It is for reading code and creating worktrees. If you find a main clone on another branch or with local changes, don't touch it: tell the user.

## Desktop app worktrees

- The branch is born as `claude/<name>`. Rename it to the repo's pattern before the first push (`git branch -m <new>`).
- The app removes the worktree some time after the session is archived. No need to clean it by hand.
- Don't move or remove a worktree whose session is still open in the app: the session loses its folder.

## List

`awt ls` lists the worktrees of every repo, with branch, changed files and unpushed commits. `awt ls <repo>` filters by repo, `awt ls <task>` by task. Worktrees outside `_worktrees/` show as `[outside _worktrees]`.

## Move

```bash
awt mv <current-path> <task>
```

- A worktree on a detached HEAD that sits at the tip of the PR branch: reattach with `git switch <branch>` before moving, so the next commits land on the branch.
- After moving, reinstall dependencies: some tools (pnpm, virtualenvs) store absolute paths.

## Remove

Only with the user's agreement:

```bash
awt rm <task>          # the task's worktree in every repo
awt rm <task> <repo>   # in one repo only
```

`awt rm` refuses everything if any worktree has local changes or unpushed commits, and never deletes the branch. Never use `--force` or delete the folder with `rm` unless the user asks.

## Cleanup, checks and health

- `awt gc [repo]`: dry-run report of clean worktrees already merged into the repo's default branch. Run `awt gc --apply [repo]` (with the user's agreement) to remove only those merged worktrees; branches are never deleted.
- `awt check [repo|path]`: runs `<root>/.claude/wt-checks/<repo>` inside the current worktree (or given path/repo) as a single deterministic lint/test entrypoint.
- `awt doctor`: checks main clone cleanliness/default branch, broken symlinks, cross-agent files (`AGENTS.md`, `.agents/rules`, `.rgignore`), repo map sync, and stale worktrees.
