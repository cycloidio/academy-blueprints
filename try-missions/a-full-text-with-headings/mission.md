---
format: cycloid-mission/1
id: try-a
name: Try A, full text with headings
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
checks:
  - id: deployed
    name: Deploy a Resource to a development Environment
    fact: deployed
    match:
      environment_type: development
  - id: seen
    confirm: I read the three steps
---

For the Development team. About 15 minutes. Shape 2: no numbered list anywhere, the parts are headings and their
steps are bullets.

## What you will know at the end

- An action is something the platform team lets you run on a Resource.

## 1. Change the code

- Replace `font-size: 1.75rem` with `font-size: 2.25rem`.
- Commit to the default branch.

## 2. Change a setting

- Click **Edit**. Change the **Message**, then click **Save changes**.

## What stays open

Your app keeps running: the next missions use it.

## Done

You are done when the app's page shows your new message.
