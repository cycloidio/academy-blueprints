# Trial workspace setup (Kubernetes track)

What Olivier does in Cycloid when he creates a trial workspace, before the tester starts C0. It details step 2 of the
Academy runbook "Provision a workspace" (cycloid-academy `specs/14-operations-runbooks.md` §2: "template of the
track"). Walked on the alpha on 2026-11-24 (`docs/first-path-log.md`, T26 and T27).

What a template cannot do (G26): it creates the teams only. The plugins, the catalog repository, its Blueprint source
and publishing are done by hand, in this order. Environments stay with the tester (C0); Providers and credentials too
(C2, C3).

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

`Academy hello` is the Blueprint that checks the runner of step 2 takes a step (T35): publish it for that check. It is
published in Olivier's workspace.

The repository brings no Environment Blueprint (removed 2026-12-08): in C0 the tester creates `dev`, `prod` and a third
Environment for pull request previews (type Sandbox; decision 2026-12-15 in `first-path-log.md`) with
Environments → New environment, from **Platform Environment**, the Environment Blueprint provided at platform level
(decision 2026-12-10), and chooses each one's type there.

If a publish says "Credential type … is provided by the … plugin, which is not enabled for this tenant", step 3 was
skipped: enable that plugin and publish again.

## 7. A Developer-only account, for the walk of M1 to M3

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

- The GitHub plugin, for C1, linking repositories and pull request previews (C6, M8): in the alpha since 2026-12-08
  (T34). Not decided: whether Olivier enables it here in step 3, with the Kubernetes and AWS plugins, or the tester
  does in C1.
- `Academy hello` in a trial workspace: whether it stays published once the runner is checked. As it is, every member
  of the workspace can deploy it.
- The Workspace's promotion policy (Development, then Production, no Staging; decision 2026-12-10): created in
  Olivier's workspace on 2026-12-10 (T52). Not decided: whether Olivier creates it here or the tester does in C0.
