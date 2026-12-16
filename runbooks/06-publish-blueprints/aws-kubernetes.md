---
id: publish-blueprints
title: Publish the Blueprints
applies_to: { cloud: aws, stack: kubernetes }
when: always
---


# Publish the Blueprints

Open each Blueprint and **Publish** (it cuts v1).

`Academy hello` is the Blueprint that checks the runner takes a step (T35): publish it for that check. Not decided:
whether it stays published once the runner is checked. As it is, every member of the workspace can deploy it.

If a publish says "Credential type … is provided by the … plugin, which is not enabled for this tenant", the plugins
task was skipped: enable that plugin and publish again.

Check: Academy cluster and Academy App (Kubernetes) show a published version.

## After a later change in Git

**Sync now** on the source updates each Blueprint's draft and cuts no version. The source's list keeps showing the
published versions, so nothing looks new there. Open the Blueprint (it shows **Draft** beside its published version)
and **Publish**: that cuts the next version (seen 2026-12-14, T64). A Resource moves to it with **Edit** or
**Upgrade**.

After activation Cycloid publishes nothing more in the workspace. The sources follow `master` with Auto-sync on, so a
later change arrives as a draft, and the tester, who is the workspace's Owner, publishes it and upgrades their
Resources when they choose (decisions 2026-12-16).
