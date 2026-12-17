# Missions

The missions' full text, grouped by the value each one depends on, so that a folder can later become a Blueprint
source: missions are to be published as Blueprints, next to the Blueprints they walk through (decision 2026-12-16).

```text
missions/
  any/<mission>/             the same for every setup
  <git>/<mission>/           depends on the Git provider, for example github/
  <cloud>/<mission>/         depends on the cloud, for example aws/
  <stack>/<mission>/         depends on the stack, for example kubernetes/
  <cloud>-<stack>/<mission>/ depends on both, for example aws-kubernetes/
```

Each mission folder holds its text as `mission.md`. The missions are not part of what the Academy reads: a
`setup.yaml` lists Cycloid's preparation tasks only, and the order of the missions will be written here with them.

A mission's text is written here once it has been walked from its first step to its last on a workspace prepared with
this repository's runbooks, with every label read on the screen. The design of the others is in the missions plan,
outside this repository.

| Mission | Folder | Walked |
|---|---|---|
| See what Cycloid set up for you (the tour) | `any/see-what-cycloid-set-up/` | 2026-12-17 |
| Create and change a Blueprint | `any/create-and-change-a-blueprint/` | 2026-12-17 |

Not written yet, and why (the walk log, `docs/first-path-log.md`, has the detail): Connect your Git stops when GitHub
returns to Cycloid after the App is installed; Connect your cloud is walked on both sides and proven by the cluster's
deployment, and Create your cluster is walked up to the kubeconfig: their texts come with the next change, once the
kubeconfig is in place; every mission after them needs the service's repository in Cycloid. The questions that end a
mission are not kept in this repository, which is public.
