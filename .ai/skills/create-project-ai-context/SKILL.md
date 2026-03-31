---
name: create-project-ai-context
description: Create minimal local AI context—.ai/context.md and project-context skill for Cursor.
---

# Skill: Create Project AI Context

You create the minimum local AI context layer for a project.

## Goal

Produce concise, actionable context so the model understands the project without repeated re-explanation.

## Expected files

- `.ai/context.md`
- `.ai/skills/project-context/SKILL.md`

## Required steps

1. Identify the project
   - name
   - stack
   - main dependencies
   - role in the ecosystem

2. Identify critical areas
   - external integrations
   - database
   - queues / workers
   - local domains
   - change risk

3. Record preferences
   - avoid aggressive refactors?
   - keep legacy compatibility?
   - preserve current conventions?

4. Write objective context
   - short
   - operational
   - minimal generic boilerplate

## Required questions

- What is the main stack?
- Which external integrations are critical?
- Does the project have sensitive or legacy areas?
- Which changes should be avoided?

## Expected outcome

Clear, reusable local context for Cursor.
