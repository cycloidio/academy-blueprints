---
id: workspace-template
title: Create the workspace template
applies_to: {}
when: once-per-instance
---


# Create the workspace template

Done once per Cycloid instance, not once per workspace.

In the Admin Panel, create a workspace template named "Academy Build" (the name the Academy runbook uses) with the
content of [`trial-workspace-template.json`](trial-workspace-template.json): the teams `Engineering`, then
`Platform Team` and `Development Team` under it. No label groups. `blueprintRefs` stays empty: it only checks that
Blueprints exist and adds none, so a new workspace would report ours as missing.

What a template cannot do (G26 in `docs/first-path-log.md`): it creates the teams only. Everything else is done by
hand, in the tasks that follow.

Check: the Admin Panel lists the template "Academy Build".
