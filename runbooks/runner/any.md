The workspace needs a runner: without one a run stays Pending (seen on a `docker` step) and the plugin calls fail,
such as adding repositories (walked on 2026-12-09).

Settings → Platform → Runners → **New runner** (Academy runbook step 4):

- **Name**: your choice. **Tags**: keep `default`.
- **Exec step runtime**: **Container**. The Blueprints of this repository run their steps in Docker images.
- The other fields as the form shows them.

**Create runner** opens **Install runner**, with the settings file and three install commands: Docker, Docker on macOS
and Kubernetes. Save the settings file as `cycloid-runner.env` in the folder the command is run from, run `chmod 600`
on it, then run the command for the host. The macOS command names the same folder (`$HOME/cycloid-runner`) and the
same volumes each time, and no container name: on a host that already runs a runner, give this one its own folder,
name and volumes. Use the image version the panel's command names: it follows the platform's build (three different
versions in one day on 2026-12-17), and the version a runner's page recommends can be another one.

To keep a runner's files in one folder of the host instead of the two shared volumes (walked on macOS, 2026-12-17):
three sub-folders of it, `work`, `plugin-bundles` and `plugin-scratch`, each mounted at the same path in the container
and named by `CY_RUNNER_WORK_DIR`, `CY_RUNNER_BUNDLE_CACHE_DIR` and `CY_RUNNER_PLUGIN_SCRATCH_DIR`, with a container
name. The settings file then stays outside what is mounted.

The settings file holds a secret, and the **Install runner** panel shows it in clear, once. Keep it on the runner's
host only: never in a Git repository, a ticket, a message or a screenshot of that panel. If it was shown anywhere:
the runner's page, **Credentials**, **Rotate credentials**.

Open, for the Cycloid team: who provides this runner for each trial workspace. The runner image is private, so only a
member of the cycloidio organisation can pull it.

Check: Settings → Platform → Runners shows the runner **Online**. That a run leaves Pending is checked once the
Environments exist, with `Academy hello`.

If runs stay "Queued for a runner with tag default" while the runner reads **Online** and its log shows no job taken:
the runner is not the cause, and nothing done to it helps. Seen on 2026-12-17 on a workspace created the day before:
restarting the runner, starting it on a newer version and replacing it by a new runner changed nothing, while a runner
installed the same way for an older workspace took a job within half a minute. The platform is not handing this
workspace's runs to its runners. Ask the Cycloid team to check that the platform serves the workspace's runs; a trial
workspace cannot be activated before a run of `Academy hello` succeeds.
