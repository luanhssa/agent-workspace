---
name: sync
description: Brings the repo map of an agent-workspace up to date after repos are cloned or removed - maps the new ones into .claude/context/repos.md, the CLAUDE.md map and interactions.md, and flags the ones that are gone. Use when the user says "I cloned a new repo", "update the workspace context", "sync the workspace", runs /agent-workspace:sync, or after the session-start note says repos are missing from the map. With "refresh" or "full", it also re-checks the repos already mapped.
---

# Sync the repo map

The map is the user's file: they edit it by hand and it holds things no script can infer. Add to it and propose changes; never rewrite a section on your own.

## 1. See what changed

Run:

```bash
bash "${CLAUDE_PLUGIN_ROOT}/scripts/status.sh"
```

It lists the main repos that are `new` (cloned, not in `.claude/context/repos.md`), `missing` (in the map, no clone anymore) and `mapped`. If it says there is no map yet, use `/agent-workspace:init` instead.

If nothing is new or missing and the user didn't ask for a refresh, say so in one line and stop.

## 2. Map the new repos

Read `${CLAUDE_PLUGIN_ROOT}/reference/repo-mapping.md` and apply it to the `new` repos only. Write in the format the map already uses (sections or a table, the same language, the same columns); the template format is only for an empty map. Also look for connections between each new repo and the ones already mapped, in both directions.

## 3. Flag the missing ones

For each `missing` repo, don't delete anything. Ask once, for all of them: remove its entry, or keep it marked as not cloned (for a repo the user clones only now and then).

## 4. Refresh, only when asked

When the user asked for a refresh, check each mapped repo for drift against what the mapping reads (default branch, manifest, check command, the repo's own rules files). Show the differences as a short list and change only what the user accepts.

## 5. Close

Show what was added, what is still `TODO`, and the decisions you are waiting for. If a new repo needs a setup step in every worktree, offer a `.claude/wt-hooks/<repo>`.
