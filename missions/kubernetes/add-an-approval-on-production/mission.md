# Add an approval on production

For the Platform team and the Development team. About 20 minutes. Do **Promote to production** first: this mission
holds the next promotion of the same app.

Until now a developer changed `prod` without asking anyone. Here the Platform team adds one rule: every action in
`prod` waits for the lead of the team that stewards the Resource. Then a promotion waits, is approved and runs, and
a second request is rejected.

Each part says who does it. If you hold both teams, you do every part yourself.

## What you will know at the end

- An approval rule holds an action before it runs. It does not change who is allowed to ask.
- The person who approves sees who asks, on which Resource and the names of the inputs that change, not their
  values.
- Every decision is kept: on the Resource, in the **Inbox** and in the audit log.

## 1. Add the rule (Platform team)

1. Click the workspace's name at the top of the left menu, then **Workspace settings**.
2. Under **People & access**, open **Access policies**, then the **Approvals** tab. It says: "Pause sensitive
   actions until the right people sign off." and "No approval rules yet".
3. Click **New rule**. In **Name**, type `Production changes`.
4. In **Scope**, choose **Environment**. A second list appears: choose `prod`.
5. In **Action types**, tick **All actions (\*)** and untick **Deploy**, which is ticked when the list opens. Click
   outside the list to close it. The list also names each type on its own: Deploy, Destroy, Run action,
   Reconfigure, Delete, Unlink and Force delete.
6. Under **Approvers**, keep what is there: **Role**, `team_lead`, **Required**, and **Minimum approvals** at `1`.
7. At the bottom, turn on **Allow the requester to approve their own request**.
8. Click **Create rule**. A message says "Rule created".

The rule's row now reads: **Applies to** `Environment · prod`, **On actions** `All actions`, **Approvals needed**
`1 from Team Lead`, and "requester may self-approve". It is **Enabled** at once.

The lead who approves is the lead of the team that stewards the Resource, not the workspace Owner as such.

Step 7 is a workaround for a team of one. With that option off, the person who asks cannot be the person who
approves, and a team whose only lead is the one promoting would wait for nobody. With it on, the approval proves
less: one person is asked twice. A team with a lead and other developers leaves it off.

## 2. Change the app and promote it (Development team)

1. Leave the settings with the arrow at the top of their menu. Open your app in `dev` under **Resources**.
2. Click **Edit**, change the **Message**, for example to `Hello from my team, third version`, then **Next** and
   **Save changes**. Wait for the run named **Update** to end, then reload the page. Nothing was asked: the rule is
   on `prod` only.
3. Scroll to **Promotion readiness** and click **Promote to Production**.
4. Click **Next**. Under **Carry from my app**, tick **Message**. Click **Next** twice.
5. On **Review**, read the sentence you have passed over until now: "If an approval rule matches, an approval
   request is sent instead, and you'll be notified of the decision." Click **Save changes**.
6. This time the message says "Approval required": "Your action is awaiting approval." Click **View request** in
   it.

## 3. Read the request (Development team)

The request opens in **Approvals**, under the **Requested** tab. It is named after what you asked: "Promote my app
into my app prod". Read it from top to bottom:

- It reads **Pending**, and says when it expires.
- Under your name: "You've done everything you need to." You may leave the page. **Cancel request** withdraws it.
- **Inputs changed** lists `message`: the name of the input, not its old or new value.
- **Resource** gives the name, the stewarding team and the last deployment of the Resource in `prod`.
- **Approvers** reads "Needed 0/1", with the lead who can decide and the word **Pending**.

Now click **Open Resource**. The Resource in `prod` reads **Deployed** and, next to it, **Awaiting approval**. A
band at the top says who asked and who is awaited. **Edit** is greyed, and the **Message** is still the old one:
nothing has run.

## 4. Approve it (Team lead)

1. In the left menu, open **Approvals**. The page has two tabs. **Review** holds what others ask of you.
   **Requested** holds what you asked, and your own request stays there even when you may approve it.
2. Open **Requested**, then the request.
3. Under **Approvers**, click **Approve**. Nothing more is asked. The request reads **Approved**, "Needed 1/1", and
   a **Decision history** names who approved.
4. Open the Resource in `prod`. Its run named **Update** started by itself. When it reads **Succeeded**, the
   **Message** is the new one.

## 5. Read what is kept (Platform team)

1. On the Resource in `prod`, open the **Activity** tab. Three entries tell the story, oldest at the bottom:
   "Action triggered: Update, held for approval", then "Approved by" with the name of who approved, then
   **Resource promoted**.
2. In the left menu, open **Inbox**. The same story is there as notifications: **Approval requested**, the Resource
   "is waiting for approval", **Approval granted**, then the deployment.
3. Open **Approval granted**. It gives a **Request ID**. Click **Audit log** beside it.
4. The audit log opens with a filter on that request: "Who did what, and when: every state-changing action in this
   workspace, kept for 1 year." About ten events are listed, among them the request, `approval:approve`, the
   promotion, and the runner reading the cluster's credential.
5. Click the line `approval:approve`. It names the **Actor**, the request it decided and, under **Metadata**, the
   rule that asked for it.

The audit log is also under **Workspace settings**, **Security & audit**.

## 6. Reject a request (Development team, then Team lead)

The rule covers every action in `prod`, not only promotions.

1. On the Resource in `prod`, open **Actions**, then **Scale**. Choose `2` and click **Scale**.
2. The Resource reads **Awaiting approval** again. Open **Approvals**, **Requested**, then the request named
   "Scale on my app prod". Its type reads **Run action**, and **Inputs changed** lists `replicas`.
3. Click **Reject**. The dialog says: "A rejection is final and can't be withdrawn. The requester sees your reason
   if you give one." Type a **Reason**, for example `One replica is enough for now`, and click **Reject request**.
4. Open the Resource's **Runs** tab. The first line reads **Scale**, **Rejected**: "The request was rejected, so
   nothing ran and there are no logs."
5. Open **Inbox**: the entry **Approval rejected** gives the reason.

A rejected request is not a failed deployment: nothing ran. The reason is kept in the audit log as it was typed, so
write no personal data in it.

## 7. Disable the rule (Platform team)

The rule was a workaround for one person: disable it before the next missions.

1. Open **Workspace settings**, **Access policies**, **Approvals** again.
2. On the rule's row, open the menu with the three dots and choose **Disable**. The dialog says: "New requests stop
   needing this approval. You can enable the rule again at any time." It also says that pending requests that use
   this rule are cancelled.
3. Click **Disable**.
4. Cycloid asks you to confirm who you are: "Re-enter your password to continue." Type it and click **Continue**.

The rule stays in the list, ready for the day your team has a lead and other developers. The same menu has
**Delete**, which is permanent.

## What stays open

Cycloid has a second way to hold a promotion: an approval gate on the promotion policy. It covers promotions only,
and the person who asks can never approve their own request there. This mission does not use it.

## Done

You are done when your promotion ran only after it was approved, the **Activity** of the Resource in `prod` names
who approved it, your **Scale** request reads **Rejected** in its **Runs**, and the rule is disabled.
