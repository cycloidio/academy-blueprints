A Blueprint source is one repository, one branch and one folder, with one folder per Blueprint under it. The
repository groups its Blueprints by what the prospect chose, so this setup takes three sources on
`cycloidio/academy-blueprints`.

Open the repository of the previous task, then **Blueprint sources** → **Add Blueprint source**, once per row:
**Branch** `master`, the **Root path** below, the **Owner** team below, Auto-sync on. The dialog preselects the
repository's team as **Owner**: change it for the app's source. **Scan repository** lists the Blueprints found under
that folder, one for each of these sources; then **Import 1**. Add **no webhook** (Sync now and the daily check keep
the drafts in step; decision 2026-11-20); if the dialog shows a webhook secret, take no screenshot of it.

| Root path | Owner team | What it brings |
|---|---|---|
| `blueprints/infra/aws-kubernetes` | `Platform Team` | Academy cluster: one AWS machine running K3s |
| `blueprints/app/kubernetes` | `Development Team` | Academy App (Kubernetes): the app, deployed with Helm |
| `blueprints/checks` | `Platform Team` | Academy hello: a test Blueprint for the runner, not for testers |

The branch and the folder of a source cannot be changed later: remove the source and add it again.

Then open each Blueprint (Settings → Catalog → Blueprints), set **Ownership & access** and select **Save details**:

| Blueprint | Owner team | Visibility | Who can deploy |
|---|---|---|---|
| Academy cluster | Platform Team | All teams in the tenant | Owner team |
| Academy App (Kubernetes) | Development Team | All teams in the tenant | Owner team |
| Academy hello | Platform Team | All teams in the tenant | Whole workspace |

A Blueprint arrives with its source's owner, **All teams in the tenant** and **Whole workspace**: the cluster and the
app each need **Owner team** under **Who can deploy**, or any Developer could deploy a cluster. A change saved here
applies at once and cuts no version, before or after publishing.

Walked with this layout on 2026-12-17: a source on a folder below the root finds the Blueprint of its folder and no
other. An **Owner** changed on a source afterwards applies only to what it imports later, in Cycloid's
documentation: a Blueprint imported under the wrong owner is put right on the Blueprint itself, with the table
above. Walked: changing the owner on a source did not move the Blueprint it had already imported. **Not walked**: a source
whose owner is not the repository's team giving its Blueprint that owner at import.
Check the owner on each Blueprint.

Check: the repository's **Blueprint sources** lists three sources, each **Synced** with 1 Blueprint and the owner of
the first table; the catalog lists the three Blueprints.

Later changes, as Cycloid's documentation gives them: a folder added under a source's root shows as "New, not
imported" until someone clicks **Import**; a folder removed from Git leaves its Blueprint in the catalog (seen),
where it is archived by hand, since a Blueprint has no delete.
