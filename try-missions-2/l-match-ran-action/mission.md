---
format: cycloid-mission/1
id: try-l
name: Try L, an unknown match key on ran_action
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
checks:
  - id: ran
    name: Run an action
    fact: ran_action
    match:
      colour: blue
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
