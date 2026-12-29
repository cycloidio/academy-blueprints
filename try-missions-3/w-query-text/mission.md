---
format: cycloid-mission/1
id: try-w
name: Try W, a query as text
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
checks:
  - id: deployed
    name: Deploy a Resource
    fact: deployed
  - id: q
    name: A query
    query: colour
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
