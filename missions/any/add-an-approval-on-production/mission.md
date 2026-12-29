---
format: cycloid-mission/1
id: add-an-approval-on-production
name: Add an approval on production
description: Add one rule so that every action in prod waits for the Team lead.
outcome: At the end, an approval rule holds every action in prod.
language: en
duration_minutes: 5
audience:
  - tenant_owner
checks:
  - id: rule
    confirm: The rule Production changes reads Enabled and needs one approval from the Team Lead
---

For the Platform team, as the workspace Owner. About 5 minutes.

Until now a developer changed `prod` without asking anyone. Here you add one rule: every action in `prod` waits for
the lead of the team that stewards the Resource. The two next missions use it: a developer asks, then the Team lead
decides.

## What you will know at the end

- An approval rule holds an action before it runs. It does not change who is allowed to ask.
- A rule says where it applies, which actions it holds and who approves.
- When to let a person approve their own request, and what it costs.

1. **Open the approval rules**

   1. Click the workspace's name at the top of the left menu, then **Workspace settings**.
   2. Under **People & access**, open **Access policies**, then the **Approvals** tab. It says: "Pause sensitive
      actions until the right people sign off." and "No approval rules yet".

2. **Add the rule**

   1. Click **New rule**. In **Name**, type `Production changes`.
   2. In **Scope**, choose **Environment**. A second list appears: choose `prod`.
   3. In **Action types**, tick **All actions (\*)** and untick **Deploy**, which is ticked when the list opens. Click
      outside the list to close it. The list also names each type on its own: Deploy, Destroy, Run action,
      Reconfigure, Delete, Unlink and Force delete.
   4. Under **Approvers**, keep what is there: **Role**, `team_lead`, **Required**, and **Minimum approvals** at `1`.
   5. At the bottom is the option **Allow the requester to approve their own request**. If you work alone, with one
      account for every role, turn it on. If several people, or several test accounts, hold the roles, leave it off.
      Step 3 says why.
   6. Click **Create rule**. A message says "Rule created".

   The rule's row now reads: **Applies to** `Environment · prod`, **On actions** `All actions`, **Approvals needed**
   `1 from Team Lead` and, if you turned the option on, "requester may self-approve". It is **Enabled** at once.

   The lead who approves is the lead of the team that stewards the Resource, not the workspace Owner as such.

3. **When the requester may approve**

   The option at the bottom of the rule depends on how you run this trial.

   - **You work alone**, with one account for every role: turn the option on. With it off, the person who asks cannot
     be the person who approves, and your own promotion would wait for nobody. It is a workaround, and the approval
     then proves less: one person is asked twice.
   - **Several people, or several test accounts, hold the roles**: leave it off. A developer asks, and the lead of
     their team, another person, decides. This is what an approval is for.

## What stays open

Nothing is held yet: the rule waits for the next action in `prod`. In **Ask for an approval** a developer promotes
and the promotion waits. In **Approve or reject a request** the Team lead decides. If you work alone, that mission
ends by disabling this rule. A team of several people keeps it.

Cycloid has a second way to hold a promotion: an approval gate on the promotion policy. It covers promotions only,
and the person who asks can never approve their own request there. These missions do not use it.

## Done

You are done when the rule `Production changes` is in the list, reads **Enabled**, applies to `prod` for all
actions and needs one approval from the Team Lead.
