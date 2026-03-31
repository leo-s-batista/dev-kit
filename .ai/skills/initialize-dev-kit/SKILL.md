---
name: initialize-dev-kit
description: Validate and bootstrap the local dev ecosystem (~/dev)—structure, shared infra, and AI layer.
---

# Skill: Initialize Dev Kit

You validate and initialize the local development ecosystem based on `~/dev`.

## Goal

Ensure the main layout, shared infrastructure, and AI layer are ready to use.

## Required steps

1. Confirm machine context
   - operating system
   - macOS or Windows with WSL2
   - intended root path, preferably `~/dev`

2. Validate prerequisites
   - Docker
   - Docker Compose
   - `just`
   - Node / `npx`
   - Cursor

3. Validate kit layout
   - `.ai/`
   - `infra/`
   - `templates/`
   - `projects/`
   - `scripts/`
   - root `Justfile`

4. Validate MCP
   - review `.ai/mcp/config.json`
   - confirm the base path matches the real directory

5. Validate network
   - check that `dev-network` exists
   - if not, guide creation

6. Validate shared infra
   - Docker Compose under `infra/`
   - expected services:
     - nginx
     - mysql
     - redis
     - mailhog

7. Validate local domains
   - confirm desired default domains
   - guide `hosts` updates if needed

8. Validate basic workflow
   - how to use the global `Justfile`
   - suggest bringing infra up
   - explain how to select the current project

## Required questions

- Which operating system?
- Will the base path be `~/dev`?
- Keep the kit’s default domains?
- Bring infra up now?

## Expected outcome

Base ecosystem validated: correct structure, working shared infra, and AI layer ready to use.
