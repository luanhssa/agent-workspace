---
name: pr-stack
description: How to split work into small, stacked pull requests inside one repo and order pull requests across repos in an agent-workspace. Use before opening a pull request, when a change has several steps, when a task crosses repos, or when the user asks how to split or order PRs.
---

# Small, stacked pull requests

A stack is a sequence of pull requests (PRs) where each one starts from the previous one's branch instead of all starting from the base branch. The reviewer reads one change at a time.

Opening a PR is an outward-facing action: only open, push or merge when the user asks. The repo's own PR rules always apply.

## Size

- One PR per step of the plan, with a single reason to exist.
- Keep mechanical changes (rename, move, format) apart from changes in behavior.
- If the description needs "and also", it is probably two PRs.

## Inside one repo

Each branch of the stack follows the repo's branch pattern and lives in the task's worktree. Create the next branch on top of the current one and open its PR against the previous branch:

```bash
git switch -c <next-branch>
# ...commits for the next step...
gh pr create --base <previous-branch>
```

If the `gh stack` extension (`github/gh-stack`) is installed, prefer it: `gh stack init`, `gh stack add <branch>`, `gh stack submit`, `gh stack sync`. Check `gh stack --help` first, since it changes often.

## Across repos

There is no real stack across repositories. For a task that crosses repos:

1. Merge order follows the direction of the calls: the provider before the consumer. See `.claude/context/interactions.md`.
2. Each PR lists the others in its description, with the order and the state of each.
3. The consumer is merged only after the provider is live in the environment where it will be tested.

## Before pushing

Run the repo's check command (`.claude/context/repos.md`, or the repo's `README` / `CLAUDE.md`) and push only when it passes. Send long output to a file, not to the conversation.

## Description

Use the repo's template (`.github/pull_request_template*`) and the language the repo asks for. When the repo squashes on merge, the PR title follows its commit convention.
