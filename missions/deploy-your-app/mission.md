---
format: cycloid-mission/1
id: deploy-your-app
name: Deploy your app from the catalog
description: Deploy your app from a Blueprint of the catalog, then link it to its repository.
outcome: At the end, your app runs in dev, and Cycloid shows its pull requests.
language: en
duration_minutes: 15
checks:
  - id: deployed
    confirm: My app reads Deployed, and the page at its App address shows my message and dev
  - id: linked
    confirm: Repository, under Information, names my academy-app
---

For the Development team. About 15 minutes. Do **Connect your Git** and **Create your cluster** first: this mission
deploys your `academy-app` on that cluster.

Here a developer puts a service online without asking anyone: you pick a Blueprint the platform team published, fill
a short form, and a run does the work. You then tie the running app to its code, so that Cycloid shows its pull
requests.

## What you will know at the end

- A Blueprint from the catalog becomes a Resource, and a run does the work.
- The form asks for what a developer knows. The cluster's credential is found for you.
- A Resource linked to a repository shows that repository's pull requests.

1. **Deploy the app**

   1. In the left menu, open **Deploy**. On the **Academy App (Kubernetes)** card, click **Deploy**.
   2. On **General**, change **Stewarding team** to `Development Team`: the form opens on another team. **Code Owner**
      follows. Type a **Resource name**, for example `my app`. In **Description**, write one line on what the app
      does, for example `The team's web app`: it is written now, and Cycloid has no control to change it once the app
      is deployed. Click **Next**.
   3. On **Environment**, choose `dev`. `prod` is not in the list, and the page says why: "The promotion path starts in
      Development, so its later stages are not listed: they are reached by promoting." Click **Next**.
   4. On **Credentials**, the cluster's kubeconfig is already selected: "The only Kubeconfig credential available at the
      provider scope; it is used automatically." You see its name, never its value. Click **Next**.
   5. On **Configuration**, type your repository in **GitHub repository** as `owner/name`, in lowercase, for example
      `my-account/academy-app`. **Cluster** already shows your cluster. Keep the **Message** or type your own: it is
      the title of the page. Click **Next**.
   6. On **Review**, read the summary, then click **Deploy**.

   The Resource's page opens with the status **Deploying**. Click **Open run** to follow the run named **Deploy**. It
   has three steps: `resolve` finds the commit to deploy, `helm` installs the app on the cluster, and `address` reads
   where it answers. It ended in about twenty seconds on the day this was written.

   The form asked for no commit. The first deployment takes the latest commit of the repository's default branch, and
   the log of `resolve` says which.

2. **Look at what you got**

   1. When the run reads **Succeeded**, go back to the Resource. Its status is **Deployed**.
   2. Under **Properties**, read the lines the run wrote: **Commit deployed**, **Replicas** and **App address**.
   3. Open the **App address** in a new browser tab. The page shows your message, the commit, the environment `dev`
      and the replica that answered.

   The address is plain HTTP: a cluster with no domain name of its own has no certificate. A real service gets a domain
   name and HTTPS from the platform team.

3. **Link the app to its repository**

   1. On the Resource's page, open the **Information** tab. At the bottom, **Repository** says "No repository linked
      yet." Click **Link a repository**.
   2. In **Repository**, pick your `academy-app`. The list holds the repositories your teams hold.
   3. Leave **Folder** empty, which means the whole repository, and keep the **Branch** shown, the default one.
   4. Click **Link**. A message says the Resource is linked.

   **Repository** now names the repository and its branch, and the Resource's menu gains **Pull requests** under
   **Code**. It is empty for now. Linking gives nobody access to the repository: the dialog says so.

## What stays open

At the bottom of the **Overview**, the **Promotion readiness** card reads **To Production** and **Ready**. Promoting
is a later mission.

## Done

You are done when the Resource reads **Deployed**, the page at its **App address** shows your message and `dev`, and
**Repository**, under **Information**, names your `academy-app`.
