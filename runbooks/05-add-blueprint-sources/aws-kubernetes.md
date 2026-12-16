---
id: add-blueprint-sources
title: Add the Blueprint sources
applies_to: { cloud: aws, stack: kubernetes }
when: always
---


# Add the Blueprint sources

A Blueprint source is one repository, one branch and one folder, with one folder per Blueprint under it. The
repository groups its Blueprints by what the prospect chose, so this setup takes three sources on
`cycloidio/academy-blueprints`.

Settings → Catalog → Blueprints → **Add Blueprint source**, once per row: branch `master`, the **Root path** below,
the **Owner** team below, Auto-sync on, **no webhook** (Sync now and the daily check keep the drafts in step;
decision 2026-11-20).

| Root path | Owner team | What it brings |
|---|---|---|
| `blueprints/infra/aws-kubernetes` | `Platform Team` | Academy cluster: one AWS machine running K3s |
| `blueprints/app/kubernetes` | `Development Team` | Academy App (Kubernetes): the app, deployed with Helm |
| `blueprints/checks` | `Platform Team` | Academy hello: a test Blueprint for the runner, not for testers |

The branch and the folder of a source cannot be changed later: remove the source and add it again.

Then on each Blueprint: its row menu → **Edit Blueprint** → **Details** → **Ownership & access**:

| Blueprint | Owner team | Visibility | Who can deploy |
|---|---|---|---|
| Academy cluster | Platform Team | All teams in the tenant | Owner team |
| Academy App (Kubernetes) | Development Team | All teams in the tenant | Owner team |
| Academy hello | Platform Team | All teams in the tenant | Whole workspace |

These are the values of Olivier's workspace, read on 2026-12-10 (T50, T53), when one source on the repository's root
brought the three Blueprints and the owner team was set by hand on each.

**Not walked with this layout** (decision 2026-12-16): a source on a folder below the root, and whether the source's
owner team gives each Blueprint the right owner at import. Check the owner on each Blueprint the first time.

Check: each source shows **Synced**, with no error; the catalog lists the three Blueprints.

Later changes, as Cycloid's documentation gives them: a folder added under a source's root shows as "New, not
imported" until someone clicks **Import**; a folder removed from Git leaves its Blueprint in the catalog (seen: T50),
where it is archived by hand, since a Blueprint has no delete (T51).
