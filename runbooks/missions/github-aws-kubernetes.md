The tester's missions are files of this repository, and a workspace reads them from Git. This task brings them into
the workspace, publishes each one for its team and puts them in one path, in order. It is done by hand, mission by
mission: the product has no way yet to load a path with its teams in one act.

It needs the repository of the catalog task, **Reachable**, and the two teams.

## Bring the missions in

**Missions** → **Add a mission** → **From a Git repository**. Choose `cycloidio/academy-blueprints`, then **Next**.
**Branch or tag**: `master`. **Folder to look in**: `missions`. Then **Look for missions**: "Folders to bring in"
lists one folder per mission, all ticked. They are the seventeen of the table below: leave them ticked, then **Bring
them in**.

The repository now has a row above the list, with **Sync now**, and it says whose rights it is read with: yours.
Each mission is a draft at the end of the list. A draft does not show to its readers until it is published.

## Publish each mission for its team

Open each draft, choose its teams in **Teams**, then **Publish version 1** and confirm. A draft from Git has no
**Save**: the choice is saved by the publication. The dialog says who will see the mission: the role comes from the
mission's file, the team from this choice.

| Section of the path | Mission | Teams |
|---|---|---|
| 1. Your workspace reaches your Git and your cloud | See what Cycloid set up for you | `Platform Team` |
| 1. Your workspace reaches your Git and your cloud | Connect your Git | `Platform Team` |
| 1. Your workspace reaches your Git and your cloud | Connect your cloud | `Platform Team` |
| 1. Your workspace reaches your Git and your cloud | Create your cluster | `Platform Team` |
| 2. From first deploy to production | Deploy your app from the catalog | `Development Team` |
| 2. From first deploy to production | Day-2: change your app | `Development Team` |
| 2. From first deploy to production | Set up previews | `Development Team` |
| 2. From first deploy to production | Preview a pull request | `Development Team` |
| 2. From first deploy to production | Promote to production | `Development Team` |
| 2. From first deploy to production | Add an approval on production | `Platform Team` |
| 2. From first deploy to production | Ask for an approval | `Development Team` |
| 2. From first deploy to production | Approve or reject a request | `Development Team` |
| 3. Who owns what, how you deliver | Catalog, ownership and standards | `Platform Team` |
| 3. Who owns what, how you deliver | Delivery metrics | `Platform Team` and `Development Team` |
| 4. Your own catalog | Create and change a Blueprint | `Platform Team` |
| 4. Your own catalog | Publish a "new service" golden path | `Platform Team` |
| 4. Your own catalog | Create a new service from the golden path | `Development Team` |

The **Teams** selector takes several teams: Delivery metrics holds both, with no second copy.

## Make the path

Publish the missions first: a mission still a draft is left out of the path its readers see, and a section whose
missions are all drafts is not drawn at all.

**Add a mission** → **Path**:

- **Name**: `Kubernetes on GitHub and AWS`.
- **Description**, on one line:
  `Four sessions: connect your Git and your cloud, deploy and promote your app, see who owns what, then write your own Blueprint.`
- "What they will have at the end", **Badge** and the text stay empty; **Shared path** stays off.
- Under **Missions**, type the first section's title, with its number, as in the table. **Add missions** opens a
  list with a search: **Add** the section's missions in the table's order, then **Done**. Then **Add a section**
  for each of the three others. Each section reads "Asks for all of" its missions: leave it so.

Then **Publish**, and **Publish version 1** in the dialog. Nothing asks for a team: a path shows to everyone who
sees one of its missions, and each reader is asked only for the missions they see.

Check: on **Missions**, the path reads **Published** with "17 missions"; opened, it lists the four sections in
order; none of the seventeen keeps a row of its own, and none is left a **Draft**. Then open the path as its readers
do, from **Portal**: the four sections with their titles, and **Start** on each mission, or **Continue** where what
you did while preparing already counts for you.

The path joins the end of the list, after the missions every new workspace comes with. Not decided: whether it
stays there. Its row's menu has **Move up**.

## After a later change in Git

The product reads the repository again every day, and **Sync now** reads it at once. A mission whose file changed
then offers **Publish version 2**: the new text replaces the old one for its readers, and what they had done stays
done. A new mission folder is not brought in by a sync: the repository row's menu → **Change folders**, tick it,
**Save and sync**. Then publish it for its team, add it to its section of the path with **Add missions** and publish
the path's next version.

Not decided: who publishes a later version in a workspace that is already activated.

Each act of this task was done by hand in a test workspace on 2026-12-29, for fifteen missions and then for two
more. Not walked: the whole task in one sitting on a workspace just prepared; the daily read; what the daily read
does once the person who added the repository has left the workspace.
