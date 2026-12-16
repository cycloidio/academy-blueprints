---
id: environment-rights
title: Give the rights on the Environments
applies_to: {}
when: always
---


# Give the rights on the Environments

Two acts for each team on each Environment (T30, T67):

- the deploy right: the Environment's **Access** tab → **Who can deploy here** → **Add assignment** → Team, then a
  role;
- the eligibility: on the team's page (**Environment eligibility**). With the assignment alone, the Access tab marks
  the team **Not eligible**.

| Environment | `Platform Team` | `Development Team` | Eligible |
|---|---|---|---|
| `dev` | Deployer | Owner | both teams |
| `prod` | Owner | Deployer | both teams |
| the preview Environment | none | Deployer | `Development Team` |

`Development Team` is Deployer on `prod` so that Developers release without the Platform team (decisions of 2026-12-15
and 2026-12-16; walked T83). What keeps a direct deploy out of `prod` is the promotion policy of the next task, not
the rights.

Check: each Environment's **Access** tab shows these assignments, and no team is marked **Not eligible**.
