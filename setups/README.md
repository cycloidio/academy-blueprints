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

## `missions.yaml`

Beside each `setup.yaml`, and not read by the Academy: the missions of that combination, in the order they are walked,
with who each one is for (decision 2026-12-18). The task `missions` loads them into the workspace in that order,
for those teams: its text holds the same list as a table, and `scripts/check.rb` refuses a table that names another
mission, order or team than this file.

| Field | What it is |
|---|---|
| `format` | `1` |
| `git`, `cloud`, `stack` | The three keys again, checked against the path |
| `missions` | The missions in path order: `title` (the first line of the mission's text), `for` (the workspace's teams the mission is for: `Platform Team`, `Development Team`, or both), `folder` (the mission's folder, once its text is written) and `optional: true` on a mission the path can skip |

A mission without a `folder` is not written yet: it holds its place in the order. A mission's folder is under
`missions/`, in `any` or in a key of this combination. The field names are a draft until Cycloid reads them.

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

`ruby scripts/check.rb` checks all of this, and each `missions.yaml`.

## Walked or not

For GitHub, AWS and Kubernetes: the twelve tasks were walked in order on a new workspace of the alpha on 2026-12-16
and 2026-12-17 (`docs/first-path-log.md`, T95 to T109), with the three sources on sub-folders, and each task text was
corrected as the walk went. The runs of `Academy hello` succeeded once the Cycloid operations team had added the
workspace to the list the platform serves (the log's G46); the Cycloid team reported on 2026-12-29 that a new
workspace no longer needs this, the workspace task lost that step the same day, and no workspace has been created
since to see it. Not walked: a source added with an owner other than the
repository's team (the app's source was added with the default owner and corrected by hand); inviting the tester
into the two teams; a deploy by a member of either team, a promotion and a deploy of the cluster Blueprint since its
move, which belong to the tester's missions and need a cloud account connected.

The task `missions` was added on 2026-12-29 and was not part of that walk. Each of its acts was done by hand in a
test workspace of the alpha that day: the repository added as a source of missions, the folders brought in, each
mission published for its teams, the path made and published, then two missions added to it later. Not walked: the
task from its first line to its last on a workspace just prepared, and the daily read.

## Not yet

- The plugin of the tester's Git provider (GitHub: in the alpha since 2026-12-08, T34), for linking repositories and
  pull request previews. Not decided: whether Cycloid enables it with the other plugins or the tester does when they
  connect their Git.
- `Academy hello` in a trial workspace: whether it stays published once the runner is checked. As it is, every member
  of the workspace can deploy it. The Resource of its run is removed (decision 2026-12-17).
- Whether the person who prepares a workspace gives up the Owner assignment each Environment gives its creator by
  name. They stay a member of `Platform Team` and `Development Team` (decision 2026-12-17).
- The tester is invited last, once every other task is done, and is the workspace's Owner (decisions 2026-12-22).
  The workspace is activated once the tester has joined and holds their roles, Owner and Team lead of both teams
  (decision 2026-12-29, which replaces the rule of 2026-12-22 that the invitation was the activation). Not walked:
  the invitation and the roles given after it.
- How a new workspace gets its runs served by the platform without an act by hand on the platform (the log's G46).
- Team leads: the tester is to be Team lead of `Platform Team` and of `Development Team` (decision 2026-12-17).
  Making an invited developer a Team lead of `Development Team` stays the tester's act, in the mission where a
  developer can be invited (decision 2026-12-16). The decision of 2026-12-16 for the case where nobody is
  invited, the tester taking the role themselves, has nothing left to do.
- Blueprint ids: the Blueprints keep `academy-cluster` and `academy-app`. Names by cloud, stack and flavour are
  proposed for the day a second flavour arrives, and not decided.
- The tag inside the cluster Blueprint, which pins its Terraform files: whether it stays, now that nothing else here
  uses tags.
- Missions: where the path sits in the workspace's list, after the product's own missions or before them; who
  publishes a later version of a mission in a workspace already activated; whether the path is kept as a file of
  this repository, which the product can read, in place of the path made by hand in each workspace.
- The Academy's side is not built: until then people follow the task files from `setup.yaml`.
