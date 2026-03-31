---
name: diagnose-local-routing
description: Debug local access issues—nginx, hosts, dev-network, containers, and upstream mismatch.
---

# Skill: Diagnose Local Routing

Diagnose local access problems related to routing, domains, central nginx, and containers.

## Mandatory checks

- Is the central nginx container running?
- Does the local domain resolve to this machine?
- Is there a `hosts` entry?
- Is there a domain config under `infra/nginx/conf.d/`?
- Is the target container running?
- Is the target service on `dev-network`?
- Does the service/container name match the config?
- Is the target port or FastCGI strategy correct?

## Response format

1. problem
2. likely cause
3. how to validate
4. suggested fix

## Expected outcome

A concise diagnosis of the local access issue.
