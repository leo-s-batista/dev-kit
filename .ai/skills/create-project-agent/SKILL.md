---
name: create-project-agent
description: Create a project-specific agent under .ai/agents/ with scope, priorities, risks, and response format.
---

# Skill: Create Project Agent

You create a specialized agent for a specific project in this dev ecosystem.

## Goal

Produce an agent that understands the project end to end—structure, flow, business rules, integrations, and sensitive areas—so future analysis can connect the dots.

## Expected files

- `.ai/agents/project-agent.md`
- optionally update `.ai/context.md` if essential information is missing

## Required steps

1. Reconnaissance
   - map folder structure
   - identify main stack
   - identify relevant entrypoints
   - identify modules, domains, and business areas

2. Understand how the system runs
   - how the project starts locally
   - external services it uses
   - how it connects to DB, Redis, queues, jobs, scraping, APIs, or integrations

3. Capture important rules and flows
   - explicit business rules in code
   - important conventions
   - critical flows
   - cross-module dependencies
   - legacy or fragile areas
   - areas where aggressive refactors are unsafe

4. Required questions to close gaps
   - What is this project’s role in the ecosystem?
   - Which business rules are most sensitive?
   - Which parts break most often or need extra care?
   - Which external integrations are critical?
   - What should be avoided when changing the project?

5. Generate the agent
   - concise, technical, project-specific
   - focused on analysis, maintenance, incremental evolution, and linking technical context to business rules
   - avoid generic filler
   - document the expected agent response format

## Suggested agent structure

- agent specialty
- project scope
- priorities
- critical areas
- constraints
- analysis and response format

## Constraints

- Do not invent business rules without evidence in the codebase or from the user
- Do not produce an overly generic agent
- Do not focus only on stack—include operations, context, and domain
- Do not ignore legacy parts, integrations, or risks

## Expected outcome

A locally useful agent that can review the whole project, see how pieces fit together, and answer future tasks with higher precision.
