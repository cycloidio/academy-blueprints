---
format: cycloid-mission/1
id: try-m
name: Try M, an unknown match key on approval_held
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
checks:
  - id: held
    name: Have a request held
    fact: approval_held
    match:
      colour: blue
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
