---
format: cycloid-mission/1
id: try-c
name: Try C, one list and one check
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
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
