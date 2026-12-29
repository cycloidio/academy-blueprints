---
format: cycloid-mission/1
id: create-and-change-a-blueprint
name: Create and change a Blueprint
description: Write a Blueprint of your own and take it from a draft to the upgrade of a Resource.
outcome: At the end, a Resource runs the second version of a Blueprint you wrote.
language: en
duration_minutes: 30
audience:
  - tenant_owner
  - tenant_admin
checks:
  - id: published
    name: Publish a Blueprint
    fact: published_blueprint
  - id: upgraded
    confirm: my sandbox reads Deployed, and its Blueprint card reads Team sandbox v2
---

For the Platform team, as the workspace Owner or an Admin. About 30 minutes. It needs no Git repository, no cloud
account and no cluster: only the Environment `dev` of your workspace.

The Academy's Blueprints come from a Git repository, and Cycloid's editor shows them read-only. Here you write a
Blueprint of your own, kept in Cycloid, and take it through its whole life: a draft, a first version, a Resource
deployed from it, a change, a second version, and the upgrade of the Resource.

The Blueprint is the example of Cycloid's documentation, `Team sandbox`. Its steps only wait a few seconds and
succeed: nothing is created in any cloud. What you learn is how a Blueprint lives, not how to deploy.

## What you will know at the end

- A Blueprint is a definition: a form, actions and the workflows they run.
- Saving stores a draft. Only **Publish** makes a version that people can deploy.
- A Resource keeps the version it was deployed from until someone upgrades it.

1. **Create the draft**

   1. Click the workspace's name at the top of the left menu, then **Workspace settings**.
   2. Under **Catalog**, open **Blueprints**, then click **New Blueprint**. The page has two tabs, **Details** and
      **Definition**, and opens on the second. Open **Details**.
   3. In **Name**, type `Team sandbox`. **Identifier** fills in as `team-sandbox`. It cannot be changed later.
   4. In **Description**, type what the catalog card will say, for example
      `A sandbox for a team: a form with two fields and three actions that only wait.`
   5. Under **Ownership & access**, choose `Platform Team` as **Owner team**. Leave **Visibility** on **Owning team
      only** and **Who can deploy** on **Owner team**. The page confirms: "Only members of Platform Team can see it and
      deploy it."
   6. Leave **Environment** on **Required**.
   7. Open the **Definition** tab. Copy the definition below, click in the editor, and paste it. Paste it rather than
      type it: the editor indents as you type, which breaks the layout of a definition typed line by line. The
      **Problems** bar under the editor must read **No problems detected**.

   ```yaml
   actions:
     - id: deploy
       name: Deploy
       trigger: manual
       workflow: deploy
       form:
         content:
           - id: size
             name: Size
             type: string
             values: [small, medium, large]
             default: small
           - id: contact
             name: Contact email
             type:
               string:
                 format: email
             required: true
             hint: The address to reach about this sandbox.
     - id: restart
       name: Restart
       trigger: manual
       workflow: restart
     - id: destroy
       name: Destroy
       trigger: manual
       workflow: destroy
   workflows:
     deploy:
       steps:
         - id: reserve
           type: sleep
           params:
             duration: 10s
         - id: settle
           type: sleep
           depends_on: [reserve]
           params:
             duration: 5s
     restart:
       steps:
         - id: wait
           type: sleep
           params:
             duration: 5s
     destroy:
       steps:
         - id: wait
           type: sleep
           params:
             duration: 5s
   ```

   The form of the `deploy` action asks two things: a **Size** among three values, and a **Contact email** that must
   be an email address. The three actions each run a workflow of the same name.

2. **Test the form before anything is saved**

   1. Click **Preview**. A panel opens with "The form as developers will see it."
   2. Type an address in **Contact email**, click **Next**, then **Test form**.
   3. Read the answer: "Form is valid. Nothing was deployed."
   4. Close the panel.

3. **Create, then publish version 1**

   1. Click **Create Blueprint**. The badge beside the name reads **Draft**. It is saved, and it is not a version yet.
      The editor now shows your definition as Cycloid stores it, with the keys of each block in alphabetical order.
      Nothing is lost.
   2. Click **Publish**. The dialog says what publishing does: the catalog and new deployments use the new version at
      once, and Resources already deployed keep the version they were deployed with.
   3. Leave **Version label** empty. In **Release notes**, write one line, for example
      `First version: a form with a size and a contact email.`
   4. Click **Publish v1**. The badge becomes **Published v1**.

   Publishing is the gate. Whatever is saved, only a published version reaches the people who deploy.

4. **Deploy a Resource from it**

   1. Come back to the workspace and open **Deploy** in the left menu. Your Blueprint has its card, **Team sandbox**,
      marked v1 and **Ready**.
   2. Click **Deploy** on the card.
   3. **General**: keep `Platform Team` as **Stewarding team** and type `my sandbox` as **Resource name**. Click
      **Next**.
   4. **Environment**: choose `dev`. `prod` is not in the list, and the page says why: "The promotion path starts in
      Development, so its later stages are not listed: they are reached by promoting." Click **Next**.
   5. **Configuration**: in **Contact email**, type `not-an-email` and click **Next**. The form refuses: "Must be a
      valid email address". Replace it with a real address and click **Next**.
   6. **Review**: click **Deploy**.

   The Resource's page opens with the status **Deploying**. After about twenty seconds it reads **Deployed**, and the
   **Details** card of its **Overview** reads **Blueprint** `Team sandbox` v1.

5. **Change the Blueprint**

   1. Open **Workspace settings**, **Blueprints**, and click the row **Team sandbox**. A panel opens.
   2. At the bottom left of the panel, open the **⋯** menu and choose **Edit definition**.
   3. Select everything in the editor and paste the definition below in its place. It is the same definition with one
      more field, **Days to keep**, a number from 1 to 30.

   ```yaml
   actions:
     - id: deploy
       name: Deploy
       trigger: manual
       workflow: deploy
       form:
         content:
           - id: size
             name: Size
             type: string
             values: [small, medium, large]
             default: small
           - id: contact
             name: Contact email
             type:
               string:
                 format: email
             required: true
             hint: The address to reach about this sandbox.
           - id: days
             name: Days to keep
             type:
               number:
                 min: 1
                 max: 30
             default: 7
             hint: How long the sandbox is kept, from 1 to 30 days.
     - id: restart
       name: Restart
       trigger: manual
       workflow: restart
     - id: destroy
       name: Destroy
       trigger: manual
       workflow: destroy
   workflows:
     deploy:
       steps:
         - id: reserve
           type: sleep
           params:
             duration: 10s
         - id: settle
           type: sleep
           depends_on: [reserve]
           params:
             duration: 5s
     restart:
       steps:
         - id: wait
           type: sleep
           params:
             duration: 5s
     destroy:
       steps:
         - id: wait
           type: sleep
           params:
             duration: 5s
   ```

   The new lines are these, under the `contact` field:

   ```yaml
           - id: days
             name: Days to keep
             type:
               number:
                 min: 1
                 max: 30
             default: 7
             hint: How long the sandbox is kept, from 1 to 30 days.
   ```

   4. The badge reads **Published v1** with "unsaved edits", and **Publish** is greyed. Click **Save**. Cycloid
      answers "Saved as a new draft": version 1 keeps serving the catalog until you publish again.
   5. Click **Publish**. In **Release notes**, write what changed, for example
      `Adds Days to keep, from 1 to 30 (7 by default).` Leave **Breaking change** off: a new field with a default
      breaks nothing.
   6. Click **Publish v2**.

6. **Upgrade the Resource**

   1. Open **Resources** in the left menu, then `my sandbox`. Beside its status, a badge reads **Upgrade available**.
      Click it: the **Information** tab opens, and its **Blueprint** card still reads v1, with **Upgrade available
      (v2)**. Publishing changed nothing for the Resource.
   2. On that card, click **Upgrade**. The dialog shows the form of version 2: **Current configuration** keeps your
      two answers, and **New in v2** shows **Days to keep** at its default, 7.
   3. Click **Upgrade to v2**. A message says "Upgraded my sandbox from v1 to v2", and the card now reads v2. No run
      started: the upgrade moves the Resource to the new version's form and actions, and nothing else.
   4. Click **Edit**. In **Days to keep**, type `45` and click **Next**: the form refuses, "Must be at most 30". Type
      `14` and click **Next**.
   5. **Review** lists the change, **Days to keep** from 7 to 14. Click **Save changes**. A run starts and succeeds.
   6. Open the **Overview**. Under **Last run**, **Configured inputs** reads **Days to keep** 14. The **Activity** tab
      keeps the trace: "Blueprint version upgraded", then "Action triggered: Deploy".

## Who can do this

Creating, saving and publishing a Blueprint is for the workspace's Owners and Admins, and for the Blueprint
Maintainers of the team that owns it. Blueprint Maintainer is the role a platform team gives for this work. Cycloid
has no screen to give it yet, so this mission is done by an Owner or an Admin.

## Done

You are done when `my sandbox` reads **Deployed**, its **Blueprint** card reads **Team sandbox** v2, and its
**Configured inputs** show **Days to keep**.

You can keep `my sandbox` and the Blueprint: they use nothing outside Cycloid.
