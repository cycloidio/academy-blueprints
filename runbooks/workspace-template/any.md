Done once per Cycloid instance, not once per workspace. For a later workspace on the same instance, the task is only
its check, and it is still ticked in the Academy for each workspace.

In the Admin Panel, create a workspace template named "Academy Build" (the name the Academy runbook uses) with the
content of [`trial-workspace-template.json`](https://github.com/cycloidio/academy-blueprints/blob/master/runbooks/workspace-template/trial-workspace-template.json): the teams `Engineering`, then
`Platform Team` and `Development Team` under it. No label groups. `blueprintRefs` stays empty: it only checks that
Blueprints exist and adds none, so a new workspace would report ours as missing.

What a template cannot do: it creates the teams only. Everything else is done by hand, in the tasks that follow.

Check: the Admin Panel lists the template "Academy Build".
