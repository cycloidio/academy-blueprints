The **Stewarding team** list of the wizard offers only the teams you are a member of: the teams task made you a member
of `Platform Team` (walked 2026-12-17: before it the list offered `Engineering` alone).

Environments → **New environment** (three screens: General, Configuration, Review), with **Platform
Environment**, the Environment Blueprint provided at platform level (decision 2026-12-10; the catalog repository
brings none since 2026-12-08). A colour is required; the icon is free. Stewarding team and Code Owner are the same
team.

| Name | Type | Colour | Stewarding team and Code Owner |
|---|---|---|---|
| `dev` | Development | green | `Platform Team` |
| `prod` | Production | red | `Platform Team` |
| `previews` | Sandbox | blue | `Platform Team` |

On `previews`, once created: the **Resource expiry** card of its **Overview** gets a default of 3 days and a maximum
of 7 days, both saved. Only then does the card say "Pull request previews can be deployed here, and expire within
these limits." Leave the **Repository** panel of the three Environments empty.

Then the runner's proof, which needs an Environment: **Deploy** → `Academy hello`, a name such as `hello`, stewarding
team `Platform Team`, Environment `dev`, the form as proposed. The run must leave **Pending** and succeed. A run that
stays "Queued for a runner with tag default" while the runner reads **Online** is not a fault of this task: the runner
task says what it meant and what to do.

Once the run has succeeded, remove its Resource (decision 2026-12-17): the Resource's page, the **⋯** menu → **Force
remove**, and type its slug to confirm. On a deployed Resource **Delete** is greyed and **Force remove** is the entry
that works. It removes the Resource from Cycloid and touches nothing outside it; `Academy hello` creates nothing.

Walked 2026-12-17: the three Environments, the expiry, the run of `Academy hello` and the removal of its Resource.

Check: Environments lists the three, each with its type and `Platform Team`; `previews` shows the sentence about pull
request previews; the run of `Academy hello` succeeded and its Resource is gone from `dev`.
