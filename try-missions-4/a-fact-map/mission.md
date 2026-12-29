---
format: cycloid-mission/1
id: try-4a
name: Try 4A, a fact as a map
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
requires:
  - fact: runner_online
checks:
  - id: deployed
    name: Deploy a Resource
    fact: deployed
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.
