---
format: cycloid-mission/1
id: promote-to-production
name: Promote to production
description: Promote your app from dev to prod, change it in dev, and promote again.
outcome: At the end, your app runs in prod with the commit of dev.
language: en
duration_minutes: 15
requires:
  - mission: day-2-change-your-app
checks:
  - id: promoted
    confirm: My app has a second Resource in prod that reads Deployed, with the commit of dev
  - id: up-to-date
    confirm: The row To Production of my app in dev reads Up to date
---

For the Development team. About 15 minutes. Do **Day-2: change your app** first: this mission promotes the app that
runs in `dev`.

Here a developer releases without asking anyone. You promote your app from `dev` to `prod`, change it in `dev`, and
promote again. The first promotion creates the app in `prod`. The next ones update it.

`prod` is a name inside your test account. It is not your company's production.

## What you will know at the end

- A promotion does not move a Resource: it creates the app in the next Environment, then keeps it up to date.
- A promotion carries the commit that runs in `dev`. A setting that differs is carried only if you tick it.
- `prod` is reached by promoting, never by a direct deploy.

1. **Read where your app can go**

   1. In Cycloid, open your app under **Resources**, on its **Overview**.
   2. Scroll to **Promotion readiness**: "Where this Development Resource can go next under the promotion policy, and
      what each gate says now."
   3. Read the row **To Production**. It reads **Ready**, with one gate passed: **Deployed in development**.

   The row comes from the workspace's promotion path, Development then Production. The only gate is the path itself:
   the app must run in Development first.

2. **Promote for the first time**

   1. On that row, click **Promote to Production**. The deploy form of the app's Blueprint opens.
   2. On **General**, change **Stewarding team** to `Development Team`: the form opens on another team. **Code Owner**
      follows. Type a **Resource name** that is not the one of your app in `dev`, for example `my app prod`: a name
      already used in the workspace is refused. In **Description**, write one line, for example `The team's web app
      in production`: the description of the app in `dev` is not carried. Click **Next**.
   3. On **Environment**, `prod` is already chosen and cannot be changed. Click **Next**.
   4. On **Credentials**, the page says: "Credentials this Blueprint needs, resolved for prod." The cluster's
      kubeconfig is found for you. Click **Next**.
   5. On **Configuration**, the fields hold the values of your app in `dev`: the repository, the cluster and the
      **Message**. Change nothing. Click **Next**.
   6. On **Review**, read the first line: "Deploying creates my app prod and starts its Run." Click **Deploy**. A
      message says "Deployment started".

   The page of the new Resource opens, in `prod`. Its run is named **Deploy** and takes about half a minute. When it
   reads **Succeeded**, read **Properties**:

   - **Commit deployed** is the commit that runs in `dev`. The first step of the run says so in its log.
   - **App address** is a new address, for `prod`. Open it: the page shows the same message as in `dev`.
   - **Replicas** reads `1`. The scale of `dev` is not carried: each Environment keeps its own.

   You now have two Resources, one per Environment, from the same Blueprint and the same commit.

3. **Change the app in dev**

   1. Open your app in `dev` again. Click **Edit**, change the **Message**, for example to
      `Hello from my team, second version`, then **Next** and **Save changes**, as you did in the previous mission.
   2. When the run named **Update** has ended, reload the page and scroll to **Promotion readiness**. The row **To
      Production** reads **Ready** again: `dev` now differs from `prod`.

4. **Promote again**

   1. Click **Promote to Production**. This time the panel is named after the Resource in `prod`, for example "Edit my
      app prod". It says: "Change its configuration, review, then save. Its name, stewarding team and deployment
      context stay as they are." Click **Next**.
   2. On **Environment**, read **Carry from my app**: "These fields differ from what this Resource runs. Tick a field
      to take the source's value; the others keep this Resource's own." The **Message** is listed with both values,
      **Current** and **From source**. Tick it. Click **Next**.
   3. On **Configuration**, the **Message** is now the one of `dev`. Click **Next**.
   4. On **Review**, under **Changes**, the old message is struck through and the new one follows. Click **Save
      changes**. A message says "Changes saved".
   5. Open the Resource in `prod`. Its run is named **Update**. When it reads **Succeeded**, reload the page at its
      **App address**: it shows the new message.

   A field you do not tick keeps the value `prod` already has. This is how a setting can differ between the two
   Environments on purpose.

5. **When the change is code**

   A new commit travels the same way, with one difference in what you see. After **Deploy latest commit** in `dev`, the
   row reads **Ready** and **Promote to Production** opens the same panel. No field is listed to carry, and **Review**
   reads "Nothing changed yet." Click **Save changes** all the same: the run named **Update** deploys the commit of
   `dev`, and **Commit deployed** of the Resource in `prod` becomes that commit.

   You do not choose the commit of a promotion. It is always the one that runs in `dev`, so what reaches `prod` is what
   you tested.

6. **Read the history**

   1. On the Resource in `prod`, open the **Activity** tab. Each promotion is an entry named **Resource promoted**,
      from `dev` to `prod`, with who made it and the gate it passed: "Required previous environments", "Deployed in
      development".
   2. Open your app in `dev` and scroll to **Promotion readiness**. The row reads **Up to date**: "Production already
      runs what this Resource would promote."

## What stays open

Nobody had to approve these promotions: the Development team holds the right to deploy in `prod`, and the path was
the only gate. A later mission adds an approval before production.

## Done

You are done when your app has a second Resource in `prod` that reads **Deployed**, its **Commit deployed** is the
one of `dev`, its page shows your second message, and the row **To Production** of your app in `dev` reads **Up to
date**.
