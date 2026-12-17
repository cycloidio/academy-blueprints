Settings → **Promotion policies** → **Create promotion policy**. Cycloid creates it at once with the path Development,
Staging, Production. Remove the Staging stage: the trial has no Staging Environment. Leave it **Enforced**, with no
gates (decision 2026-12-10; walked again on 2026-12-17). The page then reads: Production requires Development, "No
gates, only the path itself"; entering the chain, auto-promote off.

Create no policy on a team. A team made by the template has none of its own (walked 2026-12-17 on `Development Team`:
its **Promotion** page shows a policy only once one is created there, with a **Delete policy** button, above the
workspace's policy, "the governance floor"). A team policy that still has Staging keeps Staging in the chain of that
team's Resources: if a team has one, delete it.

The **Approval defaults** tab of the same page needs nothing: a pending request expires after 72 hours where a rule
sets no expiry of its own.

Check: Settings → Promotion policies shows Development, then Production, **Enforced**; the **Promotion** page of each
team shows no policy of its own.
