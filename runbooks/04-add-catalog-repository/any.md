---
id: add-catalog-repository
title: Add the catalog repository
applies_to: {}
when: always
---


# Add the catalog repository

This task and the two that follow publish the Academy's catalog before the workspace is activated (decision
2026-12-16): the tester publishes nothing at the start, and connects only their service's repository.

Repositories → Add → Git over HTTPS: `https://github.com/cycloidio/academy-blueprints`, with the shared read-only token
(the Cycloid service account's GitHub token, "Public repositories (read-only)"). Type the token only into this form,
never into a file, a ticket or a message. Cycloid requires a token even for a public repository, and GitHub refuses a
placeholder (T17).

The repository is the same whatever the tester's Git provider: it is Cycloid's, not theirs.

Check: **Repositories** lists `cycloidio/academy-blueprints`.
