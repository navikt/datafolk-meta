---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

Implement the work described by the user in the spec or tickets.

The spec or tickets can be given in the chat, as a file, or as a GitHub issue in the repo the work belongs to. If the user passes an issue reference, read it and state its title before starting. If the reference is ambiguous, ask.

The code lives in the repos checked out underneath datafolk-meta. Each one is its own git repository. If it is unclear which repo the work belongs to, ask.

Call the Skill tool with "tdd" where possible, at pre-agreed seams. List the seams in a chat message, each with the tests planned there, and end the turn: the user's reply confirms them before the first test.

Use the repo's own commands for linting, type checking and tests (look in `justfile`, `pyproject.toml` and the CI workflows). Run single test files regularly, and the full test suite once at the end.

Once done, review the diff for bugs and for breaches of the conventions already used in the repo. Fix what you find; to leave something in place, ask the user first.

Commit your work to the current branch of the repo by calling the Skill tool with "gitmoji-commit".
