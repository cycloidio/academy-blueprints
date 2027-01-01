# academy-blueprints

What a Cycloid Academy trial workspace is made of: the Blueprints, the runbooks Cycloid follows to prepare the
workspace, and the missions a tester walks. Everything is grouped by the three choices a prospect makes when they ask
for a trial: their Git provider, their cloud and their stack.

## Where things are

| Folder | What it holds |
|---|---|
| `setups/<git>/<cloud>/<stack>/` | One folder per offered combination, with a `setup.yaml`: the Blueprint sources to add, the Blueprints to publish and Cycloid's preparation tasks, in order. This is what the Academy reads (`setups/README.md`). |
| `blueprints/infra/<cloud>-<stack>/` | What the Platform team creates: each folder is one Blueprint source, with one folder per Blueprint |
| `blueprints/app/<stack>/` | What the Development team deploys: each folder is one Blueprint source. Per cloud only where the cloud changes the app's Blueprint (`<cloud>-serverless`) |
| `blueprints/checks/` | Test Blueprints for Cycloid's own checks, not for testers |
| `runbooks/<task>/` | The text of Cycloid's preparation tasks, one folder per task, one plain Markdown file per variant |
| `missions/` | The missions' full text, one folder per mission, for the missions walked end to end; `list.yaml`, which a workspace loads them from, with their order and their teams; one path per kind of trial (`missions/README.md`) |
| `cloud-setup/<cloud>/` | Scripts a tester runs in their own cloud account |
| `docs/` | The walk log and the history of decisions |

## Finding what a setup needs

Take the three keys, for example `github`, `aws`, `kubernetes`, and open `setups/github/aws/kubernetes/setup.yaml`.
A combination with no folder is not offered. The keys are the Academy's.

## Variants

A runbook task is written once per value it depends on. The file's name says which:

- `any.md`: the same text for every setup;
- one value, such as `github.md`, `aws.md` or `kubernetes.md`;
- a cloud and a stack, such as `aws-kubernetes.md`.

Each file is whole Markdown, with no template syntax and no front matter. `setup.yaml` names the exact file to read
for its combination, so a text shared by several combinations exists once.

A mission has no variant in its place: every mission is in `missions/`, and the path of a kind of trial names the ones
it asks for.

## Blueprints and their sources

In Cycloid a Blueprint source is one repository, one branch and one folder, with one folder per Blueprint under it.
So a folder such as `blueprints/infra/aws-kubernetes` is added as a source, and its sub-folders are its Blueprints:
`kubernetes-vm` (K3s on one machine) today, a managed cluster next. Every flavour gives the same result, a cluster
and its kubeconfig, so the app's Blueprint does not depend on the flavour or on the cloud.

A Blueprint's `id`, in its `blueprint.yaml`, is its identity in a workspace. It is unique in this repository and does
not change when a folder moves.

## Versions

- Blueprint sources follow `master`. A change reaches a workspace as a draft; someone publishes it there and
  upgrades the Resources.
- No tags for the runbooks. The Academy records, for each trial workspace, the commit of `master` its runbook was
  first shown at, and keeps showing the runbook at that commit.
- So `master` holds only what can be used, and a folder that a workspace's source points at does not move.

## Checking a change

```bash
ruby scripts/check.rb
```

It reads every `setup.yaml` under `setups/` and checks its fields, that the folders, Blueprints and task files it
names exist, that Blueprint ids are unique, and that each task text follows the rules of `setups/README.md`. It also
reads `missions/list.yaml`: its fields, its teams, and that every folder it names exists and holds a `mission.md`
whose header follows `missions/README.md`. Each setup has its path, and the task that loads the missions names every
mission of that path, in the same sections and order, for the same teams.
