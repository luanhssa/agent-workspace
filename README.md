# agent-workspace

A [Claude Code](https://claude.com/claude-code) plugin that turns a folder of independent repositories into a workspace an agent can find its way around.

The repositories can be anything you version with git: services that call each other, a notes vault, docs, data pipelines. What they share is a folder, and what an agent needs to work across them is the same every time:

- **one index** at the root (`CLAUDE.md`) that says what each repo is, who talks to whom, and where to read more, so a session reads only what the task needs;
- **task worktrees** in a predictable place (`_worktrees/<repo>/<task>`), so several sessions work in parallel and the main clones stay clean;
- **scratch folders** that are clearly not repos (`_drafts`, `_lab`, `_external`, and `_mocks` for local backend mocks);
- **a few working rules**: decisions that belong to you stay with you, one task per session, small stacked pull requests, the provider ships before the consumer.

The plugin brings the engine (the `awt` command, the skills, the templates). What you know about your own repos stays in your workspace, in files you own and edit.

## Install

In Claude Code:

```
/plugin marketplace add luanhssa/agent-workspace
/plugin install agent-workspace@agent-workspace
```

Or from a terminal:

```bash
claude plugin marketplace add luanhssa/agent-workspace
claude plugin install agent-workspace@agent-workspace
```

## Set up a workspace

Open Claude Code in the folder that holds your clones (say `~/dev`) and run:

```
/agent-workspace:init
```

It creates the layout below, then reads each repo (README, manifest, default branch, branch names) to fill the map, and asks you about what it could not tell. It never overwrites a file. After you clone a new repo, run `/agent-workspace:sync`; a new session will also remind you.

```
~/dev/
  CLAUDE.md                         # the index: map, where to read, golden rules
  AGENTS.md -> CLAUDE.md            # cross-agent index symlink (Antigravity, Codex, etc.)
  .rgignore                         # keeps root searches focused on main clones
  .agents/
    rules -> ../.claude/rules       # cross-agent rules symlink
  .claude/
    agent-workspace.json            # marks the root (awt looks for it)
    context/repos.md                # one section per repo: purpose, stack, branch pattern, check
    context/interactions.md         # who calls or reads whom
    context/mocks.md                # index of the local mocks in _mocks/
    rules/decisions.md              # loaded in every session: what not to change on your own
    wt-hooks/<repo>                 # optional: runs in every new worktree of <repo>
    wt-checks/<repo>                # optional: deterministic check run by `awt check`
  _worktrees/<repo>/<task>/         # task worktrees
  _drafts/  _lab/  _external/       # not repos
  _mocks/<consuming repo>/<mock>/   # local backend mocks (convention in _mocks/README.md)
  api/  web/  notes/  ...           # your main clones, always on their default branch
```

If you use the Claude desktop app, set **Settings → Claude Code → Worktree location** to `~/dev/_worktrees`. The app's worktrees then land in the same place as the ones `awt` creates.

## What's inside

| Piece | What it does |
|---|---|
| `awt` | `awt new [--no-hook] <task> <repo> <branch> [base]`, `awt ls`, `awt mv`, `awt rm`, `awt gc [--apply]`, `awt check`, `awt doctor`. On the agent's PATH while the plugin is enabled. Refuses to remove anything with uncommitted or unpushed work. |
| `/agent-workspace:init` | Lays out the workspace and fills the repo map. |
| `/agent-workspace:sync` | After you clone or remove repos: maps the new ones, flags the ones that are gone, and with "refresh" re-checks the rest. Never rewrites what you wrote by hand. |
| Session-start note | When a session opens inside a workspace, a quick script compares the clones with `repos.md`. If something is new or gone, the agent gets one line and offers `/agent-workspace:sync`; otherwise it stays silent. |
| `agent-workspace:worktrees` | When and how to create, move and remove worktrees. Loaded when a task needs it. |
| `agent-workspace:pr-stack` | Small stacked pull requests in one repo, and their order across repos. |
| `agent-workspace:switch-task` | Hands an unrelated request to a new session with a short briefing, instead of piling tasks into one context. |

The guides are skills, not files copied into your workspace, so they improve when the plugin updates. Your index, repo map and rules are files you own; the plugin never touches them after `init`.

## Using `awt` outside Claude Code

`awt` and `wt` are the same command. On Windows, `wt` is Windows Terminal, which comes first on PATH, so use `awt` there: `bin/awt.cmd` runs it from PowerShell or cmd with Git Bash (set `AGENT_WORKSPACE_BASH` to pick another bash).

`bin/wt` is a plain bash script. To use it in your own terminal, link it somewhere on your PATH:

```bash
ln -s "$(pwd)/bin/wt" ~/.local/bin/awt
```

It finds the workspace root by walking up from the current directory to the first folder with `.claude/agent-workspace.json`, or uses `$AGENT_WORKSPACE_ROOT`.

## Develop

```bash
claude plugin validate .
claude --plugin-dir .
```

## License

MIT
