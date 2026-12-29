---
format: cycloid-mission/1
id: catalog-ownership-and-standards
name: Catalog, ownership and standards
description: Read everything that runs, name who answers for your app, and measure it against a standard.
outcome: At the end, your app in prod names who answers for it and reads Bronze on a scorecard.
language: en
duration_minutes: 20
checks:
  - id: enabled
    confirm: Production Readiness reads Enabled with Academy App (Kubernetes) in scope
  - id: owner
    confirm: My app in prod names Platform Team as Site Reliability Engineer
  - id: level
    confirm: The Scorecards tab of my app in prod reads Bronze
---

For the Platform team. About 20 minutes. Do **Promote to production** first: this mission reads your app in `dev`
and in `prod`.

Here the platform team sees everything that runs, names who answers for it, and sets a standard every app is
measured against. You turn on a scorecard that ships with the workspace, read what your app lacks, and fix it.

## What you will know at the end

- One list holds everything the workspace runs, with the team that stewards each item.
- An owner is a name on a Resource. It grants no access.
- A scorecard is a ladder of levels. A Resource reaches a level when it passes every rule up to it.

1. **Read the catalog**

   1. In the left menu, open **Resources**: "All resources across your platform". The list holds what the workspace
      runs and uses: your apps, your cluster, the Providers and the repositories, each with its **Type**, its
      **Status** and its **Stewarding team**.
   2. Click **Filter**. The list can be narrowed by **Status**, **Stewarding team**, **Type**, **Environment** and
      **Blueprint**. Close the menu.
   3. Open your app in `prod`.

2. **Name who answers for the app**

   1. Open the **Access** tab: "Who is responsible for this resource and how access is granted."
   2. Read **Ownership**. **Stewarding team** is the team that manages the Resource. **Code Owner** is marked
      **Required**: the deploy form asked for it, so it is already set.
   3. Click **Edit owners**: "Assign responsibilities independently of the stewarding team." The dialog lists the
      other responsibilities: **Manager**, **Privacy Stakeholder**, **Security Stakeholder** and **Site Reliability
      Engineer**.
   4. In **Site Reliability Engineer**, choose `Platform Team`. Click **Save owners**. A message says "Ownership
      updated".

   **Ownership** now has a line for the operations team. Below it, the page says: "Responsibilities never change the
   stewarding team." Each field is marked **Informational**: it says who to ask, and it opens no right.

   Now read how the whole workspace stands:

   1. Click the workspace's name at the top of the left menu, then **Workspace settings**. Under **Catalog**, open
      **Ownership**.
   2. Read **Coverage**: the share of Resources that have a code owner, against a target of 90%.
   3. Read **Fields**: the five responsibilities you saw in the dialog are defined here, for the whole workspace.
      Change nothing.

3. **Turn the standard on**

   1. Still in **Workspace settings**, under **Catalog**, open **Scorecards**: "The standards Resources are measured
      against: a ladder of levels, each unlocked by its rules." Two scorecards are there, made from templates, both
      disabled.
   2. Open **Production Readiness**. Read **Levels & rules**: "A Resource reaches a level when it passes every rule of
      that level and of each level below."
      - **Basic** has no rule.
      - **Bronze** has three: **Has a description**, **Has a repository** and **Has an owner team**.
      - **Silver** has two: **Has documentation** and **Has on-call**.
      - **Gold** has three: **Has a DR plan**, **Has a runbook** and **Has an SLA**.
   3. Read **Targeting**: "A Blueprint is in scope when it matches any of these." The template targets four
      categories of Blueprints, and your app's Blueprint has none: it is not in scope yet.
   4. Under **Blueprints**, pick **Academy App (Kubernetes)**. The table **In scope** gains it.
   5. Click **Save targeting**. A dialog asks "Save the targeting of Production Readiness?" and warns: "Some rules
      fail where a property is missing". It lists the rules of Silver and Gold, which read properties the Blueprint
      does not have. Click **Save anyway**. A message says "Targeting saved".
   6. Turn the switch at the top from **Disabled** to **Enabled**: "Targeted Resources are evaluated against it."

4. **Read what your app lacks**

   1. Use the arrow at the top of the settings menu to come back to the workspace. Open **Resources**, then your app
      in `dev`, and its **Scorecards** tab: "How this resource measures up against its scorecard criteria."
   2. **Production Readiness** says when it was evaluated: allow it a minute after the switch. The level is
      **Bronze**, marked **Current**: the app has a description, it is linked to its repository and it has an owner.
      **Silver** is "Blocked by 2 rules".
   3. Now open your app in `prod`, on the same tab. The level is **Basic**, and **Bronze** is "Blocked by 1 rule":
      **Has a repository** reads **Failing**, "No related Resources."

   The two apps come from the same Blueprint and the same commit, and they do not stand at the same level. A link to a
   repository belongs to one Resource: you linked the app in `dev`, and the promotion did not carry the link.

   If an app has no description, **Has a description** reads **Failing** too, and it stays so: a description is
   written when the app is deployed, and Cycloid has no control to change it afterwards. The steps below still work,
   and the count of blocking rules goes down by one.

5. **Fix it**

   1. On your app in `prod`, open the **Information** tab. At the bottom, under **Repository**, the page says "Fails
      the Has a repository rule".
   2. Click **Link a repository**. In **Repository**, pick your `academy-app`. Keep the **Branch** shown and click
      **Link**.
   3. A message says the app is linked, and ends with: "Its scorecards are updating."
   4. Open the **Scorecards** tab again. The level is **Bronze**, marked **Current**. **Has a repository** reads
      **Passing**, with the repository's name and **Matches**.

   Nobody ran a check: the scorecard read the change by itself, within seconds on the day this was written.

6. **Read the whole workspace**

   1. In the left menu, open **More**, then **Scorecards**: "Maturity and compliance across the resources you can
      see."
   2. Read the four figures at the top: how many Resources stand at **Basic**, **Bronze**, **Silver** and **Gold**.
      Below, **Improvement over time** draws them day by day.
   3. Under the tab **Scorecards**, the row **Production Readiness** counts the Resources at each level. Below it,
      each Resource has a line with its **Current level**, the rules its next level needs, and a button **Resource
      scorecard** that opens the tab you just read.
   4. Open **Failing rules**: one row per rule, with the level that requires it and the number of Resources that fail
      it.
   5. Open **Attention needed**, the Resources at the lowest level, then **Team**, the levels per team.

   This page is what a platform team reads each week: which rule fails most, and which team to talk to.

## What stays open

**Silver** and **Gold** stay out of reach in this trial. Their rules read properties named `docs_url`, `on_call`,
`dr_plan`, `runbook_url` and `sla`, and the app's Blueprint has none of them: the dialog said so when you saved the
targeting. A platform team adds such properties to its Blueprints, or changes the rules to match what its
Blueprints hold.

Each failing rule has a button **Exempt**. It asks for a reason and an optional end date, and "The rule counts as
passing for this Resource until the exemption expires or is revoked." The reason is kept in the audit log. This
mission does not use it.

## Done

You are done when **Production Readiness** reads **Enabled** with **Academy App (Kubernetes)** in scope, your app
in `prod` names `Platform Team` as **Site Reliability Engineer**, and its **Scorecards** tab reads **Bronze**.
