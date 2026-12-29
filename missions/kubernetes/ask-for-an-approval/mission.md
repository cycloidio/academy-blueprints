---
format: cycloid-mission/1
id: ask-for-an-approval
name: Ask for an approval
description: Promote a change and see it become a request that waits for your team's lead.
outcome: At the end, your promotion waits for an approval, and prod still runs the old version.
language: en
duration_minutes: 10
requires:
  - mission: promote-to-production
checks:
  - id: held
    name: Have a request held for approval
    fact: approval_held
  - id: waiting
    confirm: The Resource in prod reads Awaiting approval with its old Message
---

For the Development team. About 10 minutes. Do **Promote to production** first, and have the Platform team do **Add
an approval on production**: this mission needs the app in `prod` and the rule.

You change your app in `dev` and promote it, as before. This time the promotion does not run: it becomes a request,
and it waits for your team's lead.

## What you will know at the end

- A rule on `prod` holds nothing in `dev`.
- What an approval request holds, and what it leaves out.
- What the Resource in `prod` looks like while it waits.

1. **Change the app in dev**

   1. Open your app in `dev` under **Resources**.
   2. Click **Edit**, change the **Message**, for example to `Hello from my team, third version`, then **Next** and
      **Save changes**.
   3. Wait for the run named **Update** to end, then reload the page. Nothing was asked: the rule is on `prod` only.

2. **Promote**

   1. Scroll to **Promotion readiness** and click **Promote to Production**.
   2. Click **Next**. Under **Carry from my app**, tick **Message**. Click **Next** twice.
   3. On **Review**, read the sentence you have passed over until now: "If an approval rule matches, an approval
      request is sent instead, and you'll be notified of the decision." Click **Save changes**.
   4. This time the message says "Approval required": "Your action is awaiting approval." Click **View request** in
      it.

3. **Read the request**

   The request opens in **Approvals**, under the **Requested** tab. It is named after what you asked: "Promote my app
   into my app prod". Read it from top to bottom:

   - It reads **Pending**, and says when it expires.
   - Under your name: "You've done everything you need to." You may leave the page. **Cancel request** withdraws it.
   - **Inputs changed** lists `message`: the name of the input, not its old or new value.
   - **Resource** gives the name, the stewarding team and the last deployment of the Resource in `prod`.
   - **Approvers** reads "Needed 0/1", with the lead who can decide and the word **Pending**.

   This is all the lead sees before deciding: who asks, on which Resource, and the names of the inputs that change.

4. **See the Resource wait**

   1. On the request, click **Open Resource**.
   2. The Resource in `prod` reads **Deployed** and, next to it, **Awaiting approval**. A band at the top says who
      asked and who is awaited, with **View request**.
   3. **Edit** is greyed, and the **Message** is still the old one: nothing has run.
   4. In the left menu, open **Inbox**. Two entries tell you where you stand: **Approval requested**, and the Resource
      "is waiting for approval".

## What stays open

Your part ends here. The request waits for the lead of the team that stewards the Resource: **Approve or reject a
request** is theirs. If you lead your team yourself, it is your next mission.

## Done

You are done when your request reads **Pending** under **Approvals**, **Requested**, and the Resource in `prod`
reads **Awaiting approval** with its old **Message**.
