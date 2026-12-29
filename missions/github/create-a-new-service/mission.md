---
format: cycloid-mission/1
id: create-a-new-service
name: Create a new service from the golden path
description: Create a new service from the catalog, get its repository on GitHub, and deploy it.
outcome: At the end, a service you created from a form runs in dev, built from its own repository.
language: en
duration_minutes: 20
requires:
  - mission: deploy-your-app
checks:
  - id: created
    confirm: My new service reads Deployed, and Repository address opens its repository on GitHub
  - id: built
    confirm: The ci run of the new repository is green
  - id: running
    confirm: The new service runs in dev, and the page at its App address shows my message
---

For the Development team. About 20 minutes. Do **Deploy your app from the catalog** first, and have the platform
team do **Publish a "new service" golden path**: this mission uses the Blueprint it publishes.

Starting a service usually means a ticket: someone creates the repository, copies a pipeline, sets the build. Here
the platform team published that work as a Blueprint, **New service**. You fill a short form, a run creates the
repository from the team's template, and you deploy it with the Blueprint you already know.

## What you will know at the end

- A Blueprint can create more than infrastructure: here, a repository with its build.
- The run uses a GitHub token you never see, and never hold.
- A service made from the template deploys like the first one, with no new setup.

1. **Create the service**

   1. In the left menu, open **Deploy**. On the **New service** card, click **Deploy**.
   2. On **General**, change **Stewarding team** to `Development Team` if the form opens on another team: the
      path's GitHub token is stored on that team. Type a **Resource name**, for example `orders api`, and one line
      in **Description**. Click **Next**.
   3. On **Resource Group**, leave **No resource group** and click **Next**. The form asks for no Environment: a
      repository belongs to none.
   4. On **Credentials**, `GitHub new service` is already selected, with the team it is stored on. You see its
      name, never its value. Click **Next**.
   5. On **Configuration**, **GitHub owner** is already chosen: the platform team decided where new services live.
      In **Repository name**, type `orders-api`. Capital letters and spaces are refused. In **Description**, write
      one line on what the service does: it becomes the repository's description. Click **Next**.
   6. On **Review**, click **Deploy**. The Resource's page opens. On its **Last run** card, click **Open run**.

   The run named **Create** has two steps and ends in a few seconds. `create` asks GitHub for a repository made
   from the template, and its log shows GitHub's answer, `201 Created`. `address` writes the repository's name and
   address on the Resource.

2. **Look at what you got**

   1. The Resource reads **Deployed**. In its menu, under **Observe**, open **Properties**. Under **Values**, read
      **Repository**, your owner and the name you typed, and **Repository address**.
   2. Open the address in a new browser tab. On GitHub, the repository holds the template's files: the app, its
      tests, its `Dockerfile`, its chart and its workflow.
   3. Open its **Actions** tab. A run named `ci` started by itself: it tests the app, then publishes its image and
      its chart. Wait until it is green, about a minute.

   You created a repository on GitHub without any right to create one there. The run did it, with the token the
   platform team stored, in the place and from the template it chose.

3. **Bring the repository into Cycloid**

   Adding a repository to the workspace is for its Owners and Admins. If that is not you, ask the platform team for
   this step.

   1. In the left menu, open **More**, then **Repositories**. Click **Add**, then **From GitHub**.
   2. In the dialog **Add repositories**, search for `orders-api` and tick it. If it is not listed, the GitHub App
      reaches selected repositories only: the platform team adds this one to the selection first.
   3. On its row, open **Select team…** and choose `Development Team`. Click **Add repository**.

   A message says "Repository added". In the list, its row reads **GitHub App**, `Development Team` and
   **Reachable**.

4. **Deploy the new service**

   1. Open **Deploy**. On the **Academy App (Kubernetes)** card, click **Deploy**.
   2. On **General**, choose `Development Team` as **Stewarding team**, type `orders` as **Resource name** and one
      line in **Description**. Click **Next**.
   3. On **Environment**, choose `dev`. Click **Next**, then **Next** again on **Credentials**.
   4. On **Configuration**, type the new repository in **GitHub repository**, as the property **Repository** wrote
      it, for example `my-account/orders-api`. Leave **Cluster** as it is. Type your own **Message**, for example
      `Orders`. Click **Next**, then **Deploy**.
   5. When the Resource reads **Deployed**, open **Properties** and then its **App address**, in a new browser tab.
      The page shows your message and `dev`.

   This is the same Blueprint and the same cluster as your first app. Nothing was set up for the new service:
   the template gave it a build that publishes what the Blueprint deploys.

5. **Change the repository's description**

   1. Open **Resources**, then `orders api`, the Resource of the repository. Click **Edit**.
   2. The panel opens on **Configuration** and asks one thing, **Description**. Change it and click **Next**.
   3. **Review** shows the change, the old line struck out and the new one beside it. Click **Save changes**.
   4. A run named **Update** calls GitHub once. Reload the repository's page on GitHub: its description changed.

   **Edit** does not create the repository again. The platform team decided what a change means on this path, as
   it decided what a creation means.

## What stays open

The two Resources stand for two things: `orders api` is the repository, and `orders` is the service running in
`dev`. Link `orders` to its repository, set up its previews and promote it as you did for your first app.

The Resource `orders api` has one more action, **Archive the repository**, in its **Actions** menu under
**Destructive actions**. It archives the repository on GitHub: it becomes read-only, and nothing is deleted. The
Resource stays, marked **Destroyed**. Cycloid's dialog warns of a removal that cannot be restored: that is its
warning for every action in this place, and this one only archives. Keep it for a service you no longer need.

## Done

You are done when `orders api` reads **Deployed** with a **Repository address**, the `ci` run of the new repository
is green, and the page at the **App address** of `orders` shows your message and `dev`.
