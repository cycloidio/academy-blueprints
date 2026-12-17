Open each Blueprint and **Publish**: the dialog cuts v1. **Publish** is greyed out while the page has unsaved
edits: **Save details** first. In the dialog leave **Version label** empty and **Breaking change** off, and replace
or clear the **Release notes**: they are pre-filled from the last commit of the branch, whatever it changed, and
people read them in the catalog.

`Academy hello` is the Blueprint that checks the runner takes a step: publish it for that check. It asks for an
Environment, so the run itself is done once the Environments exist. Not decided: whether it stays published once
the runner is checked. As it is, every member of the workspace can deploy it.

If a publish says "Credential type … is provided by the … plugin, which is not enabled for this tenant", the plugins
task was skipped: enable that plugin and publish again.

Check: Settings → Catalog → Blueprints shows the three **Published** at `v1`, each with the owner and the access of
the previous task's table. The list also holds the Blueprints every new workspace comes with.

## After a later change in Git

**Sync now** on the source updates each Blueprint's draft and cuts no version. The source's list keeps showing the
published versions, so nothing looks new there. Open the Blueprint (it shows **Draft** beside its published version)
and **Publish**: that cuts the next version (seen 2026-12-14). A Resource moves to it with **Edit** or
**Upgrade**.

After activation Cycloid publishes nothing more in the workspace. The sources follow `master` with Auto-sync on, so a
later change arrives as a draft, and the tester, who is the workspace's Owner, publishes it and upgrades their
Resources when they choose (decisions 2026-12-16).
