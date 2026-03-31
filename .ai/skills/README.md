---
title: Dev Kit Skills (`.ai/skills`)
description: Overview of the skills available in the `~/dev` ecosystem and when to use them.
---

## Overview

This directory contains the main skills that structure the local ecosystem in `~/dev`.  
Each subfolder contains a `SKILL.md` with detailed instructions for the agent.

## Skills list

| Skill (`name`) | File | Description (summary) | When to use |
| -------------- | ------- | --------------------- | ----------- |
| `initialize-dev-kit` | `initialize-dev-kit/SKILL.md` | Validates and initializes the local ecosystem (`~/dev`), including layout, shared infra, MCP, and network. | During first machine setup or when core kit structure seems broken or inconsistent. |
| `configure-cursor-mcp` | `configure-cursor-mcp/SKILL.md` | Guides Cursor MCP configuration pointing to `~/dev`, prioritizing the filesystem server. | When configuring or reviewing MCPs (filesystem, playwright, chrome-devtools), or when Cursor cannot see the ecosystem correctly. |
| `clone-and-register-project` | `clone-and-register-project/SKILL.md` | Clones (or registers) a repository under `~/dev/projects/{repo}` and integrates it with shared infra, nginx, and AI context. | When a new project must be onboarded into the ecosystem and follow the shared infrastructure pattern. |
| `choose-project-template` | `choose-project-template/SKILL.md` | Helps choose the appropriate template (laravel-simple, node-simple, custom, etc.). | Before creating/adapting a new project, to decide between a simple template or custom approach. |
| `adapt-project-structure` | `adapt-project-structure/SKILL.md` | Aligns an existing project with the `~/dev` standard (Docker, `dev-network`, nginx, `.ai`). | When a legacy or loosely structured project needs to conform to the kit standard. |
| `create-project-ai-context` | `create-project-ai-context/SKILL.md` | Creates the minimum AI context for a project (`.ai/context.md` and a context skill). | When a project still lacks clear local context for Cursor and needs concise operational documentation. |
| `create-project-agent` | `create-project-agent/SKILL.md` | Creates a specialized project agent under `.ai/agents/`, with scope, priorities, and critical areas. | When you want a dedicated agent to understand and review a specific project end-to-end. |
| `diagnose-local-routing` | `diagnose-local-routing/SKILL.md` | Diagnoses local access issues involving central nginx, `hosts`, `dev-network`, and containers. | When a local domain does not open, returns 502, or seems to route to the wrong service. |
| `register-local-domain` | `register-local-domain/SKILL.md` | Registers a local domain for a project in central nginx, including `hosts` and conflict checks. | When integrating a project into the local domain layer (e.g., `my-project.local`). |
| `generate-task-prompt` | `generate-task-prompt/SKILL.md` | Builds structured prompts for tasks after collecting context through guided questions. | When you need a clear operational prompt for a task, automation, new skill, or workflow. |
| `generate-postman-collection` | `generate-postman-collection/SKILL.md` | Generates consistent Postman v2.1 collections from APIs, OpenAPI specs, or textual requirements. | When the user asks for a Postman collection or needs to version/update API requests in Postman. |
| `nuxt2-to-nuxt4-migration` | `nuxt2-to-nuxt4-migration/SKILL.md` | Runs operational Nuxt 2 to Nuxt 4 migration with npm and TypeScript, focused on behavioral equivalence and traceability. | Use when the user requests migration of legacy Nuxt 2 projects to Nuxt 4, including batch/multi-project scenarios with human approval checkpoints. |

## Conventions

- **Frontmatter**: each `SKILL.md` starts with `name` (skill identifier) and `description` (when to use it).
- **Scope**: these skills assume the root ecosystem in `~/dev` with `infra/`, `projects/`, `templates/`, `scripts/`, and `.ai/` directories.
- **Evolution**: when adding new skills to this directory, keep this `README.md` updated with:
  - skill `name`  
  - subfolder/file  
  - one-line summary  
  - clear usage triggers ("when to use")

