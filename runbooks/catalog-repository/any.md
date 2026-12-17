This task and the two that follow publish the Academy's catalog before the workspace is activated (decision
2026-12-16): the tester publishes nothing at the start, and connects only their service's repository.

Repositories → Add → Git over HTTPS:

- **Repository URL**: `https://github.com/cycloidio/academy-blueprints`. **Name** and **Username** stay empty.
- **Access token**: **New token**, then the shared read-only token (the Cycloid service account's GitHub token,
  "Public repositories (read-only)"). Type it only into this form, never into a file, a ticket or a message.
  Cycloid requires a token even for a public repository, and GitHub refuses a placeholder.
- **Stewarding team**: `Platform Team`.

Cycloid saves the token as the workspace's token for `github.com`: another repository of that host added this way
is offered the same token.

The repository is the same whatever the tester's Git provider: it is Cycloid's, not theirs.

Check: **Repositories** lists `cycloidio/academy-blueprints`. It reads **Not checked** until its first scan, in the
next task, then **Reachable**.
