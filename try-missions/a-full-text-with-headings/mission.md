---
format: cycloid-mission/1
id: try-a
name: Try A, full text with headings
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
requires:
  - mission: tenant:day-2-change-your-app
checks:
  - id: deployed
    name: Deploy a Resource to a development Environment
    fact: deployed
    match:
      environment_type: development
  - id: seen
    confirm: I read the three steps
---

For the Development team. About 15 minutes. Shape 1: one numbered list for the whole mission, each step with a
bold title and its own content.

Here you change your app in three ways. Each one is a click on the Resource and a run you can read afterwards.

## What you will know at the end

- An action is something the platform team lets you run on a Resource.
- **Edit** changes the settings of the first form and keeps the code that runs.

1. **Change the code**

   On GitHub, in your `academy-app`, open `src/app.js` and change the size of the page's title.

   1. Replace `font-size: 1.75rem` with `font-size: 2.25rem`.
   2. Commit to the default branch.
   3. Open the **Actions** tab and wait until the `ci` run is green.

   Leave the default message in the code as it is: a unit test checks it.

2. **Deploy the latest commit**

   - Open your app under [your Resources](/catalog). Click **Actions**, then **Deploy latest commit**.
   - When the run reads **Succeeded**, read **Commit deployed** under **Properties**.

   ```
   font-size: 2.25rem
   ```

   In a team, the CI hands each new build to Cycloid by itself.

3. **Change a setting**

   Click **Edit**. Change the **Message**, then click **Save changes**.

   > A quoted line, to see how it is drawn.

## What stays open

Your app keeps running: the next missions use it.

## Done

You are done when the app's page shows your new message.
