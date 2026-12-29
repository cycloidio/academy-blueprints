---
format: cycloid-mission/1
id: create-your-cluster
name: Create your cluster
description: Deploy a small Kubernetes cluster from the catalog and tell Cycloid how to reach it.
outcome: At the end, your apps have a cluster to run on, and your developers can see it.
language: en
duration_minutes: 15
audience:
  - tenant_owner
requires:
  - mission: connect-your-cloud
checks:
  - id: cloud
    name: A cloud account is connected
    fact: provider_connected
  - id: deployed
    name: Deploy the cluster to a development Environment
    fact: deployed
    match:
      environment_type: development
  - id: connected
    confirm: The cluster's Provider reads Connected, and each Environment shows both Providers
  - id: shared
    confirm: Development Team is listed under Can view on the cluster
---

For the Platform team, as the workspace Owner. About 15 minutes, of which a few are a wait. Do **Connect your cloud**
first: this mission deploys into the AWS account it connected.

Here you make the place where your apps will run, from the catalog: one AWS machine running K3s, a certified
Kubernetes distribution. It is the platform team's first deployment from the catalog. You then tell Cycloid how to
reach the cluster, which is the one step of these missions where you carry a secret by hand.

This cluster is sized for a trial: one machine, with no spare. That is not how production runs. What you deploy on it
in the next missions is deployed the same way on a managed cluster.

## What you will know at the end

- A Blueprint from the catalog becomes a Resource, and a run does the work.
- A cluster is a Provider too: Environments reach it through the same kind of link as the cloud account.
- A team sees another team's Resource only when it is given access.

1. **Deploy the cluster**

   1. In the left menu, open **Deploy**. On the **Academy cluster** card, click **Deploy**.
   2. On **General**, keep `Platform Team` as **Stewarding team** and type a **Resource name**, for example
      `my cluster`. Click **Next**.
   3. On **Environment**, choose `dev`. `prod` is not in the list: the promotion path starts in Development. Click
      **Next**.
   4. On **Credentials**, the credential of the last mission is already selected under `aws_oidc`: "The only aws-oidc
      credential available at the provider scope is selected." Leave `aws_key` without one. Click **Next**.
   5. On **Configuration**, keep **AWS region** on `eu-west-1` and **Machine size** on `t3.medium`. Leave **AWS account
      ID** empty. Click **Next**.
   6. On **Review**, read the summary, then click **Deploy**.

   The Resource's page opens with the status **Deploying** and a run named **Create the cluster**. Click **Open run** to
   follow it: it has one step, `terraform`, and its log shows the network, then the machine, then a wait until the
   cluster answers. It ended in two and a half minutes on the day this was written, and it can take up to fifteen.

2. **Look at what you got**

   1. When the run reads **Succeeded**, go back to the Resource. Its status is **Deployed**.
   2. Under **Properties**, read the lines the run wrote: **Public IP**, **Cluster page**, **App hostname suffix**,
      **Kubeconfig secret (AWS Secrets Manager)** and **Region**.
   3. Open the **Cluster page** address in a new browser tab. A plain page says "Your cluster is ready. No app yet."

   Keep this page open: the next steps use the **Public IP** and the name of the kubeconfig secret.

3. **Connect the cluster to Cycloid**

   1. In the left menu, open **More**, then **Providers**, and click **Connect provider**.
   2. Under **Choose a blueprint**, pick **Kubernetes cluster**.
   3. On **General**, keep `Platform Team` and type a **Resource name**, for example `My cluster access`. Click
      **Next**.
   4. On **Provider**, set **API server URL** to `https://<Public IP>:6443`, with the address you read in step 2, and
      change **Default namespace** from `default` to `cycloid-academy`. Leave **Runner tag** empty. Click **Next**.
   5. On **Credentials**, untick **Add its credential now**. Click **Next**.
   6. On **Review**, the credentials line reads "None. Add one on the provider's Credentials tab once it is connected."
      Click **Connect provider**. A message says "Provider connected".

   The namespace `cycloid-academy` exists on the cluster from its first start, with an account that can manage that
   namespace and nothing else. The kubeconfig you paste next is that account's.

4. **Give Cycloid the kubeconfig**

   The kubeconfig is a secret: whoever holds it can deploy to the cluster's namespace. The machine wrote it to AWS
   Secrets Manager, and it will live in two places only: there, and in Cycloid's credential store. Do not paste it
   anywhere else.

   1. In the AWS console, in the region `eu-west-1`, open **Secrets Manager** and the secret whose name you read in
      step 2. It starts with `cycloid-academy-` and ends with `-kubeconfig`.
   2. Click **Retrieve secret value**, choose **Plaintext** and copy all of it.
   3. In Cycloid, open your new Provider under **More**, **Providers**, then its **Credentials** tab, and click **Add
      credential**.
   4. Type a **Name**, for example `Kubeconfig`.
   5. Change **Type** from **Generic secret** to **Kubeconfig**. The form opens on the wrong type, so do not skip this.
   6. Paste into the **Kubeconfig** field and click **Add credential**.

   The credential's row reads **Valid** and the Provider's badge turns from **Not checked** to **Connected**. The page
   says: "Only metadata is shown. Secret values are write-only and never leave storage." **Check now** checks the
   credential again whenever you want.

5. **Link the cluster to the Environments**

   Do this three times, for `dev`, `prod` and `previews`, as you did for the cloud account:

   1. Open the Environment under **More**, **Environments**, then its **Relations** tab, and click **Add
      relationship**.
   2. Choose **uses provider** and, as **Target Resource**, the Provider of step 3.
   3. Click **Add relationship**. The map now shows two Providers for the Environment: the cloud account and the
      cluster.

   Each Environment needs its own link. A deployment into `previews` finds the kubeconfig through this link only:
   nothing is copied from `dev`.

6. **Let the developers see the cluster**

   1. Open the cluster's Resource under **Resources**, then its **Access** tab, and click **Manage access**.
   2. Under **Grant to**, keep **Team** and choose `Development Team`. Keep **Access level** on **Can view**.
   3. Click **Grant access**. A message says "Access granted", and `Development Team` is listed under **Can view** as
      "Granted directly on this resource".

   `Platform Team` stewards the cluster, so `Development Team` does not see it by default. With **Can view**, the
   developers can choose this cluster in the form that deploys their app, and can change nothing on it.

## What stays open

The cluster's API and its web ports answer on the public address, with no SSH and no other administration port. The
kubeconfig's token and the cluster's certificate are the protection. The machine keeps running until someone
chooses **Remove the cluster** in the Resource's **Actions** menu.

## Done

You are done when the cluster page says it is ready, the cluster's Provider reads **Connected**, each of the three
Environments shows both Providers on its **Relations** tab, and `Development Team` is listed under **Can view** on
the cluster.
