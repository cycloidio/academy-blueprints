---
id: team-lead-one-tester
title: "A workspace for one tester: make them Team lead of Development Team"
applies_to: {}
when: one-tester
---


# A workspace for one tester: make them Team lead of `Development Team`

Decision 2026-12-16 (Olivier). When the workspace is prepared for a single tester, the tester, who is its Owner, is
also made **Team lead** of `Development Team`. Why: the approval rule the tester creates on production names the
Team Lead of the team that owns the app, and in Cycloid's documentation on approval rules a workspace Owner who is
not that team's lead is not among its approvers. The tester ticks **Allow the requester to approve their own
request** on that rule, and so answers their own promotion.

On the page of `Development Team`, **Members** tab: **Add member**, pick the tester, and set the role **Team lead**
(a new entry starts as **Member**). If the tester is already listed, use **Change role** on their row.

Skip this task when the workspace is for several testers: they name the team's lead themselves.

Not walked. Not known: whether an owner who is invited and has not signed in yet can be picked in **Add member**. If
not, do it as soon as they have signed in.

Check: the **Members** tab of `Development Team` lists the tester as **Team lead**.
