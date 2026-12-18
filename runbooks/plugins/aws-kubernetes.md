Settings → Platform → Plugins → **Kubernetes** → **Enable**. The same for **AWS**.

The dialog lists the plugin's permissions, its **Destinations** and the **Runner tag**. Leave them as it proposes
them: no destination for Kubernetes, `sts.amazonaws.com` for AWS, and the tag `default`, under which the dialog
names the runner of the previous task. In Cycloid's files a cluster's address joins the Kubernetes plugin's
destinations when its kubeconfig is added; that part is the tester's and was not walked here.

- Kubernetes: Cycloid refuses to publish a Blueprint that requires a credential of a plugin the workspace has not
  enabled. Academy App (Kubernetes) requires a `kubeconfig` credential, so its publish fails without it.
- AWS: the tester adds AWS credentials and a Provider; the AWS credential types do not exist in the workspace without
  the plugin.

Do not enable the plugin of the tester's Git provider (GitHub, in the alpha since 2026-12-08), which linking
repositories and pull request previews need. The tester enables it, as the workspace Owner, when they connect their
Git: the plugin is then connected to their own account.

Check: both show as Enabled on Settings → Platform → Plugins, and **GitHub** reads **Available**.
