# Mapping repos

Shared by `/agent-workspace:init` and `/agent-workspace:sync`. Apply it to the repos the calling skill names.

For each repo, read only what is cheap and telling:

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

When a repo needs a setup step in every new worktree (installing dependencies, copying a gitignored env file), offer to write it as an executable `.claude/wt-hooks/<repo>`: `awt` runs it inside each new worktree with the worktree path, the repo and the branch as arguments.
