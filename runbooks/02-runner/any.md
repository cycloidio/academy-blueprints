---
id: runner
title: Get the workspace's jobs run
applies_to: {}
when: always
---


# Get the workspace's jobs run

The workspace needs a runner: without one a run stays Pending (seen on a `docker` step) and the plugin calls fail,
such as adding repositories (G27, G29; walked on 2026-12-09, T35). A runner is created in Settings → Platform →
Runners → New runner (Academy runbook step 4), then started from the settings file and the command that panel gives.

The settings file holds a secret. Keep it on the runner's host only: never in a Git repository, a ticket or a message.

Open, for the Cycloid team: who provides this runner for each trial workspace. The runner image is private, so only a
member of the cycloidio organisation can pull it, and the panel's command assumes a Linux host (G30). In Olivier's own
workspace the runner is a container on his Mac, which runs the workspace's jobs only while Docker runs there.

Check: Settings → Platform → Runners shows the runner online, and a run started in the workspace leaves Pending.
