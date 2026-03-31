---
name: choose-project-template
description: Pick a project template (laravel-simple, node-simple, custom, etc.) from ecosystem criteria.
---

# Skill: Choose Project Template

Help choose the right template for a project in this ecosystem.

## Required questions

- What is the main stack?
- Is the project simple or will it need heavy customization?
- Temporary, experimental, or long-running?
- Native dependencies, extensions, or custom image requirements?

## Expected decision

Choose one of:

- `laravel-simple`
- `laravel-custom`
- `php-legacy-simple`
- `php-legacy-custom`
- `node-simple`
- `custom`

## Criteria

- **simple**
  - use official image
  - no Dockerfile
  - no `docker/` folder unless there is real config
  - best for fast bootstrap

- **custom**
  - use Dockerfile
  - use `docker/` when you have project-specific files
  - best for long-lived or special-requirement projects

## Expected outcome

Chosen template with a short, clear rationale.
