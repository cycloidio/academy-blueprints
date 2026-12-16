# Trial workspace setup

What Cycloid does in a trial workspace before it is activated in the Academy, so that the tester arrives in a
workspace that is ready. Since 2026-12-16 the steps are no longer in this page: each is a task file under
[`runbooks/`](../runbooks), and each combination of Git provider, cloud and stack lists its tasks, in order, in
`setups/<git>-<cloud>-<stack>/setup.yaml`. This page says where each step went and keeps what is not a preparation
task. It details step 2 of the Academy runbook "Provision a workspace" (cycloid-academy
`specs/14-operations-runbooks.md` §2).

**Rule (2026-12-16, Olivier): the runbook is updated in real time.** Every decision or walk that changes what Cycloid
prepares in a trial workspace is written in the task files in the same change as the plan and the log, never
afterwards.

Mission codes are those of 2026-12-16, when the missions were renumbered in path order (the table is in
`first-path-log.md`).

## GitHub, AWS and Kubernetes

The list is [`setups/github-aws-kubernetes/setup.yaml`](../setups/github-aws-kubernetes/setup.yaml). The step
numbers below are the ones the log and the plan have used since 2026-12-16.

| Step | Task |
|---|---|
| 0 | [Create the workspace template](../runbooks/00-workspace-template/any.md), once per Cycloid instance |
| 1 | [Create the workspace from the template](../runbooks/01-create-workspace/any.md) |
| 2 | [Get the workspace's jobs run](../runbooks/02-runner/any.md) |
| 3 | [Enable the Kubernetes and AWS plugins](../runbooks/03-enable-plugins/aws-kubernetes.md) |
| 4 | [Add the catalog repository](../runbooks/04-add-catalog-repository/any.md) |
| 5 | [Add the Blueprint sources](../runbooks/05-add-blueprint-sources/aws-kubernetes.md) |
| 6 | [Publish the Blueprints](../runbooks/06-publish-blueprints/aws-kubernetes.md) |
| 7 | [Create the Environments](../runbooks/07-create-environments/any.md) |
| 8 | [Give the rights on the Environments](../runbooks/08-environment-rights/any.md) |
| 9 | [Create the promotion policy](../runbooks/09-promotion-policy/any.md) |
| 10 | [A workspace for one tester: Team lead of `Development Team`](../runbooks/10-team-lead-one-tester/any.md) |
| 11 | [Check before activating](../runbooks/11-check-before-activating/aws-kubernetes.md) |

Steps 0 to 6 were walked on the alpha on 2026-11-24 with one Blueprint source on the repository's root
(`first-path-log.md`, T26 to T28); steps 7 to 9 were walked by Olivier as the tester's first mission, before they
became Cycloid's. Step 5 with three sources on sub-folders, and step 10, are not walked. The whole list was never
walked as one pass on a new workspace.

## A Developer-only account, for the walk of M1, M2 and M5

An owner's or an Admin's deployment proves little about a team's rights: Cycloid treats them as a lead of every
team. Before M1, the walk needs an account that is a workspace **Developer** and a **Member** of `Development Team`,
and nothing more (decision 2026-12-14; the plan's release check, §15.3).

With no second person, use a second address of your own: the same mailbox with `+dev` before the `@`, such as
`you+dev@example.com`. Cycloid takes it as another user, and the invitation arrives in the same mailbox, if your mail
system delivers plus addresses (Google Workspace does: T61; some company mail servers do not). Invite it into
`Development Team` only, and sign in with it in a separate browser profile or a private window.

Check, signed in as that account (T61): the workspace switcher says **Developer**; **Your teams** lists
`Development Team` only; **Deploy** shows Academy App (Kubernetes) as "Ready to deploy" and Academy cluster as
"Can't deploy"; **Providers** is empty.

## Not yet

- The plugin of the tester's Git provider (GitHub: in the alpha since 2026-12-08, T34), for linking repositories and
  pull request previews. Not decided: whether Cycloid enables it in step 3 or the tester does when they connect their
  Git.
- `Academy hello` in a trial workspace: whether it stays published once the runner is checked. As it is, every member
  of the workspace can deploy it.
- Whether the tester, as Owner of the workspace, is also placed in `Platform Team`. A tester alone is Team lead of
  `Development Team` (step 10).
- The approval rule of a workspace with several people: whether it also lets the requester approve, for the day the
  team's lead promotes (M6).
- Tracking these tasks in the Academy, on the trial workspace's page until activation, chosen from the request's trial
  setup: decided on 2026-12-16, not built. The Academy will read `setup.yaml` and the task files at the commit of
  `master` it recorded for the workspace.
- Blueprint ids: the two Blueprints keep `academy-cluster` and `academy-app`. Names by cloud, stack and flavour are
  proposed for the day a second flavour arrives, and not decided.
- The tag inside the cluster Blueprint, which pins its Terraform files: whether it stays, now that nothing else here
  uses tags.
- The Academy runbook's pointer to this page (cycloid-academy `specs/14-operations-runbooks.md` §2, step 2) is
  written and waits for its merge there.
