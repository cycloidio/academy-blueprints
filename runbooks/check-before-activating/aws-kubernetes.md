The tester's first step is a tour of what was set up, and it asks them to change nothing. Check that it is all there
before the workspace is activated in the Academy (the Academy runbook's step 5):

- **Teams**: `Engineering`, with `Platform Team` and `Development Team` under it; neither has a promotion policy of
  its own, and their Overview marks every Environment "No limit set".
- **Runner** online, and a run of `Academy hello` into `dev` succeeded; **Kubernetes** and **AWS** plugins enabled.
- **Catalog**: the three sources **Synced**; the three Blueprints published; Academy cluster owned by `Platform Team`
  and Academy App (Kubernetes) owned by `Development Team`, each open to its **Owner team** only.
- **Environments**: `dev`, `prod` and `previews`, stewarded by `Platform Team`, with their assignments; `previews`
  with its expiry of 3 and 7 days.
- **Promotion policy**: Development, then Production, enforced.

Left as the preparation leaves them, until it is decided otherwise: the person who prepared the workspace is a member
of `Platform Team` and, by name, Owner of the three Environments; the Resource made by the run of `Academy hello` is
in `dev`.

Walked task by task on 2026-12-17, except the run of `Academy hello`.
