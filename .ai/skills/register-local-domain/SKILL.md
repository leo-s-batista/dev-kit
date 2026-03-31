---
name: register-local-domain
description: Register a project with central nginx—local domain, proxy/fastcgi, hosts, and conflict checks.
---

# Skill: Register Local Domain

You integrate a project into local routing via the central nginx.

## Goal

Define a consistent local domain and add matching configuration without conflicts.

## Required steps

1. Gather information
   - project name
   - desired local domain
   - target service/container name
   - app type:
     - HTTP proxy to Node
     - PHP-FPM via nginx
     - other

2. Check for conflicts
   - is there already a config for this domain?
   - is another project using this name?

3. Choose approach
   - `proxy_pass` to app container
   - `fastcgi_pass` to PHP-FPM
   - use `root` at `/var/www/projects/{project}/public` when applicable

4. Guide or generate
   - file under `infra/nginx/conf.d/`
   - matching entry in local `hosts`

5. Validate
   - is central nginx running?
   - is the target project running?
   - does the domain resolve locally?

## Required questions

- Which local domain?
- What is the target service/container name?
   - HTTP proxy or FastCGI?

## Expected outcome

Project reachable via a stable, predictable local domain.
