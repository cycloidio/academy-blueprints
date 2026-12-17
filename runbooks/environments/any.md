The **Stewarding team** list of the wizard offers only the teams you are a member of, and the template leaves the
workspace's creator in `Engineering` only. So first: Teams → `Platform Team` → **Add member**, yourself, role
**Member** (walked 2026-12-17: before it the list offered `Engineering` alone, after it `Platform Team`). Not decided:
whether you leave the team again before the workspace is activated.

Then Environments → **New environment** (three screens: General, Configuration, Review), with **Platform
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
stays "Queued for a runner with tag default" while the runner reads **Online** is not a fault of this task: see the
runner task, then ask the Cycloid team (seen 2026-12-17 after a move of the platform; cause not known).

Walked 2026-12-17, the three Environments and the expiry; the run of `Academy hello` not yet.

Check: Environments lists the three, each with its type and `Platform Team`; `previews` shows the sentence about pull
request previews; the run of `Academy hello` succeeded.
