---
format: cycloid-mission/1
id: connect-your-git
name: Connect your Git
description: Copy the sample app, connect GitHub through Cycloid's GitHub App, and hand it to the developers.
outcome: At the end, Cycloid reads your copy of the sample app, and the Development Team holds it.
language: en
duration_minutes: 15
audience:
  - tenant_owner
checks:
  - id: ci
    confirm: The ci run of my academy-app is green
  - id: repository
    confirm: academy-app is listed under Repositories with Development Team and Reachable
---

For the Platform team, as the workspace Owner. About 15 minutes. You need a GitHub account, personal or of an
organization, where you can create a repository and install a GitHub App.

This mission gives your developers a service to work on and lets Cycloid read it. You first make your own copy of the
sample app. You then connect GitHub to the workspace through Cycloid's GitHub App, for that one repository, and hand
the repository to the developers' team.

The connection is an App installed on your account, not a person's token: it keeps working when someone leaves, and
you choose which repositories it reaches.

## What you will know at the end

- A plugin is how the workspace talks to an outside system, and it runs on your runner.
- The GitHub App reaches only the repositories you select.
- A repository in Cycloid belongs to a team, like any Resource.

1. **Make your copy of the sample app**

   1. On GitHub, open the template `cycloidio/academy-app` and click **Use this template**, then **Create a new
      repository**.
   2. Choose the **Owner**, name the repository `academy-app` and keep it **Public**. Leave **Include all branches**
      off. Click **Create repository**.
   3. Open the new repository's **Actions** tab. A first run named `ci` starts by itself: it tests the app, then
      publishes its image and its chart to your account's packages. Wait until it is green, about a minute.

   Keep the repository public: the cluster pulls the image with no credential.

2. **Enable the GitHub plugin**

   1. In Cycloid, open **Settings**, then **Plugins** under **Platform**, and open **GitHub**. The switch at the top
      right of its page is off.
   2. Read **Permissions**: "The plugin can only access what it declares here." It may push data records on Resource
      pages, update Resource property values, and make HTTP requests to `api.github.com`.
   3. Turn the switch on. A message says "Plugin enabled". Nothing else is asked.

   The plugin's work runs on your runner. After its first sync, **Recent executions** on this page names the runner
   that did each one.

3. **Install the GitHub App**

   1. Open the plugin's **Configuration** tab. Under **Authentication**, **GitHub App** is marked **Recommended**.
      Click **Install GitHub App**. GitHub opens.
   2. Choose the account that owns your `academy-app`.
   3. Under **Repository access**, choose **Only select repositories** and select `academy-app`.
   4. Read the permissions: read access to actions, checks and metadata; read and write access to code, commit
      statuses, deployments and pull requests. The page also says where GitHub sends you next: back to Cycloid.
   5. Click **Install & Authorize**. GitHub may ask you to confirm with your password or your passkey.
   6. Back in Cycloid, open the plugin's **Configuration** tab again. **GitHub App** now reads **In use**, with your
      account, the day it was connected and the repositories it reaches.

   On the **Overview** tab, **Health** reads **Healthy** after the next sync, a few minutes later. **Choose on GitHub**
   takes you back to GitHub to change the selected repositories, and **Disconnect** ends the connection.

   The **Configuration** tab may show a notice: "Workflow dispatch needs Actions read and write access". These missions
   do not use workflow dispatch, and the notice says it: "Repository reads still work."

4. **Add the repository for the developers**

   1. In the left menu, open **More**, then **Repositories**. Click **Add**, then **From GitHub**.
   2. The dialog **Add repositories** lists what the App reaches: "Each repository becomes a resource of the team you
      pick. Cycloid then reads its pull requests." Tick `academy-app`.
   3. On its row, open **Select team…** and choose `Development Team`. The dialog says who will see it: the members of
      `Development Team` and of its parent teams.
   4. Click **Add repository**. A message says "Repository added".

   The repository's row reads **GitHub App** as provider, `Development Team` as stewarding team and **Reachable** as
   status.

## What stays open

Cycloid can now read this repository and write to it: commit statuses, deployments and comments on pull requests. It
cannot reach any other repository of your account until you select it on GitHub.

## Done

You are done when the `ci` run of your `academy-app` is green, the GitHub plugin's **Configuration** tab reads **In
use** for **GitHub App**, and `academy-app` is listed under **Repositories** with `Development Team` and
**Reachable**.
