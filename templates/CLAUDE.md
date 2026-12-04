# Workspace <!-- name: what this workspace is for, in one line -->

This folder gathers independent clones of repositories (code, notes, docs). It is not a git repository.
Each repo has its own rules (`CLAUDE.md` / `AGENTS.md`), which win over this file when they conflict.

## Map

<!-- One line per main repo: `name`: what it is, and who it talks to. Keep it short; details go in .claude/context/repos.md. -->

Folders starting with `_` are not main clones: `_worktrees/` (task worktrees, at `<repo>/<task>`), `_drafts/` (loose files), `_lab/` (experiments), `_external/` (third-party code), `_mocks/` (local backend mocks, at `<consuming repo>/<mock>`).

## Read what the task needs before acting

Paths are relative to this folder. Read only what the task needs.

- Details of a repo (purpose, stack, commands, branch pattern): `.claude/context/repos.md`
- A task that crosses repos or mentions another service: `.claude/context/interactions.md`
- Run or check a front end/app without the backend ready, or create a mock: `.claude/context/mocks.md`
<!-- Add one line per flow or topic you document in .claude/context/: "<when>: <path>". -->

## Golden rules

1. Never change a decision that belongs to the user (see `.claude/rules/decisions.md`). Point out what you saw and wait.
2. All work happens in a worktree at `_worktrees/<repo>/<task>`, created with `awt new`. The main clone in `<repo>/` stays on its default branch, for reading and for creating worktrees.
3. Every task has a branch that follows the pattern of the repo it happens in.
4. Small pull requests, stacked when a change has several steps. In a task that crosses repos, the provider goes before the consumer.
5. Run the repo's deterministic check before pushing. Don't use the model for what a command can do.
6. A task that touches more than one repo is planned as one delivery per repo, in a defined order.
7. One task per session. When a request uses nothing this session has done, found or decided, hand it to a new session (skill `agent-workspace:switch-task`).
