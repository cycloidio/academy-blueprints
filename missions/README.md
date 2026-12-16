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

Each mission folder holds its text as `mission.md`. A setup's `setup.yaml` lists its missions in order.

No mission is written here yet. Their design is in the missions plan, outside this repository.
