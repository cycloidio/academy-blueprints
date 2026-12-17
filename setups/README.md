# Setups

What Cycloid prepares in a trial workspace before it is activated in the Academy, for each combination of Git
provider, cloud and stack a prospect can choose. The Academy shows these tasks on the trial workspace's page while it
is being prepared, records who did each one and when, and waits for all of them before activation. It does not read
this page.

**Rule (2026-12-16, Olivier): the runbook is updated in real time.** Every decision or walk that changes what Cycloid
prepares in a trial workspace is written in the task files and the setup file in the same change as the plan and the
log, never afterwards.

## What the Academy reads

- `setups/<git>/<cloud>/<stack>/setup.yaml`, one per offered combination. The three folder names are the Academy's
  keys, exactly: today only `github`, `aws`, `kubernetes`. A combination with no folder is not offered. No folder is
  created for a combination whose runbook was not walked, and the spelling of a new key is agreed with the Academy
  before it is used.
- The text of the task files that `setup.yaml` names, and nothing else.

For each workspace the Academy reads `master` once, keeps the commit it found and shows the runbook at that commit,
with its date and a link here. So `master` holds only what staff can follow.

## `setup.yaml`

| Field | What it is |
|---|---|
| `format` | `1` |
| `git`, `cloud`, `stack` | The three keys again; the Academy checks them against the path |
| `blueprintSources` | The Blueprint sources to add in the Cycloid workspace: `repository`, `branch`, `folder` (the source's root path) and `ownerTeam` |
| `blueprints` | The Blueprints to publish: `folder` (from the repository's root), `id` (the one in its `blueprint.yaml`), `name`, `ownerTeam`, `visibility` and `whoCanDeploy` (both as Cycloid words them), and `test: true` for a test Blueprint |
| `tasks` | The tasks in order: `id`, `title`, `file` (from the repository's root), and `academyTask` on the two the Academy already records (`tenantCreated`, `runnerContainer`): their text is shown beside the Academy's own task and they are not ticked twice |

These names are the draft agreed with the Academy on 2026-12-16; `id`, `visibility` and `whoCanDeploy` were added the
same day by Olivier. They become the contract when the Academy writes them into its specs.

## Tasks

- Only Cycloid's tasks before activation. What the tester does, and what serves to walk the result as a tester, is
  not a task.
- No task is optional: every task listed holds activation. There is no condition and no "optional" field.
- An id is lower-case letters, digits and hyphens, unique in a setup. It is never renamed for wording and never
  reused for another task: the Academy records who did a task by its id.
- A task's text is one plain Markdown file under [`runbooks/`](../runbooks), in the folder named after the task:
  `any.md` when the text is the same for every setup, or a file named after what it depends on, such as
  `aws-kubernetes.md`. A text shared by several combinations exists once and is listed by each.
- The Academy shows the text through its own renderer: text, lists, tables, code and links. No raw HTML and no
  image, absolute links only, no front matter.
- The text is public and shown as it is: no secret, no token, no value of a real workspace, no personal data.
- No reference to the walk log (its T and G numbers): staff read the text in the Academy, without the log
  (decision 2026-12-16).
- One task per file, short: how to do it, how to check it is done.

`ruby scripts/check.rb` checks all of this.

## Walked or not

For GitHub, AWS and Kubernetes: the twelve tasks were walked in order on a new workspace of the alpha on 2026-12-16
and 2026-12-17 (`docs/first-path-log.md`, T95 to T106), with the three sources on sub-folders, and each task text was
corrected as the walk went. Two things did not pass. No run starts on that workspace (the log's G46, with the Cycloid
team): the runner's proof with `Academy hello`, a deploy by a member of either team, a promotion and a deploy of the
cluster Blueprint since its move are not done. And a source added with an owner other than the repository's team was
not walked: the app's source was added with the default owner and corrected by hand.

## Not yet

- The plugin of the tester's Git provider (GitHub: in the alpha since 2026-12-08, T34), for linking repositories and
  pull request previews. Not decided: whether Cycloid enables it with the other plugins or the tester does when they
  connect their Git.
- `Academy hello` in a trial workspace: whether it stays published once the runner is checked. As it is, every member
  of the workspace can deploy it. And whether the Resource its run leaves in `dev` is removed.
- Whether the tester, as Owner of the workspace, is also placed in `Platform Team`. The walk showed that a workspace's
  creator is a member of `Engineering` only, and that the wizards offer only one's own teams as stewarding team.
- Whether the person who prepares a workspace leaves `Platform Team`, and gives up the Owner assignment each
  Environment gives its creator by name, before the workspace is activated.
- How a new workspace gets its runs served by the platform without an act by hand on the platform (the log's G46).
- Setting the **Team lead** of `Development Team` is the tester's act, not a task here: in the mission where a
  developer can be invited into that team, the tester sets that developer as its Team lead; when nobody is invited, the
  tester takes the role themselves (decisions 2026-12-16).
- Blueprint ids: the Blueprints keep `academy-cluster` and `academy-app`. Names by cloud, stack and flavour are
  proposed for the day a second flavour arrives, and not decided.
- The tag inside the cluster Blueprint, which pins its Terraform files: whether it stays, now that nothing else here
  uses tags.
- The Academy's side is not built: until then people follow the task files from `setup.yaml`.
