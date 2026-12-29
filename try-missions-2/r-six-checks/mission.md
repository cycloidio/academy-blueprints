---
format: cycloid-mission/1
id: try-r
name: Try R, six checks
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 15
checks:
  - id: c0
    name: Check 0
    fact: runner_online
  - id: c1
    name: Check 1
    fact: provider_connected
  - id: c2
    name: Check 2
    fact: blueprint_ready
  - id: c3
    name: Check 3
    fact: environment_ready
  - id: c4
    name: Check 4
    fact: repository_added
  - id: c5
    name: Check 5
    fact: scorecard_enabled
---

1. **Deploy the app**

   Open [the catalog](/deploy) and deploy the app in `dev`.

2. **Look at what you got**

   Read the lines the run wrote.
