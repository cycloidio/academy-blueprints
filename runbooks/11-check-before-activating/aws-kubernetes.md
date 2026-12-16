---
id: check-before-activating
title: Check before activating
applies_to: { cloud: aws, stack: kubernetes }
when: always
---


# Check before activating

The tester's first step is a tour of what was set up, and it asks them to change nothing. Check that it is all there
before the workspace is activated in the Academy (the Academy runbook's step 5):

- **Teams**: `Engineering`, with `Platform Team` and `Development Team` under it.
- **Runner** online; **Kubernetes** and **AWS** plugins enabled.
- **Catalog**: the three sources **Synced**; Academy cluster owned by `Platform Team` and Academy App (Kubernetes)
  owned by `Development Team`, each with a published version.
- **Environments**: `dev`, `prod` and the preview Environment, with their assignments and eligibility.
- **Promotion policy**: Development, then Production, enforced.
- **A tester alone** is **Team lead** of `Development Team`, or it is noted as still to do.
