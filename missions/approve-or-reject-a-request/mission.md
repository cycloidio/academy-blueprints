---
format: cycloid-mission/1
id: approve-or-reject-a-request
name: Approve or reject a request
description: Approve a promotion, reject a second request, and read what Cycloid keeps of both decisions.
outcome: At the end, you have decided two requests, and you know where each decision is kept.
language: en
duration_minutes: 20
audience:
  - team_lead
checks:
  - id: approved
    confirm: The promotion ran only after I approved it
  - id: rejected
    confirm: The Scale request reads Rejected in its Runs
---

For the Team lead of the Development team. About 20 minutes. Do **Ask for an approval** first, or have a developer
of your team do it: this mission decides the request it leaves pending.

You approve a promotion and see it run. You reject a second request and see that nothing runs. Then you read what
Cycloid keeps of both decisions. If you work alone, you end by disabling the rule.

The last two steps are in **Workspace settings**. If you work alone, you hold every role and do them yourself. If
you cannot open them, they are the Platform team's.

## What you will know at the end

- Where a request waits for you, and what you decide on.
- A rejected request is not a failed deployment.
- Every decision is kept: on the Resource, in the **Inbox** and in the audit log.

1. **Find the request**

   1. In the left menu, open **Approvals**. The page has two tabs. **Review** holds what others ask of you.
      **Requested** holds what you asked, and your own request stays there even when you may approve it.
   2. Open the request named "Promote my app into my app prod": under **Requested** if you asked for it yourself,
      under **Review** if a developer of your team did.
   3. Read it: who asks, the Resource in `prod`, and under **Inputs changed** the name `message`. The request does not
      show the old or the new value. To see what would change, open the app in `dev`.

2. **Approve it**

   1. Under **Approvers**, click **Approve**. Nothing more is asked. A message says "Approved", and the request leaves
      the list: the page reads "No pending approvals".
   2. Open the Resource in `prod` under **Resources**. The run named **Update** started by itself. When it reads
      **Succeeded**, the **Message** of the Resource in `prod` is the new one.

3. **Reject a request**

   The rule covers every action in `prod`, not only promotions. To see a rejection, a second request is needed. If you
   work alone, make it yourself, as below. With several people, a developer of your team does the first step below,
   and the request waits for you under **Review**.

   1. On the Resource in `prod`, open **Actions**, then **Scale**. Choose `2` and click **Scale**.
   2. The Resource reads **Awaiting approval** again. Open **Approvals**, the same tab as before, then the request named
      "Scale on my app prod". Its type reads **Run action**, and **Inputs changed** lists `replicas`.
   3. Click **Reject**. The dialog says: "A rejection is final and can't be withdrawn." and "The requester sees your
      reason if you give one." Type a **Reason**, for example `One replica is enough for now`, and click **Reject
      request**. A message says "Rejected", and the request leaves the list.
   4. Open the Resource's **Runs** tab. The first line reads **Scale**, **Rejected**: "The request was rejected, so
      nothing ran and there are no logs."

   A rejected request is not a failed deployment: nothing ran. The reason is kept in the audit log as it was typed, so
   write no personal data in it.

4. **Read what is kept**

   1. On the Resource in `prod`, open the **Activity** tab. Three entries tell the story of the promotion, oldest at
      the bottom: "Action triggered: Update, held for approval", then "Approved by" with the name of who approved,
      then **Resource promoted**.
   2. Under "Approved by", click **View request**. The request you decided opens again: it reads **Approved**, "Needed
      1/1", and a **Decision history** names who approved. Go back to the Resource.
   3. In the left menu, open **Inbox**. The same story is there as notifications: **Approval requested**, the Resource
      "is waiting for approval", **Approval granted**, then the deployment. **Approval rejected** gives your reason.

5. **Read the audit log**

   1. In the **Inbox**, open **Approval granted**. It gives a **Request ID**. Click **Audit log** beside it.
   2. The audit log opens with a filter on that request: "Who did what, and when: every state-changing action in this
      workspace, kept for 1 year." About ten events are listed, among them the request, `approval:approve`, the
      promotion, and the runner reading the cluster's credential.
   3. Click the line `approval:approve`. It names the **Actor**, the request it decided and, under **Metadata**, the
      rule that asked for it.

   The audit log is also under **Workspace settings**, **Security & audit**.

6. **If you work alone, disable the rule**

   This step is for a tester who works alone. The rule lets you approve your own requests, a workaround for one
   person: it proves little, so disable it before the next missions.

   A team of several people skips this step and keeps the rule: a developer asks, the lead decides, and that is what
   the rule is for.

   1. Open **Workspace settings**, **Access policies**, then the **Approvals** tab.
   2. On the rule's row, open the menu with the three dots and choose **Disable**. The dialog says: "New requests stop
      needing this approval. You can enable the rule again at any time." It also says that pending requests that use
      this rule are cancelled.
   3. Click **Disable**.
   4. Cycloid asks you to confirm who you are: "Re-enter your password to continue." Type it and click **Continue**.

   The rule stays in the list, ready for the day your team has a lead and other developers. The same menu has
   **Delete**, which is permanent.

## Done

You are done when the promotion ran only after you approved it, the **Activity** of the Resource in `prod` names
who approved it, and the **Scale** request reads **Rejected** in its **Runs**. If you work alone, the rule is also
disabled.
