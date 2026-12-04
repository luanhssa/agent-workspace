# Local mocks

Mocks for building and checking a front end or app before the backend is ready. They live in `_mocks/` (local to the workspace, outside every repo); this index is the part you can version.

Before creating a mock, check whether one listed here can be extended. Read the mock's `README.md` and the consuming repo's `README.md` before running it.

## Layout and rules

`_mocks/<consuming repo>/<mock>/`, with one `README.md` per mock (what it mimics, how to run, scenarios, limits) and one per consuming repo (how to point the repo at a mock). The full rules are in `_mocks/README.md`. The main ones:

- Reproduce the backend rules that matter to the screen, including the real error messages, and cite where they came from.
- No secrets inside a mock; read them from the consuming repo's env at run time.
- Local changes in the consumer to point it at a mock are never committed (prefer an environment variable; if code must change, mark it `MOCK-LOCAL`).
- When you create or change a mock, update the table below.

## Existing mocks

| Mock | Consumer | Mimics | Origin |
|---|---|---|---|
<!--
| `_mocks/web/orders-v2/` | `web` (`/orders`) | `/v2/orders` of `api`, with status rules and the real validation errors | PROJ-123 |
-->
