Two acts for each team: the deploy right, on each Environment, and the eligibility, on the team.

The deploy right: the Environment's **Access** tab → **Who can deploy here** → **Add assignment** → Team, then a role.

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

The eligibility is the second condition of a deploy: the stewarding team of what is deployed must be eligible on the
Environment. It is set on the team's page, and the **Environment eligibility** line of the team's Overview shows the
result: `Platform Team` on `dev` and `prod`; `Development Team` on `dev`, `prod` and `previews` (walked 2026-12-17).
The teams the template creates start with no limit at all ("3 teams with no eligibility limit (any environment)" under
the assignments of the **Access** tab). Once a team has a list, an Environment created later is not eligible for it
until it is added to the list.

The person who created the Environment is on that list too, by name, as **Owner**. Leave the line. Not decided:
whether it is removed before the workspace is activated.

Check: each Environment's **Access** tab shows these assignments. The Overview of `Platform Team` reads "2 of 3
eligible", with `previews` "Not on any list"; the Overview of `Development Team` reads "3 of 3 eligible".
