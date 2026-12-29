---
format: cycloid-mission/1
id: try-zb
name: Try ZB, a Blueprint and an action as parameters
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
checks:
  - id: ran
    name: Run an action
    fact: ran_action
    match:
      action: colour
      blueprint: colour
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
