---
format: cycloid-mission/1
id: try-o
name: Try O, other header keys
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
optional: true
by_hand: true
shows: colour
requires:
  - try-k
team: Platform Team
order: 3
checks:
  - id: deployed
    name: Deploy a Resource
    fact: deployed
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
