---
name: switch-task
description: Hands a new task to another session when the user's request has nothing to do with what the current session has done (another repo, another ticket, another subject). Closes the state of the current task, writes a self-contained briefing and offers the new session (a card in the desktop app, /clear in the terminal). Use when the "one task per session" rule of the workspace CLAUDE.md points to a new task, or when the user says "switch topics", "open another session", "prepare the handoff". Don't use it for corrections, follow-ups or questions about the current work.
---

# Switch task

One task per session. Every request resends the whole session history, so starting a new task on top of another one pays for the old context at every step. This skill does not do the new task: it hands it to another session.

## 1. Confirm it is a new task

It is a new task when a fresh session would do the work just as well from the user's message alone, without anything this session did, found or decided.

Carry on here, without asking, when it is:

- a correction, follow-up or question about what this session did;
- "ok, do it", the next iteration, or acting on what this session investigated or suggested, even if it becomes another commit or PR;
- a commit, PR, test or review of the current work;
- something a few commands settle (a quick question, a read, a one-line edit);
- the first task of the session.

When unsure, it is a continuation. If the user already said to do it here, respect that and don't ask again in this session for the same task.

## 2. Close the current task

Say in one line how the current task stands: uncommitted changes, unpushed branch, open PR, pending step. Don't commit or push on your own.

## 3. Write the briefing

The new session doesn't see this conversation, so the briefing must stand on its own and stay short:

- the request, in the user's words;
- the repo (`<root>/<repo>`) and whether the work needs a worktree (golden rule 2 of the workspace `CLAUDE.md`);
- only what this session knows and the next one needs (a ticket, a file, a decision already made). If the list gets long, the task depends on this session: go back to step 1 and carry on here;
- what done looks like.

Don't paste files, logs or pieces of the conversation.

## 4. Offer the new session

- **Desktop app** (the `mcp__ccd_session__start_session` tool exists; if it is deferred, load it with `ToolSearch`): offer the session through the app (`initiation: "offer"`, `context: "fresh"`), following the app's system instructions for that call. The briefing from step 3 is the session's prompt. The card already asks "New session" or "Do it here", so don't repeat the question in text.
- **Terminal** (no such tool): say in one line that it is a new task and why. Suggest `/clear` and give the briefing in a `text` block, ready to paste. Ask whether they prefer to carry on here.

## 5. Wait for the answer

Don't read files or run commands for the new task before the answer. If the user chooses to do it here, do it here, without insisting.
