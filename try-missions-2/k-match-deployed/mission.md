---
format: cycloid-mission/1
id: try-k
name: Try K, an unknown match key on deployed
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
checks:
  - id: deployed
    name: Deploy a Resource
    fact: deployed
    match:
      colour: blue
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
