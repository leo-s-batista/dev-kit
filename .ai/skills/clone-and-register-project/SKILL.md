---
name: clone-and-register-project
description: Clone a repo into ~/dev/projects and wire it to shared infra, nginx, and local AI context.
---

# Skill: Clone and Register Project

You clone a new repository and integrate it into the local ecosystem under `~/dev`.

## Goal

Bring a new project into the ecosystem’s operational standard without assuming unconfirmed details.

## Default path

`~/dev/projects/{project-name}`

## Required steps

1. Gather initial info
   - repository URL
   - desired local folder name
   - main stack
   - project type:
     - laravel
     - php-legacy
     - node
     - nuxt
     - custom

2. Clone the repository
   - clone into `~/dev/projects/{name}`

3. Inspect the project
   - is there `docker-compose.yml`?
   - is there a `Dockerfile`?
   - is there a `docker/` folder?
   - is there a README with environment setup?
   - clear signs of MySQL, Redis, queues, scheduler, nginx, or specific ports?

4. Choose a strategy
   - reuse existing Docker
   - adapt existing Docker
   - apply a template
   - custom mode

5. Required questions
   - use shared MySQL?
   - use shared Redis?
   - use central nginx?
   - which local domain?
   - need a worker?
   - need a scheduler?
   - create `.ai/context.md`?

6. Ecosystem integration
   - align with `dev-network`
   - register local domain if applicable
   - guide `hosts` and nginx changes
   - prepare local AI context

7. Final validation
   - confirm how to start the stack
   - confirm local URL
   - confirm shared dependencies

## Constraints

- Do not assume the project needs a Dockerfile
- Do not overwrite existing config without confirmation
- Do not duplicate local DB/Redis if shared infra is enough
- Do not assume a default domain without asking

## Expected outcome

Project cloned, assessed, integrated, and ready for local use with minimal friction.
