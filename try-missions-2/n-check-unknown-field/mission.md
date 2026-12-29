---
format: cycloid-mission/1
id: try-n
name: Try N, an unknown field in a check
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
checks:
  - id: deployed
    name: Deploy a Resource
    fact: deployed
    kind: manual
    optional: true
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
