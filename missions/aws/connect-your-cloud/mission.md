---
format: cycloid-mission/1
id: connect-your-cloud
name: Connect your cloud
description: Let Cycloid deploy into your AWS account with a short-lived token and no stored key.
outcome: At the end, Cycloid can deploy into your AWS account from each of your Environments.
language: en
duration_minutes: 10
audience:
  - tenant_owner
checks:
  - id: provider
    name: A cloud account is connected
    fact: provider_connected
  - id: test-account
    confirm: I used an AWS account that holds no production
  - id: linked
    confirm: Each of the three Environments shows my Provider on its Relations tab
---

For the Platform team, as the workspace Owner. About 10 minutes. You need an AWS account that holds no production,
and in it a user who can open CloudShell and create an identity provider, a role, a policy and a bucket.

This mission lets Cycloid deploy into your AWS account with no key stored anywhere. For each run, Cycloid signs a
token that lives a few minutes, and AWS exchanges it for a role. You first tell Cycloid which role. Then, in AWS, you
paste two scripts: Cycloid's makes AWS trust this one credential of this one workspace; the Academy's gives the role
what it may do.

Use a test account only. `dev`, `prod` and `previews` are three names inside that one account: a real production
account is never connected to a trial workspace.

## What you will know at the end

- A Provider is an account Cycloid can deploy into, and a credential is how Cycloid proves who it is there.
- An Environment finds its credential through its link to a Provider.
- With this kind of credential, Cycloid stores no secret.

1. **Connect the Provider**

   1. In the left menu, open **More**, then **Providers**, and click **Connect provider**.
   2. Under **Choose a blueprint**, pick **AWS account**.
   3. On **General**, the **Stewarding team** is `Platform Team`. Type a **Resource name**, for example
      `AWS test account`, then click **Next**.
   4. On **Provider**, type your **Account ID** (the 12 digits of the test account) and set **Default region** to
      `eu-west-1`, the region these missions use. Leave **Runner tag** empty. Click **Next**.
   5. On **Credentials**, leave **Add its credential now** ticked and choose **AWS (OIDC)**. Name it `AWS (OIDC)`. In
      **Role ARN**, type `arn:aws:iam::<your account ID>:role/cycloid-academy-deployer`. Leave **Audience** empty: the
      workspace then uses its own, and it cannot be changed later. Click **Next**.
   6. On **Review**, click **Connect provider**.

   The page says it under the credential's type: "No secret stored. A short-lived token is issued at deploy time."

   The Provider's **Credentials** tab opens, with the **Cloud trust setup** panel open by itself. If you closed it, open
   the **⋯** menu at the end of the credential's row and choose **Cloud trust setup**.

2. **Make AWS trust this credential**

   1. Read the panel. It shows the **Issuer**, the **Audience** and two subjects: one for deployments, one for the AWS
      plugin. These are the only callers the role will accept.
   2. Check that this browser is signed in to the test account in AWS, then click **Open AWS CloudShell**.
   3. Back in the panel, under **Setup script**, click **Copy**. Paste the script in CloudShell and press Enter.
   4. Wait for its last lines. It ends with one `OK` per subject:

      ```text
      OK: role cycloid-academy-deployer trusts cycloid:<workspace>:credential:<credential>
      OK: role cycloid-academy-deployer trusts cycloid:<workspace>:plugin:aws:credential:<credential>
      ```

   In the panel's words, the script "creates what is missing, updates only this credential's own entry in what exists
   and keeps everyone else's". Here it creates the identity provider of your Cycloid address and the role, if they are
   not there yet. At this point the role is trusted but may do nothing.

3. **Give the role what it may do**

   1. Open [`cloud-setup/aws/oidc-setup.sh`](https://github.com/cycloidio/academy-blueprints/blob/master/cloud-setup/aws/oidc-setup.sh)
      on GitHub and click **Copy raw file**.
   2. Paste it in the same CloudShell and press Enter.
   3. It ends with these three lines:

      ```text
      The role arn:aws:iam::<your account ID>:role/cycloid-academy-deployer can now deploy Academy clusters in eu-west-1.
      Its trust policy is unchanged: Cycloid's Cloud trust setup decides who may take the role.
      State bucket: cycloid-academy-tfstate-<your account ID> in eu-west-1.
      ```

   Read the top of the file before you paste it: it says what it creates. In short: a bucket for the Terraform state,
   the role's permissions (machines, their network and `cycloid-academy-*` secrets in that one region), and a boundary
   that caps what a cluster's machine may ever be allowed. It never touches the identity provider nor the role's trust
   policy. Running it twice is harmless, and the file names the script that undoes it.

4. **Link the Provider to the Environments**

   Do this three times, for `dev`, `prod` and `previews`:

   1. In the left menu, open **More**, then **Environments**, and open the Environment.
   2. Open its **Relations** tab and click **Add relationship**.
   3. In **Relationship type**, choose **uses provider**. In **Target Resource**, choose your Provider.
   4. Click **Add relationship**. A message says "Relationship added", and the map shows the Environment pointing at
      the Provider.

   A deployment into an Environment looks for its credential on the Providers that Environment uses. Without this link,
   the next mission's form finds no credential.

## What Cycloid shows, and what it does not

The Provider and its credential both read **Not checked**, and Cycloid has no button to test this kind of
credential. The proof comes with the next mission: its first deployment either gets the role or fails at once. After
it, the credential's row shows the day it was last used.

## Done

You are done when CloudShell printed `OK` twice and then the three lines, and when each of the three Environments
shows your Provider on its **Relations** tab.
