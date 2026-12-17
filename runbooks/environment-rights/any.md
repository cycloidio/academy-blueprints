One act for each team on each Environment: the Environment's **Access** tab → **Who can deploy here** → **Add
assignment** → Team, then a role.

| Environment | `Platform Team` | `Development Team` |
|---|---|---|
| `dev` | Deployer | Owner |
| `prod` | Owner | Deployer |
| `previews` | none | Deployer |

For a team, **Owner** means that its Team Leads manage the assignments, the variables and the credentials of the
Environment and that its Developers deploy; **Deployer** means that its members deploy. A team's Viewers are left out
of both. Stewarding an Environment gives no deploy right: `Platform Team` stewards the three and deploys only where it
has an assignment, so it gets none on `previews`.

`Development Team` is Deployer on `prod` so that Developers release without the Platform team (decisions of 2026-12-15
and 2026-12-16; walked). What keeps a direct deploy out of `prod` is the promotion policy of the next task, not the
rights.

Eligibility is the second condition of a deploy: the stewarding team of what is deployed must be eligible on the
Environment. The teams the template creates have no eligibility limit, and the **Access** tab says so under the
assignments ("3 teams with no eligibility limit (any environment)"): nothing to set (walked 2026-12-17). Only if the
tab marks a team **Not eligible**: that team's page, **Environment eligibility**, add the Environment (seen on a
workspace whose teams had a limit).

The person who created the Environment is on that list too, by name, as **Owner**. Leave the line. Not decided:
whether it is removed before the workspace is activated.

Check: each Environment's **Access** tab shows these assignments, and no team is marked **Not eligible**.
