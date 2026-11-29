# Decisions that belong to the user

The repos in this workspace carry rules that look odd out of context and are right. Don't change any of them on your own.

## What counts

- Values, limits, percentages and deadlines.
- Who can do what: roles, eligibility, audience.
- Order and conditions of a flow: when something happens, is reversed or is blocked.
- Text the end user sees, and names of tracking events.
- A contract (API, event, file format) that another repo consumes.
- In notes and docs: what a note claims, its conclusions, and how the content is organized.
- Current behavior that "looks like a bug" but is outside the task.

## What to do

1. Found something that looks wrong and is outside the request: don't fix it. Say what you saw, where (file and line) and why it looks wrong, then carry on with the task.
2. The task is ambiguous on one of these points: ask once, with the options and your recommendation first.
3. A test fails because the rule "should" be different: don't change the rule or the test to make it pass. Stop and show the failure.
4. A technical choice with no effect for the end user (a variable name, internal structure, one of two equivalent implementations): decide and move on.

When unsure whether something is the user's decision or a technical one, treat it as the user's.
