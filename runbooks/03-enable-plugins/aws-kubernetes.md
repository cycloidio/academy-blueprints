---
id: enable-plugins
title: Enable the Kubernetes and AWS plugins
applies_to: { cloud: aws, stack: kubernetes }
when: always
---


# Enable the Kubernetes and AWS plugins

Settings → Platform → Plugins → **Kubernetes** → Enable, and approve its permissions. The same for **AWS**.

- Kubernetes: Cycloid refuses to publish a Blueprint that requires a credential of a plugin the workspace has not
  enabled. Academy App (Kubernetes) requires a `kubeconfig` credential, so its publish fails without it.
- AWS: the tester adds AWS credentials and a Provider; the AWS credential types do not exist in the workspace without
  the plugin.

Not decided: who enables the plugin of the tester's Git provider (GitHub, in the alpha since 2026-12-08, T34), which
linking repositories and pull request previews need: Cycloid here, or the tester when they connect their Git.

Check: both show as Enabled on Settings → Platform → Plugins.
