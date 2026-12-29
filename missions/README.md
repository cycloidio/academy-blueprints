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

Each mission folder holds its text as `mission.md`, under a header (below). The missions are not part of what the
Academy reads: a `setup.yaml` lists Cycloid's preparation tasks only. The order of a combination's missions, and the
teams each one is for, are in the `missions.yaml` beside its `setup.yaml` (`setups/README.md`; decision 2026-12-18).

A mission's text is written here once it has been walked from its first step to its last on a workspace prepared with
this repository's runbooks, with every label read on the screen. The design of the others is in the missions plan,
outside this repository.

| Mission | Folder | Walked |
|---|---|---|
| See what Cycloid set up for you (the tour) | `any/see-what-cycloid-set-up/` | 2026-12-17 |
| Connect your cloud | `aws/connect-your-cloud/` | 2026-12-17 |
| Create your cluster | `aws-kubernetes/create-your-cluster/` | 2026-12-17 |
| Create and change a Blueprint | `any/create-and-change-a-blueprint/` | 2026-12-17 and 2026-12-29 |
| Connect your Git | `github/connect-your-git/` | 2026-12-17 and 2026-12-18 |
| Deploy your app from the catalog | `kubernetes/deploy-your-app/` | 2026-12-18 |
| Day-2: change your app | `kubernetes/day-2-change-your-app/` | 2026-12-18 and 2026-12-29 |
| Set up previews | `github/set-up-previews/` | 2026-12-18 |
| Preview a pull request | `github/preview-a-pull-request/` | 2026-12-18 and 2026-12-29 |
| Promote to production | `kubernetes/promote-to-production/` | 2026-12-18 |
| Add an approval on production | `any/add-an-approval-on-production/` | 2026-12-18, as one mission |
| Ask for an approval | `kubernetes/ask-for-an-approval/` | 2026-12-18 as one, 2026-12-29 alone |
| Approve or reject a request | `kubernetes/approve-or-reject-a-request/` | 2026-12-18 as one, 2026-12-29 alone |
| Catalog, ownership and standards | `kubernetes/catalog-ownership-and-standards/` | 2026-12-18 and 2026-12-29 |
| Delivery metrics | `kubernetes/delivery-metrics/` | 2026-12-20 and 2026-12-29 |
| Publish a "new service" golden path | `github/publish-a-golden-path/` | 2026-12-29, in two halves |
| Create a new service from the golden path | `github/create-a-new-service/` | 2026-12-29, in two halves |

Catalog, ownership and standards was walked on apps deployed and promoted with a description, by a workspace Owner.
It needs the description that **Deploy your app from the catalog** and **Promote to production** now ask for: an
app deployed without one stays at the first level. Not walked: turning the scorecard on in a workspace where it was
never on, in one sitting (the scorecard of the workspace walked was turned off and on again); a member who is not
an admin.

Delivery metrics was walked by a workspace Owner, in a workspace whose page is now published: the guide that
publishes it shows once, so its steps cannot be walked there again. Not walked: what a member who is not an admin
sees.

The three approval missions were walked as one mission, then split by role, one mission per role (decision
2026-12-18). The two for the Development team were then walked on their own. The first, for the Platform team, was
not: its rule existed, so its form was read and not saved again. For a tester who works alone, the last one ends by
disabling the rule, which asks for the account's password: that last click is not walked.

On 2026-12-29 every text was read again against the product, screen by screen. Where a step creates something in a
cloud account, pastes a secret or connects an account, its form was opened, read and closed without saving: the
tour, **Connect your Git**, **Connect your cloud**, **Create your cluster**, **Deploy your app from the catalog**,
**Set up previews**, **Promote to production** and **Add an approval on production** were read that way.
**Preview a pull request** and **Create and change a Blueprint** were walked again from their first step to their
last. Not seen again: GitHub's own pages when the App is installed, the two scripts in AWS CloudShell, the first
run of a cluster, and the guide that publishes the delivery metrics page.

The two golden path missions were walked by a workspace Owner, in two halves, because the walk's real GitHub token
was stored on an Environment and not on the team. With the real token, a Blueprint with the same definition and an
Environment created three repositories from the template, wrote the two properties, changed a description with
**Edit** and archived two repositories; the first build of each repository was green, and one of them was added
from GitHub and deployed to `dev` with **Academy App (Kubernetes)**. With a made-up value stored on the team, the
Blueprint of the text was created with no Environment, previewed, published and run: the form, its steps and the
credential found on the team were read, and GitHub refused the call, as it must. Not walked: one whole run of the
Blueprint of the text with a real token stored on the team; GitHub's own token form, written from GitHub's
documentation; the page at the new service's address; a GitHub App installed on selected repositories only; and a
member who is not an admin, for whom running an action listed under **Destructive actions** was not tried.

The questions that end a mission are not kept in this repository, which is public.

## The header

A Cycloid workspace can load missions from a Git repository: each folder that holds a `mission.md` becomes a draft in
the workspace's mission list, and the product reads the files again every day. It accepts a file only under a header
in its own format, so each `mission.md` starts with one (2026-12-29):

```yaml
---
format: cycloid-mission/1
id: create-your-cluster
name: Create your cluster
description: Deploy a small Kubernetes cluster from the catalog and tell Cycloid how to reach it.
outcome: At the end, your apps have a cluster to run on, and your developers can see it.
language: en
duration_minutes: 15
audience:
  - tenant_owner
requires:
  - mission: connect-your-cloud
checks:
  - id: deployed
    name: Deploy the cluster to a development Environment
    fact: deployed
    match:
      environment_type: development
  - id: shared
    confirm: Development Team is listed under Can view on the cluster
---
```

- `id` is the folder's name, and `name` is the title listed in `missions.yaml`. The product draws the name, the
  outcome and the minutes above the text, so the text no longer starts with its title.
- `audience` holds roles of the product (`tenant_owner`, `tenant_admin`, `team_lead`, `developer`, `viewer`), never a
  team: a team does not exist in another workspace. The teams a mission is for stay in `missions.yaml`, and are
  chosen on the mission's page in each workspace.
- `requires` names a mission to do first. The product shows it as advice and stops nobody. Here it is written only
  when the mission to do first is for the same team; the other missions to do first stay in the text's first lines.
- `checks` holds one to five checks. A `fact` is something the product sees by itself; a `confirm` is a sentence
  the reader ticks. Here a fact is written only where the product's own missions show what it reads, and where it
  is not already true before the mission starts for a tester who walks the missions alone and in order. Every other
  result is a `confirm`, taken from the mission's **Done** lines. No `quiz`: its answers would be public.

## The text

The product draws the first numbered list of a text as the mission's steps, and puts the checks under its last
step. So a mission's text is one numbered list:

```markdown
A few lines on who the mission is for, how long it takes and what to do first.

## What you will know at the end

- ...

1. **Deploy the cluster**

   1. In the left menu, open **Deploy**.
   2. ...

   A paragraph, a code block or a quote can follow inside the step.

2. **Look at what you got**

   ...

## What stays open

## Done
```

- Each step starts with its title in bold, alone on its line. What belongs to the step is indented under it: its
  own numbered list, bullets, paragraphs, code.
- No heading between two steps: a heading ends the list, and the checks would be drawn there.
- The sections that close a mission stay headings, after the list.

The header was accepted by the product's own check for every mission, and one mission was published in a test
workspace and ended by its reader. A fact reads everything the person did before, on any Resource: with an account
that had used **Edit** once, the fact of **Day-2: change your app** was done before its first step. Not seen: a
fact turning done in front of its reader, which needs an account with no history.
