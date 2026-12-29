---
format: cycloid-mission/1
id: set-up-previews
name: Set up previews
description: Say once how your app's pull requests become previews.
outcome: At the end, a pull request of your app can be deployed as a preview.
language: en
duration_minutes: 10
audience:
  - team_lead
requires:
  - mission: deploy-your-app
checks:
  - id: saved
    confirm: "Preview settings saved with Source environment dev, Link url and Build references {sha}"
---

For the Development team, by its Team lead. About 10 minutes. Do **Deploy your app from the catalog** first, with the
app linked to its repository.

A preview is your app deployed again for one pull request, so that a reviewer opens the change running before it
merges. Here you say once how your app's pull requests become previews. Deploying one is the next mission.

Changing these settings takes the right to manage the app, which the team's lead has. Deploying a preview takes less:
whoever can edit the app can.

## What you will know at the end

- Previews run in an Environment of their own, outside the promotion path, where everything expires.
- A preview runs what `dev` runs, plus the build of the pull request.
- A preview deploys only a build that its checks prove exists.

1. **Look at where previews run**

   1. In the left menu, open **More**, then **Environments**, and open `previews`. Its type is **Sandbox**.
   2. On its **Overview**, read the **Resource expiry** card: a default of 3 days and a maximum of 7 days.

   Cycloid created this Environment when it prepared your workspace. There is nothing to change.

2. **Fill the preview settings**

   1. Open your app under **Resources**, then **Pull requests** in its menu, and click **Preview settings**. A banner
      says: "Nobody can deploy a preview until the settings are complete".
   2. **Environment** already reads `previews`.
   3. Set **Source environment** to `dev`. A preview runs the version this Environment runs.
   4. Set **Link** to `url`. It is the property a preview opens: your app's address. The list shows the properties
      under their technical names.
   5. Under **Build is ready when**, keep **All checks passed**.
   6. Under **Build references**, replace the commit shown with `{sha}`. A pull request fills it with its own latest
      commit, the one whose image your `ci` published.
   7. Keep **Follow pushes** and **Comment on pull requests** on.
   8. Click **Save**. A message says "Preview settings saved".

## What stays open

A preview runs a pull request's code at a public address before anyone has reviewed it. The sample app holds no
secret. With your own app, put a sign-in or an allow-list in front of its previews.

Pushes from forks are never followed, and the panel says so.

## Done

You are done when **Preview settings** saves with **Source environment** `dev`, **Link** `url` and **Build
references** `{sha}`.
