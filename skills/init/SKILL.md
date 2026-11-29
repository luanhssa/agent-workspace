---
name: init
description: Sets up an agent-workspace in a folder of independent repositories (code, notes, docs) - creates _worktrees, _drafts, _lab and _external, the .claude/agent-workspace.json marker, a root CLAUDE.md index and .claude/context and .claude/rules files, then fills the repo map from the clones already there. Use when the user asks to "set up the workspace", "init agent-workspace", "turn this folder into a workspace", or runs /agent-workspace:init. Safe to run again on an existing workspace; it never overwrites files.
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

## 3. Fill the repo map

For each main repo the script listed, read only what is cheap and telling:

- `README`, `CLAUDE.md` or `AGENTS.md`, and the manifest at the root (`package.json`, `go.mod`, `pyproject.toml`, `pubspec.yaml`, and so on). A repo with no manifest and mostly Markdown is a notes or docs repo: say so, and don't invent a build or check for it.
- The default branch: `git -C <repo> symbolic-ref --short refs/remotes/origin/HEAD`, without the `origin/` prefix.
- The branch pattern: a documented rule first (the repo's `CONTRIBUTING`, `CLAUDE.md`, commit or branch lint config). Otherwise look at `git -C <repo> branch -r`: call it "Observed" only when at least five branches share the same shape; with fewer, leave a TODO.
- The check before push and the install step: from the docs, the scripts in the manifest, the `Makefile`, and the lockfile (`pnpm-lock.yaml` means `pnpm install`, `yarn.lock` means `yarn install`, and so on).
- Connections to the other repos: search the source (not `node_modules`, `vendor` or build output) for the other repos' names, their hostnames and ports, and shared contract files. A URL counts as evidence only when it names the other repo or matches something you saw in it (its port, its route prefix); a shared description in two READMEs does not.

Then write:

- the title line of the root `CLAUDE.md`, from what the repos have in common; if nothing obvious, ask;
- one line per repo in the `## Map` of the root `CLAUDE.md`;
- one section per repo in `.claude/context/repos.md`, following the commented example there;
- in `.claude/context/interactions.md`, only the connections you found evidence of, citing the file and line. Don't guess.

If a file was `kept` (it already existed), don't rewrite it: show what you would add and ask.

Ask the user in one message about what you could not tell: what a repo is for, the branch pattern, the check before pushing, a connection you suspect but could not prove. If they can't answer now, leave a `<!-- TODO -->` rather than inventing it.

When a repo needs a setup step in every new worktree (installing dependencies, copying a gitignored env file), offer to write it as an executable `.claude/wt-hooks/<repo>`: `wt` runs it inside each new worktree with the worktree path, the repo and the branch as arguments.

## 4. Point the desktop app at the worktrees

You usually can't tell which client the user is on (tools named `mcp__ccd_*` mean the desktop app), so say it as a conditional: if they use the Claude desktop app, they should set **Settings → Claude Code → Worktree location** to `<root>/_worktrees`, so the app's worktrees and `wt` share the same layout. You can't change this setting yourself.

## 5. Close

Say in two or three lines what was created, what is still `TODO`, and that `wt new <task> <repo> <branch>` creates the first task worktree.
