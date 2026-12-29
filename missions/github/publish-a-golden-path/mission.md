---
format: cycloid-mission/1
id: publish-a-golden-path
name: Publish a "new service" golden path
description: Publish a Blueprint whose run creates a GitHub repository from your template, ready to build.
outcome: At the end, your developers create a new service from the catalog, with no access to GitHub's settings.
language: en
duration_minutes: 25
audience:
  - tenant_owner
  - tenant_admin
requires:
  - mission: create-and-change-a-blueprint
checks:
  - id: published
    confirm: New service reads Published v1, and everyone in the workspace can deploy it
  - id: created
    confirm: My check run created a repository on GitHub, and its ci run is green
  - id: archived
    confirm: The check Resource reads Destroyed, and GitHub shows its repository as archived
---

For the Platform team, as the workspace Owner or an Admin. About 25 minutes. Do **Connect your Git** and **Create
and change a Blueprint** first. You need the GitHub account or organization of **Connect your Git**, and the right
to create a token and repositories there.

A golden path is the way your platform team wants a new service to start: the right template, the right place, a
build that works on the first day. Here you publish it as a Blueprint. A developer fills a short form, and a run
creates the repository from the template `cycloidio/academy-app`, the one your `academy-app` was made from.

The run needs a GitHub token that may create repositories. Cycloid's GitHub App cannot: it reads repositories and
writes to the ones you selected, and it creates none. So you make a token, store it in Cycloid as a credential, and
the Blueprint asks for it by name. Nobody reads its value again, and no developer ever holds it.

## What you will know at the end

- A Blueprint can call an outside API with a secret it never shows: it declares a credential, and a step reads it.
- Where you store a credential decides which Resources can use it.
- A golden path fixes what developers must not choose, and asks only for what they know.

1. **Create a token on GitHub**

   1. Signed in to GitHub as the account that will create the repositories, open
      `https://github.com/settings/tokens/new?scopes=public_repo&description=cycloid-new-service`. GitHub may ask
      you to confirm with your password or your passkey. The page is the form **Generate new token (classic)**, and
      you also reach it from your profile picture: **Settings**, **Developer settings**, **Personal access tokens**,
      **Tokens (classic)**, **Generate new token**.
   2. **Note** already reads `cycloid-new-service`. In **Expiration**, choose a short time, for example 7 days.
   3. Under the scopes, `public_repo` is already ticked. Tick nothing else.
   4. Click **Generate token**, then copy the token. Keep the page open until the next step is done: treat the
      token like a password, and paste it nowhere but in Cycloid.

   Know what this token reaches: every public repository this account can write to, in every organization it
   belongs to. For a trial, use an account or an organization made for tests, not your company's main one. If the
   organization uses SAML single sign-on, GitHub asks you to authorize the token for it.

2. **Store the token on the developers' team**

   1. In Cycloid, open **More**, then **Teams** in the left menu, and open `Development Team`.
   2. In the team's menu, under **Configure**, open **Credentials** and click **Add credential**. The panel says
      where it goes: "Stored on Development Team: authenticates it at deploy time."
   3. In **Name**, type `GitHub new service`. In **Description**, write what it is for, for example
      `A GitHub token that creates repositories for new services`.
   4. Leave **Type** on **Generic secret**. Paste the token in **Value**.
   5. Leave **Rotation policy** on **Manual**. In **Expires**, set the day the token ends on GitHub: Cycloid then
      warns you before it does.
   6. Click **Add credential**. A message says "Credential added", and the row reads **Generic secret** and
      **Active**.

   The value is written and never shown again, to anyone. A Resource looks for its credentials on itself first,
   then on its Environment, its Provider, its team, and last among the workspace's shared ones. Stored on
   `Development Team`, this token serves the Resources that team holds, and no other.

3. **Create the Blueprint**

   1. Click the workspace's name at the top of the left menu, then **Workspace settings**. Under **Catalog**, open
      **Blueprints**, click **New Blueprint**, and open the **Details** tab.
   2. In **Name**, type `New service`. **Identifier** fills in as `new-service`. In **Description**, type what the
      catalog card will say, for example `A new service: a GitHub repository made from the team's template.`
   3. Under **Ownership & access**, choose `Platform Team` as **Owner team**. Set **Visibility** to **All teams in
      the tenant** and **Who can deploy** to **Whole workspace**. The line under them sums it up: "Everyone in this
      workspace can see it. Developers and above can deploy it; Viewers can't."
   4. Under **Deployment**, set **Environment** to **No environment (global)**: "Resources belong to the tenant,
      outside any environment." A repository belongs to no Environment: the service it holds is deployed to `dev`
      and promoted to `prod` by another Blueprint.
   5. Open the **Definition** tab. Copy the definition below, click in the editor, and paste it.
   6. In the editor, replace `your-github-owner` with the name of your GitHub account or organization, in
      lowercase. It is on one line only. The **Problems** bar under the editor must read **No problems detected**.

   ```yaml
   credentials:
     - id: github
       type: generic-secret
       required: true
       description: A GitHub token that may create public repositories for the owner below
   update_action: update
   property_schema:
     - id: repository
       name: Repository
       type: string
       display: catalog
     - id: repository_url
       name: Repository address
       type: string
       display: catalog
   actions:
     - id: deploy
       name: Create
       trigger: manual
       workflow: create
       form:
         content:
           - id: owner
             name: GitHub owner
             type: string
             required: true
             values: [your-github-owner]
             hint: The account or organization that receives the repository. The platform team chose it.
           - id: name
             name: Repository name
             type:
               string:
                 pattern: '^[a-z0-9][a-z0-9-]*$'
             required: true
             hint: Lowercase letters, digits and hyphens, for example orders-api.
           - id: description
             name: Description
             type: string
             required: true
             hint: One line on what the service does. It becomes the repository's description.
     - id: update
       name: Update
       trigger: manual
       workflow: update
       form:
         content:
           - id: description
             name: Description
             type: string
             required: true
             hint: One line on what the service does. It becomes the repository's description.
     - id: destroy
       name: Archive the repository
       trigger: manual
       workflow: archive
   workflows:
     create:
       steps:
         - id: create
           type: http
           params:
             credential: github
             url: https://api.github.com/repos/cycloidio/academy-app/generate
             method: POST
             headers:
               Accept: application/vnd.github+json
               Authorization: !jq '"Bearer " + .credentials.github.value'
             body:
               owner: !jq '.fields.owner.value'
               name: !jq '.fields.name.value'
               description: !jq '.fields.description.value'
               private: false
         - id: address
           type: shell
           depends_on: [create]
           outputs: [repository, repository_url]
           params:
             image: alpine:3.24.4@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf
             script: !jq '(.fields.owner.value + "/" + .fields.name.value) as $r
               | "set -eu\n"
               + "echo \"repository=" + $r + "\" >> \"$CYCLOID_OUTPUT\"\n"
               + "echo \"repository_url=https://github.com/" + $r + "\" >> \"$CYCLOID_OUTPUT\""'
     update:
       steps:
         - id: describe
           type: http
           params:
             credential: github
             url: !jq '"https://api.github.com/repos/" + .fields.owner.value + "/" + .fields.name.value'
             method: PATCH
             headers:
               Accept: application/vnd.github+json
               Authorization: !jq '"Bearer " + .credentials.github.value'
             body:
               description: !jq '.fields.description.value'
     archive:
       steps:
         - id: archive
           type: http
           params:
             credential: github
             url: !jq '"https://api.github.com/repos/" + .fields.owner.value + "/" + .fields.name.value'
             method: PATCH
             headers:
               Accept: application/vnd.github+json
               Authorization: !jq '"Bearer " + .credentials.github.value'
             body:
               archived: true
   ```

   Read it from the top:

   - `credentials` declares that the Blueprint needs a **Generic secret** and calls it `github`. The definition
     holds no secret: it names one.
   - The form of **Create** asks three things. **GitHub owner** has one allowed value, yours: developers see where
     the repository goes and cannot change it. **Repository name** must match a pattern. **Description** is free.
   - The workflow `create` has two steps. The `http` step asks GitHub to make a repository from the template, with
     the token in its `Authorization` header. The `shell` step writes the repository's name and address on the
     Resource, as the two properties `property_schema` declares.
   - `update_action: update` is what **Edit** runs: it changes the repository's description, and creates nothing.
   - The action with the id `destroy` takes the place Cycloid keeps for a destroy: the **Actions** menu of a
     Resource lists it under **Destructive actions**, with the name you give it. Here it archives the repository
     on GitHub. It deletes no code, and the token could not.

4. **Test the form, then publish**

   1. Click **Preview**. A panel opens with "The form as developers will see it." **GitHub owner** shows your
      owner as the only available option, selected for you.
   2. In **Repository name**, type `My Service` and click **Next**. The form refuses: "Must use lowercase letters,
      digits and hyphens, starting with a letter or a digit". Cycloid wrote that sentence from the pattern. It
      also says "Description is required".
   3. Type `my-service`, fill **Description**, click **Next**, then **Test form**. The panel answers "Form is
      valid. Nothing was deployed." Close the panel.
   4. Click **Create Blueprint**. The badge beside the name reads **Draft**.
   5. Click **Publish**. In **Release notes**, write one line, for example
      `First version: a repository from the academy-app template.` Click **Publish v1**.

5. **Run it once**

   A platform team tries its own path before it tells the developers.

   1. Come back to the workspace and open **Deploy** in the left menu. On the **New service** card, click
      **Deploy**.
   2. On **General**, change **Stewarding team** to `Development Team`: the token is stored on that team. Type a
      **Resource name**, for example `path check`. Click **Next**.
   3. On **Resource Group**, leave **No resource group** and click **Next**. The form has no **Environment** step:
      this Blueprint has none.
   4. On **Credentials**, `GitHub new service` is already selected, with the team it is stored on. You see its
      name, never its value. Click **Next**. If the step says "No Generic secret credential for github" instead,
      the stewarding team is not `Development Team`: click **Back** twice and change it.
   5. On **Configuration**, type `golden-path-check` in **Repository name** and `A check of the new service path`
      in **Description**. Click **Next**.
   6. On **Review**, click **Deploy**. The Resource's page opens. On its **Last run** card, click **Open run**.
      The run named **Create** has two steps, `create` and `address`, and ends in a few seconds. The log of
      `create` shows the call and GitHub's answer, `201 Created`, never the token.
   7. The Resource reads **Deployed**. In its menu, under **Observe**, open **Properties**. Under **Values**, read
      **Repository** and **Repository address**, and open the address in a new browser tab.

   If the run fails and the log of `create` reads `401 Unauthorized`, GitHub refused the token: it was pasted
   wrong, or it expired. On the team's **Credentials** page, open the menu at the end of the credential's row,
   choose **Rotate** and paste a good one. Then deploy again.

   On GitHub, the new repository holds the template's files, and its **Actions** tab shows a first run named
   `ci`: it tests the app, then publishes its image and its chart. The service builds before anyone wrote a line.

6. **Archive the check repository**

   1. On the Resource `path check`, open **Actions**. Under **Destructive actions**, choose **Archive the
      repository**. Do not take **Archive** under **Lifecycle**: that one only hides the Resource from Cycloid's
      lists, and calls nothing.
   2. A dialog asks "Run **Archive the repository** on **path check**?" Under **What will happen**, it warns that
      the infrastructure is removed with its data and cannot be restored. That is Cycloid's warning for every
      action in this place, whatever the action does. Yours archives, and deletes nothing.
   3. Type the Resource's slug, `path-check`, as the dialog asks, and click **Archive the repository**.
   4. The run named **Archive the repository** calls GitHub once. The Resource stays in Cycloid, and now reads
      **Destroyed**.
   5. On GitHub, reload the repository's page. A banner says it was archived and is now read-only.

   An archived repository keeps its code and its history, and its owner can unarchive or delete it in the
   repository's **Settings**. Deleting it is yours to do there: the path never deletes.

## What stays open

Your developers can now create a service by themselves. A new repository is not yet in Cycloid: a workspace Owner
or Admin adds it under **Repositories**, as you did for `academy-app` in **Connect your Git**. If the GitHub App
was installed on selected repositories only, first add the new repository to that selection: **Choose on GitHub**,
on the **Configuration** tab of the GitHub plugin.

When the trial ends, delete the token on GitHub, under **Personal access tokens**, and the credential in Cycloid.

## Done

You are done when **New service** reads **Published v1**, your check run created a repository whose `ci` run is
green, the Resource `path check` reads **Destroyed**, and GitHub shows its repository as archived.
