---
format: cycloid-mission/1
id: see-what-cycloid-set-up
name: See what Cycloid set up for you
description: A tour of what Cycloid prepared in your workspace, with nothing to change.
outcome: At the end, you know your teams, your Environments, the promotion path and where the catalog comes from.
language: en
duration_minutes: 15
audience:
  - tenant_owner
checks:
  - id: environment
    name: A development Environment
    fact: environment_ready
    match:
      environment_type: development
  - id: blueprint
    name: A Blueprint you can deploy
    fact: blueprint_ready
  - id: toured
    confirm: I can say which team stewards the Environments and why Deploy does not offer prod
---

For the Platform team, as the workspace Owner. About 15 minutes. Nothing to install, nothing to change.

Cycloid has already set this workspace up for you. This mission is a tour: you open each place, read what is there
and learn what the next missions use it for. Change nothing here for now, even where a button lets you: the next
missions make each change with you.

## What you will know at the end

- Which teams exist, and what your role is in each.
- Which Environments exist, and who can deploy to each.
- Why a new version reaches production by a promotion, never by a direct deploy.
- Where the catalog's Blueprints come from, and what "published" means.

1. **The teams**

   1. In the left menu, open **More**, then **Teams**.
   2. Read the three teams. `Engineering` is the default team: everyone who builds and runs the software. Under it,
      `Platform Team` prepares the workspace, the clusters and the catalog; `Development Team` builds the services and
      deploys them.
   3. Open `Platform Team`, then its **Members** tab. The table has three columns: **Member**, **Status** and **Team
      role**. On your own row you read **Team lead**.
   4. Go back and do the same on `Development Team`. You are **Team lead** there too.

   Every Resource in Cycloid has one stewarding team, and a person's role in that team (**Team lead**, **Member** or
   **Viewer**) decides what they can do with it. You hold both teams for now, so that you can walk every mission alone.
   A later mission invites a colleague as a developer.

2. **Your role in the workspace**

   1. Click the workspace's name at the top of the left menu, then **Workspace settings**.
   2. Under **People & access**, open **Members**.
   3. On your row, the **Workspace role** column reads **Owner**.

   An Owner holds every permission. This is why every button on these pages is live for you, and why this mission asks
   you to leave them.

   Use the arrow at the top of the settings menu to come back to the workspace.

3. **The Environments**

   1. In the left menu, open **More**, then **Environments**.
   2. Read the three rows and their **Type** column: `dev` is **Development**, `prod` is **Production**, `previews` is
      **Sandbox**.
   3. Read the **Stewarding team** column: `Platform Team` for all three.

   `prod` is a name inside your test account. It is not your company's production. `previews` is where the previews of
   pull requests will run, in a later mission.

4. **Who can deploy where**

   1. Open `dev`, then **Access** in the page's menu, under **Governance**.
   2. Read the line at the top: "You can deploy here."
   3. Scroll to **Who can deploy here**. On `dev`, `Development Team` is **Owner** and `Platform Team` is **Deployer**.
   4. Go back to the list, open `prod` and its **Access** tab. Here the roles are the other way round: `Platform Team`
      is **Owner** and `Development Team` is **Deployer**.

   Two things to remember:

   - Seeing an Environment's page does not let anyone deploy there. The page says so: "Access to this environment's
     page doesn't let anyone deploy. Deploy rights are set below."
   - The Development team can deploy to `prod`. What keeps an untested version out of production is the promotion path
     of the next step, not a missing right.

5. **The promotion path**

   1. Open **Workspace settings** again.
   2. Under **Delivery**, open **Promotion policies**.
   3. Read the **Promotion path**: **Development**, then **Production**. Enforcement reads **Enforced**. Production
      reads "Requires Development", with "No gates, only the path itself."

   What it means:

   - The path is written with Environment types, so it applies to `dev` and `prod` through their types.
   - A version must run in Development before it can enter Production.
   - Because the path is enforced, **Deploy** only offers the Environments of the first stage. You reach `prod` with
     **Promote**, from a Resource that runs in `dev`.

6. **The catalog**

   1. Still in **Workspace settings**, under **Catalog**, open **Blueprints**.
   2. Find the rows whose **Storage** column reads `academy-blueprints`. They are the Academy's Blueprints, each with
      **Published** in the **Lifecycle** column and a version number. On the Kubernetes on AWS setup they are **Academy
      cluster**, owned by `Platform Team`, and **Academy App (Kubernetes)**, owned by `Development Team`. A third one,
      **Academy hello**, is a small test Blueprint that Cycloid used to check the workspace.
   3. Come back to the workspace and open **Deploy** in the left menu. The same Blueprints show as cards, each marked
      **Ready**. This page is the catalog as your teams see it.
   4. In the left menu, open **More**, then **Repositories**. The row `cycloidio/academy-blueprints` reads
      **Reachable**. Open it, then its **Blueprint sources** tab: each source reads **Synced**.

   How the chain works, in Cycloid's words:

   - A **Blueprint source** imports the definitions of a Git repository into the catalog. Each folder with a
     `blueprint.yaml` file is one Blueprint.
   - A sync replaces a Blueprint's **draft**. It never publishes and never touches a deployed Resource.
   - **Publish** cuts a numbered **version**. **Deploy** only offers published versions.
   - A Resource stays on the version it was deployed from until someone upgrades it.

   A Blueprint that comes from Git is read-only in Cycloid's editor. In a later mission you write a Blueprint of your
   own, kept in Cycloid.

## What is not set up yet

Your own Git and your own cloud account: the next missions connect them with you. An approval before production:
a later mission adds it.

## Done

You are done when you can say, without looking: which team stewards the Environments, which team owns the app's
Blueprint, and why **Deploy** does not offer `prod`.
