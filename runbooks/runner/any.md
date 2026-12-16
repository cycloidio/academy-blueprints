The workspace needs a runner: without one a run stays Pending (seen on a `docker` step) and the plugin calls fail,
such as adding repositories (walked on 2026-12-09).

Settings → Platform → Runners → **New runner** (Academy runbook step 4):

- **Name**: your choice. **Tags**: keep `default`.
- **Exec step runtime**: **Container**. The Blueprints of this repository run their steps in Docker images.
- The other fields as the form shows them.

**Create runner** opens **Install runner**, with the settings file and three install commands: Docker, Docker on
macOS and Kubernetes. Save the settings file as `cycloid-runner.env` in the folder the command is run from, run
`chmod 600` on it, then run the command for the host. The macOS command names the same folder and the same volumes
each time, and no container name: on a host that already runs a runner, give this one its own folder, name and
volumes.

The settings file holds a secret, and the **Install runner** panel shows it in clear, once. Keep it on the runner's
host only: never in a Git repository, a ticket, a message or a screenshot of that panel. If it was shown anywhere:
the runner's page, **Credentials**, **Rotate credentials**.

Open, for the Cycloid team: who provides this runner for each trial workspace. The runner image is private, so only a
member of the cycloidio organisation can pull it.

Check: Settings → Platform → Runners shows the runner **Online**. That a run leaves Pending is checked when the
Blueprints are published, with `Academy hello`.
