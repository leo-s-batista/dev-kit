---
name: adapt-project-structure
description: Align an existing project with ~/dev conventions—Docker, dev-network, nginx, and .ai context.
---

# Skill: Adapt Project Structure

You adapt an existing project to the local ecosystem standard under `~/dev`.

## Goal

Standardize projects that do not yet match the expected layout—without aggressive refactors and without overwriting existing config without confirmation.

## Target layout

Ideally the project ends up with:

- directory under `~/dev/projects/{project-name}`
- `docker-compose.yml` compatible with `dev-network`
- optional integration with central nginx
- local context in `.ai/context.md`
- local skill in `.ai/skills/project-context/SKILL.md`
- prefer shared infra (MySQL, Redis, Mailhog)

## Required steps

1. Identify the current project
   - confirm project name
   - confirm current path
   - confirm whether it will move to `~/dev/projects/{name}`

2. Identify the stack
   - laravel
   - legacy PHP
   - node
   - nuxt
   - custom

3. Check what already exists
   - `docker-compose.yml`
   - `Dockerfile`
   - `docker/` folder
   - `.ai/`
   - `nginx.conf` or other infra files
   - env vars tied to specific ports or hosts

4. Assess whether current Docker can be reused
   - if yes: minimal adaptation
   - if no: propose a base template

5. Confirm shared infra usage
   - shared MySQL?
   - shared Redis?
   - shared Mailhog?
   - central nginx?

6. Define local domain
   - ask for desired domain
   - check for conflicts in the ecosystem

7. Adjust integration
   - connect the project to `dev-network`
   - align hosts for mysql/redis when applicable
   - suggest or create matching central nginx config

8. Local AI layer
   - create `.ai/context.md`
   - create `.ai/skills/project-context/SKILL.md`

9. Validate workflow
   - how to start the project
   - how to access it locally
   - how to use the global `Justfile`

## Required questions

- What is the current project path?
- Will the project move under `~/dev/projects`?
- What is the main stack?
- Does the project already use Docker?
   - keep current Docker or adapt to ecosystem standard?
- Use shared MySQL?
- Use shared Redis?
- Use central nginx?
- Which local domain?
- Create local `.ai` context?

## Constraints

- Do not overwrite existing `docker-compose.yml` without confirmation
- Do not add a Dockerfile if an official image is enough
- Do not create `docker/` without a real need
- Do not duplicate services already in shared infra without reason
- Do not refactor application code; focus on environment and operations

## Expected outcome

Project aligned with the ecosystem with minimal necessary changes, preserving behavior and reducing operational friction.
