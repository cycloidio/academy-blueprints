Settings → **Promotion policies** → **Create promotion policy**. Cycloid creates it at once with the path Development,
Staging, Production. Remove the Staging stage: the trial has no Staging Environment. Leave it **Enforced**, with no
gates (decision 2026-12-10; walked).

A team policy that still has Staging keeps Staging in the chain of that team's Resources. If `Development Team`
has a policy of its own (its page, **Promotion** tab), remove the stage there too. Not checked: whether a new
team starts with a policy of its own.

Check: Settings → Promotion policies shows Development, then Production, **Enforced**; no team policy lists Staging.
