---
name: init
description: Sets up an agent-workspace in a folder of independent repositories (code, notes, docs) - creates _worktrees, _drafts, _lab and _external, the .claude/agent-workspace.json marker, a root CLAUDE.md index and .claude/context and .claude/rules files, then fills the repo map from the clones already there. Use when the user asks to "set up the workspace", "init agent-workspace", "turn this folder into a workspace", or runs /agent-workspace:init. Safe to run again on an existing workspace; it never overwrites files.
---

# Set up an agent-workspace

The goal is a folder where any session finds, in one place, what each repo is, how they connect and how work is done here. The layout and the files are created by a script; your part is the conversation and the repo map.

## 1. Pick the root

The root is the folder that holds the clones, usually the current directory. If the current directory is itself a git repo, it is probably one repo inside a workspace, not the root: ask which folder is the root. Confirm the root with the user in one line before writing anything.

## 2. Lay it out

Run:

```bash
bash "${CLAUDE_PLUGIN_ROOT}/scripts/init.sh" "<root>"
```

It creates the folders and the marker, copies the templates and lists the main repos it found. It never overwrites a file: anything already there is reported as `kept`. Show the user the `created` lines, in short.

## 3. Fill the repo map

For each main repo the script listed, read only what is cheap and telling: `README`, `CLAUDE.md` or `AGENTS.md`, and the manifest at the root (`package.json`, `go.mod`, `pyproject.toml`, `pubspec.yaml`, and so on). Get the default branch with `git -C <repo> symbolic-ref --short refs/remotes/origin/HEAD`. For the branch pattern, look for a documented rule first; otherwise infer it from `git -C <repo> branch -r` and mark it "Observed".

Then write:

- one section per repo in `.claude/context/repos.md`, following the commented example there;
- one line per repo in the `## Map` of the root `CLAUDE.md`;
- in `.claude/context/interactions.md`, only the connections you saw evidence of (a URL, a client, a shared contract, a build that reads another repo). Don't guess.

If a file was `kept` (it already existed), don't rewrite it: show what you would add and ask.

Ask the user in one message about what you could not tell: what a repo is for, which check to run before pushing. Leave a `<!-- TODO -->` for anything still unknown rather than inventing it.

## 4. Point the desktop app at the worktrees

If the user uses the Claude desktop app, tell them to set **Settings → Claude Code → Worktree location** to `<root>/_worktrees`, so the app's worktrees and `wt` share the same layout. You can't change this setting yourself.

## 5. Close

Say in two or three lines what was created, what is still `TODO`, and that `wt new <task> <repo> <branch>` creates the first task worktree.
