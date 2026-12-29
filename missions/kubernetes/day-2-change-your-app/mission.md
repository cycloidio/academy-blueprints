---
format: cycloid-mission/1
id: day-2-change-your-app
name: "Day-2: change your app"
description: Change your app in three ways, with new code, a new setting and more replicas.
outcome: At the end, your app runs your new commit and your new message on two replicas.
language: en
duration_minutes: 15
requires:
  - mission: deploy-your-app
checks:
  - id: edited
    name: Change a setting with Edit
    fact: ran_action
    match:
      action: update
  - id: changed
    confirm: Commit deployed is my new commit, and Replicas reads 2
---

For the Development team. About 15 minutes, of which a few are a wait. Do **Deploy your app from the catalog** first.

A service lives long after its first deployment. Here you change yours in the three ways a developer does every week:
new code, a new setting, and more replicas. Each one is a click on the Resource and a run you can read afterwards.

## What you will know at the end

- An action is something the platform team lets you run on a Resource, with a form or without one.
- **Edit** changes the settings of the first form and keeps the code that runs.
- Every change is a run, kept in the Resource's history with who started it.

1. **Change the code**

   1. On GitHub, in your `academy-app`, open `src/app.js` and change the size of the page's title: replace
      `font-size: 1.75rem` with `font-size: 2.25rem`. Commit to the default branch.
   2. Open the repository's **Actions** tab and wait until the `ci` run of your commit is green, about a minute and a
      half. It publishes the image of that commit.

   Leave the default message in the code as it is: a unit test checks it. The message is a setting, and you change it in
   Cycloid in step 3.

2. **Deploy the latest commit**

   1. In Cycloid, open your app under **Resources**. Click **Actions**, then **Deploy latest commit**.
   2. The action has no form. Cycloid asks "Run Deploy latest commit on my app?" Click **Deploy latest commit**.
   3. When the run reads **Succeeded**, about twenty seconds later, read **Commit deployed** under **Properties**: it is
      your new commit.
   4. Reload the page at the **App address**: the title is larger, and the commit shown is the new one.

   In a team, the CI hands each new build to Cycloid by itself. Here you press the button: the action reads the latest
   commit of the default branch, waits until its image is published, and deploys it.

3. **Change a setting**

   1. Click **Edit**. The panel says: "Saving runs the Blueprint's "Update" action." It opens on **Configuration**, with
      the fields of the first form.
   2. Change the **Message**, for example to `Hello from my team`. Click **Next**.
   3. On **Review**, under **Changes**, the old message is struck through and the new one follows. Click **Save
      changes**.

   The Resource reads **Updating** while the run named **Update** works, and **Edit** waits until it ends. The log of
   its first step says that it deploys the commit the Resource holds: an edit changes settings, never the code. Reload
   the app's page to see the new title.

   After the run, the **Configured inputs** of the **Overview** may still show the old message. Reload the page.

4. **Scale**

   1. Click **Actions**, then **Scale**.
   2. Choose `2` under **Replicas**. The form says: "How many replicas of the app run at the same time. The platform
      team allows 1 to 3."
   3. Click **Scale**. When the run ends, **Replicas** under **Properties** reads `2`.
   4. Reload the app's page a few times: the replica that answers changes.

5. **Read the history**

   Open the **Runs** tab of the Resource. It lists the four runs, the newest first: **Scale**, **Update**, **Deploy
   latest commit** and **Deploy**, each with its status, who started it, when, and how long it took. Click one to read
   its steps and its log.

## What stays open

Your app keeps running: the next missions use it. Nothing here needed the platform team, and everything you did is
in the history.

## Done

You are done when **Commit deployed** is your new commit, the app's page shows your new message, and **Replicas**
reads `2`.
