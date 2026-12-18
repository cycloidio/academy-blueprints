# Add an approval on production

For the Platform team, as the workspace Owner. About 5 minutes.

Until now a developer changed `prod` without asking anyone. Here you add one rule: every action in `prod` waits for
the lead of the team that stewards the Resource. The two next missions use it: a developer asks, then the Team lead
decides.

## What you will know at the end

- An approval rule holds an action before it runs. It does not change who is allowed to ask.
- A rule says where it applies, which actions it holds and who approves.
- What it means to let a person approve their own request.

## 1. Open the approval rules

1. Click the workspace's name at the top of the left menu, then **Workspace settings**.
2. Under **People & access**, open **Access policies**, then the **Approvals** tab. It says: "Pause sensitive
   actions until the right people sign off." and "No approval rules yet".

## 2. Add the rule

1. Click **New rule**. In **Name**, type `Production changes`.
2. In **Scope**, choose **Environment**. A second list appears: choose `prod`.
3. In **Action types**, tick **All actions (\*)** and untick **Deploy**, which is ticked when the list opens. Click
   outside the list to close it. The list also names each type on its own: Deploy, Destroy, Run action,
   Reconfigure, Delete, Unlink and Force delete.
4. Under **Approvers**, keep what is there: **Role**, `team_lead`, **Required**, and **Minimum approvals** at `1`.
5. At the bottom, turn on **Allow the requester to approve their own request**.
6. Click **Create rule**. A message says "Rule created".

The rule's row now reads: **Applies to** `Environment · prod`, **On actions** `All actions`, **Approvals needed**
`1 from Team Lead`, and "requester may self-approve". It is **Enabled** at once.

The lead who approves is the lead of the team that stewards the Resource, not the workspace Owner as such.

## 3. Why the requester may approve

Step 5 is a workaround for a team of one. With that option off, the person who asks cannot be the person who
approves, and a team whose only lead is the one promoting would wait for nobody. With it on, the approval proves
less: one person is asked twice. A team with a lead and other developers leaves it off.

## What stays open

Nothing is held yet: the rule waits for the next action in `prod`. In **Ask for an approval** a developer promotes
and the promotion waits. In **Approve or reject a request** the Team lead decides, then disables this rule.

Cycloid has a second way to hold a promotion: an approval gate on the promotion policy. It covers promotions only,
and the person who asks can never approve their own request there. These missions do not use it.

## Done

You are done when the rule `Production changes` is in the list, reads **Enabled**, applies to `prod` for all
actions and needs one approval from the Team Lead.
