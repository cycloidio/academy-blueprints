---
format: cycloid-mission/1
id: delivery-metrics
name: Delivery metrics
description: Publish the page of the four DORA metrics, then make one deployment fail and fix it.
outcome: At the end, you read your delivery metrics, and two of them have a value.
language: en
duration_minutes: 15
checks:
  - id: page
    confirm: DORA Metrics is listed in Portal
  - id: values
    confirm: The page shows a value for Change failure rate and for MTTR (median)
---

For the Platform team and the Development team. About 15 minutes. Do **Day-2: change your app** first: this mission
uses your app in `dev` and its **Edit** form.

Cycloid records every deployment its runs make. Here you publish the page that turns them into the four DORA
metrics and you read it. Then you make one deployment fail and you fix it, to see two of the metrics take a value.

## What you will know at the end

- Deployment frequency and change failure rate need no setup: they come from the runs.
- The time to restore is measured from a failed deployment to the next successful one.
- Lead time stays empty in this trial, and why.

1. **Read what each metric needs**

   1. Open **Resources**. Above the list, a band reads "DORA metrics are partially configured": "Deployments are being
      measured, but the DORA Metrics page is not published." You see it as the workspace's Owner. Click **Set up DORA
      metrics**.
   2. A guide opens, "Set up DORA metrics", with four steps. Read the first, **Frequency & failure rate**: "Both come
      from recorded deployments, so they need no setup." It counts the Resources that already deploy through Cycloid
      runs. Click **Next**.
   3. Read **Lead time**: "The time from commit to deployed." The step reads **Needs setup**: each deployment must
      carry the time of its commit, and "Repository integrations, which resolve it automatically, are not available in
      this release." Change nothing. Click **Next**.
   4. Read **Recovery time**: "each failed deployment followed by a successful one is a recovery." There is nothing to
      set up. Click **Next**.

2. **Publish the page**

   1. On the last step, **Page**, read what publishing does: "Publishing makes a DORA Metrics page, stewarded by your
      default team and shared with the whole tenant." The step says how many of the four metrics are measuring, and:
      "You can publish it now: each metric fills in as its data arrives."
   2. Click **Publish page**. A message says "DORA Metrics page published", and the page opens.
   3. Look at the list of pages on the left. **DORA Metrics** is under **Platform insights**, in the section named
      after your workspace, and under **Engineering**, the team that stewards it. Every member of the workspace reads
      it.

   The band has left the **Resources** list: the guide is walked once. Later you reach the page from **Portal**, in
   the sidebar.

3. **Read the four metrics**

   1. At the top of the page, read the filters: **Team**, **Environment**, **Blueprint** and **Period**, which starts
      on **Last 30 days**.
   2. Read the four figures: **Deployment frequency** ("Deployments in the period"), **Change failure rate** ("Failed
      deployments, share of all"), **MTTR (median)** ("Median time to restore") and **Lead time (median)** ("Commit to
      deployed, median"). Each has its trend below.
   3. In **Team**, choose `Development Team`. The figures now count the runs of that team's Resources: the deploys,
      the updates and the promotions of the earlier missions. If none of them has failed so far, **Change failure rate**
      reads 0% and **MTTR (median)** shows a dash.
   4. In **Environment**, choose `previews`: the page counts no deployment there. The previews of your pull requests
      are left out of these metrics. Choose `dev`, then `prod`, to read each one alone, then go back to **All**.
   5. Scroll to **Team comparison**: one row per team, with its deployments, its failure rate, its time to restore and
      its lead time. **Expand row**, at the start of a row, opens it into the team's Resources.

4. **Make a deployment fail, then fix it**

   The failure rate and the time to restore need a failure. You make one on purpose, in `dev`.

   1. Open your app in `dev` under **Resources** and click **Edit**. In **GitHub repository**, remove the last letter
      of the repository's name. Click **Next**, then **Save changes**.
   2. Open the run named **Update**. It fails. In most cases this takes a few seconds: the step `resolve` succeeds, the
      step `helm` reads **Failed** and the last step is skipped. The log says why: the chart of a repository that does
      not exist cannot be fetched. If `resolve` waits for a build instead, it gives up after 5 minutes and the run
      fails there.
   3. Go back to your app. It reads **Failed**, and **Last run** says: "The deployment failed and some infrastructure
      may have been partially created."
   4. Click **Edit** again and put the letter back. Click **Next**: under **Changes**, the wrong name is struck through
      and the right one follows. Click **Save changes**.
   5. The new run named **Update** takes about ten seconds. When it reads **Succeeded**, your app reads **Deployed**
      again.

5. **Read what changed**

   1. Open **Portal**, then **DORA Metrics**, and choose `Development Team` in **Team**.
   2. **Deployment frequency** counts two more deployments: the failed one and the fix.
   3. **Change failure rate** is no longer 0%: one failed deployment, as a share of all the team's.
   4. **MTTR (median)** has a value: the time between the failed **Update** and the successful one. The faster the
      fix, the shorter it is.
   5. **Lead time (median)** still shows a dash.

6. **Share what you see**

   1. Click **Share**. The panel shows the page's link, with **Copy link**: "The link opens for the page's readers
      only." Under **Who reads and edits**, the switch **Share with the whole tenant** is on. Click **Cancel**.
   2. The filters are part of the page's address. To send someone exactly what you are looking at, for example your
      team over the last 30 days, copy the address from your browser.

## What stays open

- Lead time needs the time of the commit on each deployment. Runs do not carry it yet, even when the Blueprint
  deploys a commit of a linked repository. The guide says where it will come from: repository integrations, "not
  available in this release".
- The guide also names a recovery time based on incidents, "not available yet": it is to come with monitoring
  plugins. The time to restore you read here is based on deployments only.

## Done

You are done when **DORA Metrics** is listed in **Portal**, your app in `dev` reads **Deployed**, and the page, with
`Development Team` chosen in **Team**, shows a value for **Change failure rate** and for **MTTR (median)**.
