---
id: create-environments
title: Create the Environments
applies_to: {}
when: always
---


# Create the Environments

Environments → **New environment** (three screens: General, Configuration, Review), with **Platform Environment**, the
Environment Blueprint provided at platform level (decision 2026-12-10; the catalog repository brings none since
2026-12-08). A colour is required; the icon is free. Stewarding team and Code Owner are the same team.

| Name | Type | Stewarding team and Code Owner |
|---|---|---|
| `dev` | Development | `Platform Team` |
| `prod` | Production | `Platform Team` |
| the preview Environment | Sandbox | `Development Team` as walked; to settle |

On the preview Environment, once created: the **Resource expiry** card of its **Overview** gets a default and a
maximum, both saved (3 and 7 days as walked). Only then does the card say "Pull request previews can be deployed here,
and expire within these limits." Its name is to settle: `previews` in the plan, `sandbox` as walked.

Walked by Olivier (T32, T33; the preview Environment on 2026-12-14, T67).

Check: Environments lists the three, each with its type.
