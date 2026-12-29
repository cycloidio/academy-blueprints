---
format: cycloid-mission/1
id: try5-c
name: Try 5 C, requires a mission that does not exist
description: A test file, to learn what the format accepts.
outcome: At the end, the format is known.
language: en
duration_minutes: 5
requires:
  - mission: tenant:no-such-mission
checks:
  - id: seen
    confirm: I read it
---

A test.
