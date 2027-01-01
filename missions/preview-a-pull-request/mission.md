---
format: cycloid-mission/1
id: preview-a-pull-request
name: Preview a pull request
description: Open a pull request, deploy its preview, push again, then merge and watch the preview go away.
outcome: At the end, you have seen a change running before it merged.
language: en
duration_minutes: 20
checks:
  - id: seen
    confirm: I saw my change at the preview's address
  - id: followed
    confirm: The preview's Commit deployed followed my second push
  - id: removed
    confirm: The preview was removed after the merge
---

For the Development team. About 20 minutes, of which a few are waits. Do **Set up previews** first, or have your
team's lead do it.

Here you see a change running before it merges. You open a pull request, deploy its preview with one click, push
again and watch the preview follow, then merge and watch it go away. Nobody cleans up.

## What you will know at the end

- A preview is a Resource of its own, in the `previews` Environment, tied to one pull request.
- It follows the pushes once their checks pass, and ends when the pull request is merged or closed.
- Cycloid tells the reviewers where to look, in a comment on the pull request.

1. **Open a pull request**

   1. On GitHub, in your `academy-app`, create a branch, for example `blue-title`. Use a branch of the repository, not
      a fork.
   2. On that branch, in `src/app.js`, give the page's title a colour: after `font-size: 2.25rem;` add
      `color: #1d4ed8;`. Commit.
   3. Open a pull request from your branch to the default branch.

2. **Deploy the preview**

   1. In Cycloid, open your app under **Resources**, then **Pull requests**. Your pull request is listed, with its
      checks: a count of those running, then "4 passed" about a minute and a half later.
   2. On its row, click **Deploy preview**.
   3. Read the dialog. **Runs in** is `previews`. **From the pull request** is your app at the commit of the pull
      request, with "Checks passed" under it. **Expires** reads "3d after the last push, at most 7d". **Lifecycle** says
      it follows pushes and ends when the pull request is merged or closed. The last line says that you deploy it as
      yourself, on your own rights.
   4. Click **Deploy preview**. About half a minute later the row reads **Deployed**, with **Open**.
   5. Click **Open**. Your change runs at an address of its own, beside `dev`. The page shows the commit of the pull
      request and the message of `dev`.

3. **Read what Cycloid wrote on GitHub**

   Open the pull request on GitHub. A comment by Cycloid's App is headed **Previews**: your app, **Deployed**, a link to
   the preview, when it expires and a link back to Cycloid. It ends on "Removed when this pull request is merged or
   closed." Cycloid keeps this one comment up to date.

4. **Push again**

   1. On your branch, change the colour to `#1e3a8a` and commit.
   2. Wait for the checks of the new commit, about a minute and a half. You click nothing.
   3. In Cycloid, click the pull request's row, then **View preview** in the panel. The preview is a Resource named
      after your app and the pull request. Its last run is an **Update**, and **Commit deployed** is your new commit.

   On the preview's page, **Redeploy** is greyed while the preview runs the latest commit, **Extend** gives it more
   time within the Environment's maximum, and **Delete preview** ends it now. The preview has one replica, whatever the
   scale of `dev`.

5. **Merge**

   1. On GitHub, merge the pull request.
   2. Read Cycloid's comment again: it now reads **Removing**.
   3. In Cycloid, the app's **Pull requests** tab is empty again, and the preview's Resource ends as **Destroyed**.

## What stays open

The merge put a new commit on the default branch. `dev` still runs the earlier one until you run **Deploy latest
commit**, as in **Day-2: change your app**.

## Done

You are done when you have seen your change at the preview's address, the preview's **Commit deployed** followed your
second push, and the preview was removed after the merge.
