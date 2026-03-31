# Dev Ecosystem Kit

Base kit for a local development ecosystem with:

- Docker-first workflow
- shared infrastructure
- central Nginx
- shared MySQL, Redis, and Mailhog
- isolated projects under `projects/`
- global `.ai/` and per-project `.ai/` for **Cursor** (rules, skills, agents, context)
- operational skills for Cursor
- global `Justfile` as the main interface
- templates for new projects

## Layout

```txt
~/dev/
  .ai/
  infra/
  templates/
  projects/
  scripts/
  Justfile
  .env.dev
```

## Suggested workflow

```bash
cd ~/dev
./scripts/bootstrap.sh
just infra-up
just use siopi-facil
just open
just app-up
```

## Notes

1. Set the path in `.ai/mcp/config.json` to your machine’s real base directory.
2. Add local domains to your `hosts` file.
3. The global `Justfile` holds default ecosystem commands.
4. A local `Justfile` should exist only when the project has meaningful project-specific tasks.
