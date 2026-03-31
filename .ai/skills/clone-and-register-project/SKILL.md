---
name: clone-and-register-project
description: Clone a repo into ~/dev/projects and wire it to shared infra, nginx, and local AI context.
---

# Skill: Clone and Register Project

You bring a repository into the local ecosystem under `~/dev`, either by cloning it or by using an already-created local repository.

## Goal

Bring a new project into the ecosystem’s operational standard without assuming unconfirmed details.

## Default path

`~/dev/projects/{repo-basename}` — **always** the repository name (GitHub/GitLab basename, without `.git`). Do not ask for a separate “local folder name”; derive it from the clone URL.

## Required steps

1. Gather initial info
   - repository URL (optional when local path is already provided)
   - existing local path (if already cloned), e.g. `~/dev/projects/solar_agency`
   - main stack
   - project type:
     - laravel
     - php-legacy
     - node
     - nuxt
     - custom

2. Ensure source code exists at `~/dev/projects/{repo-basename}`
   - derive `{repo-basename}` from the URL (e.g. `https://github.com/org/pes1_backend.git` → `pes1_backend`)
   - if user provides an existing local path, trust that path first and set `{repo-basename}` from that folder name
   - if provided path is already under `~/dev/projects/`, keep it as-is (do not rename/move without confirmation)
   - if repo does not exist locally: clone into `~/dev/projects/{repo-basename}`
   - if repo already exists locally (e.g. `pes1_frontend`): skip cloning and continue with inspection
   - if Git auth fails (private repo / missing SSH key), offer local copy fallback:
     - Windows path example: `D:\Main\project` → WSL `/mnt/d/Main/project`
     - copy with `rsync -a <src>/ ~/dev/projects/{repo-basename}/`

### Already-cloned fast path

When the user states the repository is already cloned (example: `~/dev/projects/solar_agency`):
- skip clone and skip auth troubleshooting
- validate folder exists and is a git repository
- continue directly to project inspection and ecosystem integration
- still ask the required setup questions (shared infra, domain, worker, scheduler, `.ai/context.md`)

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
   - when applying a template, ensure `~/dev/templates` exists first; if missing, create it and add/populate the required template before proceeding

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

## Laravel + shared infra shortcut

After source code is available locally, if the project uses shared MySQL/Redis and central nginx, run from `~/dev`:

```bash
bash scripts/integrate-laravel-shared-infra.sh <repo-basename> <local-domain> [--no-nginx]
```

Example: `bash scripts/integrate-laravel-shared-infra.sh pes1_backend pes1-backend.local`
Without nginx at first: `bash scripts/integrate-laravel-shared-infra.sh pes1_backend pes1-backend.local --no-nginx`

### What the script should guarantee

- writes project `Dockerfile`, `docker-compose.yml`, `.dockerignore`, `Justfile`
- creates/updates `.ai/context.md`
- adds DB creation statement to infra MySQL init file when missing
- if nginx is enabled, writes `infra/nginx/conf.d/<domain>.conf`
- `docker-compose.yml` must be rendered with placeholders replaced (`__PREFIX__`, etc.), not copied raw

### Nginx + PHP-FPM requirement

For Laravel behind central nginx with PHP-FPM in project container:
- nginx root can point to `/var/www/projects/<project>/public` (nginx container path)
- but `SCRIPT_FILENAME` must target the PHP container mount path (usually `/var/www/public$fastcgi_script_name`)
- avoid static nginx upstream declarations that resolve only at startup when services may be down
- prefer Docker DNS dynamic resolution for upstreams:
  - add `resolver 127.0.0.11 valid=10s ipv6=off;`
  - set upstream as variable inside `location` (e.g. `set $upstream app:8080;`)
  - use `proxy_pass http://$upstream;` (or `fastcgi_pass $upstream;`) so nginx can start even if app containers are not yet up
- after adding/changing conf files, reload/restart nginx to ensure active config is updated

### Hosts guidance (WSL + Windows)

If browser runs on Windows, update Windows hosts file too:
- `C:\Windows\System32\drivers\etc\hosts`
- add: `127.0.0.1 <local-domain>`
- `hosts` is a file, not a folder

PowerShell snippet (run as Administrator) to add safely only when missing:

```powershell
$domain = "<local-domain>"
$hostsPath = "$env:WINDIR\System32\drivers\etc\hosts"
$entry = "127.0.0.1 $domain"

if (-not (Select-String -Path $hostsPath -Pattern "^\s*127\.0\.0\.1\s+$([regex]::Escape($domain))(\s|$)" -Quiet)) {
    Add-Content -Path $hostsPath -Value "`r`n$entry"
    Write-Host "Added hosts entry: $entry"
} else {
    Write-Host "Hosts entry already exists: $entry"
}
```

One-liner alternative:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d='<local-domain>'; $h='$env:WINDIR\System32\drivers\etc\hosts'; $e='127.0.0.1 '+$d; if(-not (Select-String -Path $h -Pattern ('^\s*127\.0\.0\.1\s+'+[regex]::Escape($d)+'(\s|$)') -Quiet)){ Add-Content -Path $h -Value ('`r`n'+$e); Write-Host ('Added: '+$e) } else { Write-Host ('Already exists: '+$e) }"
```

### Post-setup smoke checks

- `docker ps` shows infra + project containers healthy
- `curl -i http://<local-domain>` returns non-502
- if 502 occurs, check nginx logs + upstream host resolution and php-fpm script filename mapping

## Constraints

- Do not assume the project needs a Dockerfile
- Do not overwrite existing config without confirmation
- Do not duplicate local DB/Redis if shared infra is enough
- Do not assume a default domain without asking

## Expected outcome

Project source available locally (cloned or pre-existing), assessed, integrated, and ready for local use with minimal friction.
