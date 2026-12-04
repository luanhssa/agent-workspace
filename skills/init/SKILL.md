---
name: init
description: Sets up an agent-workspace in a folder of independent repositories (code, notes, docs) - creates _worktrees, _drafts, _lab, _external and _mocks, the .claude/agent-workspace.json marker, a root CLAUDE.md index, .claude/context and .claude/rules files and the _mocks/README.md convention, then fills the repo map from the clones already there. Use when the user asks to "set up the workspace", "init agent-workspace", "turn this folder into a workspace", or runs /agent-workspace:init. Safe to run again on an existing workspace; it never overwrites files.
---

# Set up an agent-workspace

The goal is a folder where any session finds, in one place, what each repo is, how they connect and how work is done here. The layout and the files are created by a script; your part is the conversation and the repo map.

## 1. Pick the root

The root is the folder that holds the clones, usually the current directory. If the current directory is itself a git repo, it is probably one repo inside a workspace, not the root: ask which folder is the root. Unless the user already named the root, confirm it in one line before writing anything.

## 2. Lay it out

Run:

```bash
bash "${CLAUDE_PLUGIN_ROOT}/scripts/init.sh" "<root>"
```

It creates the folders and the marker, copies the templates and lists the main repos it found. It never overwrites a file: anything already there is reported as `kept`. Show the user the `created` lines, in short.

The layout includes `_mocks/`, for local backend mocks a front end or app can run against before the backend is ready. The script writes `_mocks/README.md` with the convention (`_mocks/<consuming repo>/<mock>/`, a README per mock and per consuming repo, real backend rules and error messages, no secrets, local changes that point a repo at a mock are never committed) and an empty index at `.claude/context/mocks.md`. Whoever creates a mock later updates that index.

## 3. Fill the repo map

Read `${CLAUDE_PLUGIN_ROOT}/reference/repo-mapping.md` and apply it to every main repo the script listed.

## 4. Point the desktop app at the worktrees

You usually can't tell which client the user is on (tools named `mcp__ccd_*` mean the desktop app), so say it as a conditional: if they use the Claude desktop app, they should set **Settings → Claude Code → Worktree location** to `<root>/_worktrees`, so the app's worktrees and `awt` share the same layout. You can't change this setting yourself.

## 5. Close

Say in two or three lines what was created, what is still `TODO`, and that `awt new <task> <repo> <branch>` creates the first task worktree.
