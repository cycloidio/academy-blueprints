# Trial workspace setup (Kubernetes track)

What Olivier does in Cycloid when he creates a trial workspace, before the workspace is activated in the Academy (the
runbook's step 5). The tester arrives in a workspace that is ready: the mission C0 is a tour of it, with nothing to do
(decisions of 2026-12-16 in `docs/first-path-log.md`). This guide details step 2 of the Academy runbook "Provision a
workspace" (cycloid-academy `specs/14-operations-runbooks.md` §2: "template of the track"). Steps 0 to 6 were walked
on the alpha on 2026-11-24 (`docs/first-path-log.md`, T26 to T28); steps 7 to 9 were walked by Olivier as the tester's
C0, before they became Cycloid's.

**Rule (2026-12-16, Olivier): this guide is updated in real time.** Every decision or walk that changes what Cycloid
prepares in a trial workspace is written here in the same change as the plan and the log, never afterwards. A mission
that relies on something being in place, C0 above all, is not up to date until this guide has the step that puts it
there.

Mission codes are those of 2026-12-16, when the missions were renumbered in path order (the table is in
`docs/first-path-log.md`).

What a template cannot do (G26): it creates the teams only. The plugins, the catalog (its repository, its Blueprint
source, the publishing), the Environments, the rights on them and the promotion policy are done by hand, in this
order. What stays with the tester: the service's repository (C1), Providers and credentials (C2, C3).

## 0. Once per Cycloid instance: the workspace template

In the Admin Panel, create a workspace template named "Academy Build" (the name the Academy runbook uses) with the
content of
[`trial-workspace-template.json`](trial-workspace-template.json): the teams `Engineering`, then `Platform Team` and
`Development Team` under it. No label groups. `blueprintRefs` stays empty: it only checks that Blueprints exist and
adds none, so a new workspace would report ours as missing.

## 1. Create the workspace from the template

Admin Panel → Workspaces → Create workspace, template "Academy Build" (name, slug and the other fields as in the
Academy runbook). Check: the workspace has the three teams, `Platform Team` and `Development Team` under `Engineering`.

## 2. Get the workspace's jobs run

The workspace needs a runner: without one a run stays Pending (seen on a `docker` step) and the plugin calls fail,
such as C1's Add repositories (G27, G29; walked on 2026-12-09, T35). A runner is created in Settings → Platform → Runners → New runner (Academy
runbook step 4), then started from the settings file and the command that panel gives.

Open, for the Cycloid team: who provides this runner for each trial workspace. The runner image is private, so only a
member of the cycloidio organisation can pull it, and the panel's command assumes a Linux host (G30). In Olivier's own
workspace the runner is a container on his Mac, which runs the workspace's jobs only while Docker runs there.

Check: Settings → Platform → Runners shows the runner online, and a run started in the workspace leaves Pending.

## 3. Enable the Kubernetes and AWS plugins

Settings → Platform → Plugins → **Kubernetes** → Enable, and approve its permissions. The same for **AWS**.

- Kubernetes: Cycloid refuses to publish a Blueprint that requires a credential of a plugin the workspace has not
  enabled. Academy App (Kubernetes) requires a `kubeconfig` credential, so its publish fails without it.
- AWS: the missions C2 and C3 add AWS credentials and a Provider; the AWS credential types do not exist in the
  workspace without the plugin.

Check: both show as Enabled on Settings → Platform → Plugins.

## 4. Add the catalog repository

Steps 4 to 6 publish the Academy's catalog. They are a set-up task, done before activation (decision 2026-12-16): the
tester publishes nothing at the start, C0 shows the source and the published Blueprints and explains them, and C1
connects the service's repository only.

Repositories → Add → Git over HTTPS: `https://github.com/cycloidio/academy-blueprints`, with the shared read-only token
(the Cycloid service account's GitHub token, "Public repositories (read-only)"). Type the token only into this form,
never into a file, a ticket or a message. Cycloid requires a token even for a public repository, and GitHub refuses a
placeholder (T17).

## 5. Add the Blueprint source

Settings → Catalog → Blueprints → Add Blueprint source, once, on that repository: branch `master`, folder `/`,
owner team `Platform Team`, Auto-sync on, **no webhook**: Sync now and the daily check keep the drafts in step
(decision 2026-11-20). One source on the repository's root, with one folder per Blueprint under it, is the layout Cycloid's
documentation describes (decision 2026-12-10; two sources, one per folder, before).

The source brings every Blueprint of the repository. Then on each one: its row menu → **Edit Blueprint** →
**Details** → **Ownership & access**, where the owner team stays editable on a Blueprint that comes from Git:

| Folder | Blueprint | Owner team | Visibility | Who can deploy |
|---|---|---|---|---|
| `academy-cluster` | Academy cluster | Platform Team | All teams in the tenant | Owner team |
| `academy-app-kubernetes` | Academy App (Kubernetes) | Development Team | All teams in the tenant | Owner team |
| `academy-hello` | Academy hello, a test Blueprint (not for testers) | Platform Team | All teams in the tenant | Whole workspace |

These are the values of Olivier's workspace, read on 2026-12-10 (T50, T53). Not checked: what a Blueprint starts with
when the source first brings it.

Check: the source shows **Synced**, three Blueprints, no error.

Later changes, as Cycloid's documentation gives them: a folder added to the repository shows as "New, not imported"
until someone clicks **Import**; a folder removed from Git leaves its Blueprint in the catalog (seen: T50), where it is
archived by hand, since a Blueprint has no delete (T51).

## 6. Publish the drafts

Open each Blueprint and Publish (it cuts v1). Check: Academy cluster and Academy App (Kubernetes) show a published
version.

After a later change in Git: **Sync now** on the source updates each Blueprint's draft and cuts no version. The
source's list keeps showing the published versions, so nothing looks new there. Open the Blueprint (it shows
**Draft** beside its published version) and **Publish**: that cuts the next version (seen 2026-12-14, T64). A
Resource moves to it with **Edit** or **Upgrade**.

After activation Cycloid publishes nothing more in the workspace. The source follows `master` with Auto-sync on, so a
later change arrives as a draft, and the tester, who is the workspace's Owner, publishes it and upgrades their
Resources when they choose (decisions 2026-12-16).

`Academy hello` is the Blueprint that checks the runner of step 2 takes a step (T35): publish it for that check. It is
published in Olivier's workspace.

If a publish says "Credential type … is provided by the … plugin, which is not enabled for this tenant", step 3 was
skipped: enable that plugin and publish again.

## 7. Create the Environments

Environments → **New environment** (three screens: General, Configuration, Review), with **Platform Environment**, the
Environment Blueprint provided at platform level (decision 2026-12-10; the catalog repository brings none since
2026-12-08). A colour is required; the icon is free. Stewarding team and Code Owner are the same team.

| Name | Type | Stewarding team and Code Owner |
|---|---|---|
| `dev` | Development | `Platform Team` |
| `prod` | Production | `Platform Team` |
| the preview Environment | Sandbox | `Development Team` as walked; to settle |

On the preview Environment, once created: the **Resource expiry** card of its **Overview** gets a default and a
maximum, both saved (3 and 7 days as walked). Only then does the card say "Pull request previews can be deployed here,
and expire within these limits." Its name is to settle: `previews` in the plan, `sandbox` as walked.

Walked by Olivier as the tester's C0 (T32, T33; the preview Environment on 2026-12-14, T67).

Check: Environments lists the three, each with its type.

## 8. Give the rights on the Environments

Two acts for each team on each Environment (T30, T67):

- the deploy right: the Environment's **Access** tab → **Who can deploy here** → **Add assignment** → Team, then a role;
- the eligibility: on the team's page (**Environment eligibility**). With the assignment alone, the Access tab marks
  the team **Not eligible**.

| Environment | `Platform Team` | `Development Team` | Eligible |
|---|---|---|---|
| `dev` | Deployer | Owner | both teams |
| `prod` | Owner | Deployer | both teams |
| the preview Environment | none | Deployer | `Development Team` |

`Development Team` is Deployer on `prod` so that Developers release without the Platform team (decisions of 2026-12-15
and 2026-12-16; walked T83). What keeps a direct deploy out of `prod` is the promotion policy of step 9, not the
rights.

Check: each Environment's **Access** tab shows these assignments, and no team is marked **Not eligible**.

## 9. Create the promotion policy

Settings → **Promotion policies** → **Create promotion policy**. Cycloid creates it at once with the path Development,
Staging, Production. Remove the Staging stage: the track has no Staging Environment. Leave it **Enforced**, with no
gates (decision 2026-12-10; walked T52).

A team policy that still has Staging keeps Staging in the chain of that team's Resources (T52). If `Development Team`
has a policy of its own (its page, **Promotion** tab), remove the stage there too (T72). Not checked: whether a new
team starts with a policy of its own.

Check: Settings → Promotion policies shows Development, then Production, **Enforced**; no team policy lists Staging.

## 10. A workspace for one tester: make them Team lead of `Development Team`

Decision 2026-12-16 (Olivier). When the workspace is prepared for a single tester, the tester, who is its Owner, is
also made **Team lead** of `Development Team`. Why: the approval rule of M6 names the Team Lead of the team that owns
the app, and in Cycloid's documentation on approval rules a workspace Owner who is not that team's lead is not among
its approvers. In M6 the tester ticks **Allow the requester to approve their own request** on the rule, and so
answers their own promotion.

On the page of `Development Team`, **Members** tab: **Add member**, pick the tester, and set the role **Team lead**
(a new entry starts as **Member**). If the tester is already listed, use **Change role** on their row.

Skip this step when the workspace is for several testers: they name the team's lead in C5.

Not walked. Not known: whether an owner who is invited and has not signed in yet can be picked in **Add member**. If
not, do it as soon as they have signed in, and before they reach M6.

## 11. Before activating

The tester's first mission, C0, opens what this guide set up and asks them to change nothing. Check that it is all
there before the workspace is activated in the Academy (the runbook's step 5):

- **Teams**: `Engineering`, with `Platform Team` and `Development Team` under it (step 1).
- **Runner** online, **Kubernetes** and **AWS** plugins enabled (steps 2 and 3).
- **Catalog**: the source **Synced**; Academy cluster owned by `Platform Team` and Academy App (Kubernetes) owned by
  `Development Team`, each with a published version (steps 4 to 6).
- **Environments**: `dev`, `prod` and the preview Environment, with the assignments and the eligibility of step 8.
- **Promotion policy**: Development, then Production, enforced (step 9).
- **A tester alone** is **Team lead** of `Development Team` (step 10), or it is noted as still to do.

## 12. A Developer-only account, for the walk of M1, M2 and M5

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

- The GitHub plugin, for C1, linking repositories and pull request previews (M3 and M4; C6 and M8 before 2026-12-16): in the alpha since 2026-12-08
  (T34). Not decided: whether Olivier enables it here in step 3, with the Kubernetes and AWS plugins, or the tester
  does in C1.
- `Academy hello` in a trial workspace: whether it stays published once the runner is checked. As it is, every member
  of the workspace can deploy it.
- Whether the tester, as Owner of the workspace, is also placed in `Platform Team`. A tester alone is Team lead of
  `Development Team` (step 10).
- The approval rule of a workspace with several people: whether it also lets the requester approve, for the day the
  team's lead promotes (M6).
- Tracking these steps in the Academy, as Cycloid's tasks on the trial workspace's page until activation, chosen from
  the request's trial setup (Git, cloud, stack): decided on 2026-12-16, not built. Until then this guide is the text
  of the steps, for GitHub, AWS and Kubernetes.
- The Academy runbook's pointer to this guide (cycloid-academy `specs/14-operations-runbooks.md` §2, step 2) is
  written and waits for its merge there.
