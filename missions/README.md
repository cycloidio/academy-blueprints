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
`setup.yaml` lists Cycloid's preparation tasks only. The order of a combination's missions, and the teams each one is
for, are in the `missions.yaml` beside its `setup.yaml` (`setups/README.md`; decision 2026-12-18).

A mission's text is written here once it has been walked from its first step to its last on a workspace prepared with
this repository's runbooks, with every label read on the screen. The design of the others is in the missions plan,
outside this repository.

| Mission | Folder | Walked |
|---|---|---|
| See what Cycloid set up for you (the tour) | `any/see-what-cycloid-set-up/` | 2026-12-17 |
| Connect your cloud | `aws/connect-your-cloud/` | 2026-12-17 |
| Create your cluster | `aws-kubernetes/create-your-cluster/` | 2026-12-17 |
| Create and change a Blueprint | `any/create-and-change-a-blueprint/` | 2026-12-17 |
| Connect your Git | `github/connect-your-git/` | 2026-12-17 and 2026-12-18 |
| Deploy your app from the catalog | `kubernetes/deploy-your-app/` | 2026-12-18 |
| Day-2: change your app | `kubernetes/day-2-change-your-app/` | 2026-12-18 |
| Set up previews | `github/set-up-previews/` | 2026-12-18 |
| Preview a pull request | `github/preview-a-pull-request/` | 2026-12-18 |
| Promote to production | `kubernetes/promote-to-production/` | 2026-12-18 |
| Add an approval on production | `any/add-an-approval-on-production/` | 2026-12-18, as one mission |
| Ask for an approval | `kubernetes/ask-for-an-approval/` | 2026-12-18, as one mission |
| Approve or reject a request | `kubernetes/approve-or-reject-a-request/` | 2026-12-18, as one mission |
| Catalog, ownership and standards | `kubernetes/catalog-ownership-and-standards/` | 2026-12-18 and 2026-12-29 |
| Delivery metrics | `kubernetes/delivery-metrics/` | 2026-12-20 and 2026-12-29 |

Catalog, ownership and standards was walked on apps deployed and promoted with a description, by a workspace Owner.
It needs the description that **Deploy your app from the catalog** and **Promote to production** now ask for: an
app deployed without one stays at the first level. Not walked: turning the scorecard on in a workspace where it was
never on, in one sitting (the scorecard of the workspace walked was turned off and on again); a member who is not
an admin.

Delivery metrics was walked by a workspace Owner, in a workspace whose page is now published: the guide that
publishes it shows once, so its steps cannot be walked there again. Not walked: what a member who is not an admin
sees.

The three approval missions were walked as one mission, then split by role, one mission per role (decision
2026-12-18): the split is to be walked again. For a tester who works alone, the last one ends by disabling the rule,
which asks for the account's password: that last click is not walked.

The questions that end a mission are not kept in this repository, which is public.
