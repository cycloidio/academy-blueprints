Admin Panel → Workspaces → Create workspace, template "Academy Build" (name, slug and the other fields as in the
Academy runbook).

Then ask the Cycloid operations team to add the workspace's slug to the list of workspaces whose runs the platform
serves, and to deploy the platform. Until they have, no run starts in the workspace: every step waits "Queued for a
runner with tag default", whatever is done to the runner (seen and solved this way on 2026-12-17). Open, for the
Cycloid team: how a trial workspace gets its runs served without this act by hand.

Check: Admin Panel → Workspaces lists the workspace, and it opens. That its runs start is checked later, by the run of
`Academy hello`.
