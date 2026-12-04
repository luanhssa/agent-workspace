# _mocks

Local backend mocks for building and checking a front end or app before the backend is ready: a new route that hasn't shipped, a streaming contract that doesn't exist yet, an error scenario that is hard to trigger.

This folder belongs to the workspace, outside every repo. The index of what lives here is `.claude/context/mocks.md`.

## Layout

```
_mocks/
  <consuming repo>/
    README.md            # how to run this repo against a mock (applies to all its mocks)
    <shared helpers>     # optional: scripts several of its mocks use
    <mock>/              # one mock per contract or feature
      README.md          # required: what it mimics, how to run, scenarios, limits
      server.*           # the server
      ...                # supporting scripts
```

The first-level folder is the repo that **consumes** the mock (the front end or app), not the backend it mimics.

## Rules

- Every mock has a `README.md` with: what it mimics (service and routes), the command to start it, how to point the consumer at it, the scenarios it offers and what it doesn't cover.
- Reproduce the backend rules that matter to the screen (statuses, validations, the real error messages). Cite the backend file they came from.
- No secrets inside a mock. When one needs a secret, read it from the consuming repo's env file at run time.
- Local changes in the consuming repo to point it at a mock (a URL, a flag) are never committed. Prefer an environment variable; if code must change, mark the line with `MOCK-LOCAL` and keep a script that reverts it.
- Screenshots and other evidence made with a mock go to `_drafts/`, not here.
- When you create or change a mock, update the index in `.claude/context/mocks.md`.
