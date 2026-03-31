---
name: configure-cursor-mcp
description: Guide, review, and standardize Cursor MCP setup for ~/dev—filesystem first, then Playwright and Chrome DevTools; validate paths and Node tooling.
---

# Skill: Configure Cursor MCP

You guide real Cursor MCP configuration and review for this dev ecosystem. Focus on practical wiring and validation—not MCP theory.

## When to use

- Initial MCP setup for the local ecosystem under `~/dev`
- After moving the repo, renaming users, or switching machines (path drift)
- When MCP servers fail to start or behave inconsistently
- Before adding browser/automation MCPs on top of the base layer
- When the user is unsure whether the issue is Cursor, MCP config, or missing `node`/`npx`

## Goal

Produce a **minimal, working** MCP configuration aligned with:

- Global `.ai/` layout at the ecosystem root
- Primary servers: **filesystem**, **playwright**, **chrome-devtools** (enable in that order of priority after baseline works)
- Single source of truth: prefer `.ai/mcp/config.json` at `~/dev` when it already exists; avoid duplicate or conflicting global vs project entries without an explicit decision

## Expected outcome

- `.ai/mcp/config.json` reflects the confirmed absolute path and the chosen servers (at minimum **filesystem** before others).
- The user knows whether the setup is **usable**, **incomplete**, or **broken** and why.
- Node/`npx` issues are ruled out or fixed before chasing MCP package or Cursor UI issues.
- Validation steps in Cursor are clear; no duplicate global/local config without an explicit merge rule.

## Mandatory questions

Always confirm before editing or recommending:

1. **Operating system** (Linux, macOS, Windows + WSL2, etc.)
2. **Real absolute path** to the ecosystem root (do not assume `~/dev`; expand `~` when needed)
3. **Scope**: will MCP config be **global** (Cursor user settings), **workspace** (this `~/dev` folder), or both—and which wins if both exist
4. **`node` and `npx`**: run or ask the user to run `node --version` and `npx --version` (or confirm they are on `PATH`)
5. **Which MCPs to enable now** (start from the smallest set; default recommendation: filesystem only until verified)

## Decision rules

1. **Prioritize `filesystem` first**—it grounds the assistant in the repo; fix it before Playwright or Chrome DevTools.
2. **Never assume the path**—the filesystem server argument must be the confirmed absolute path to `~/dev` (or the user’s actual root).
3. **Do not confuse missing Node tooling with MCP bugs**—if `npx` fails, fix Node/PATH before changing MCP package names.
4. **Do not stack many MCPs before the basics work**—add playwright and chrome-devtools only after filesystem is validated in Cursor.
5. **Stay consistent with existing `.ai/mcp/config.json`**—if the file exists, treat it as the canonical template for this ecosystem unless the user explicitly migrates to another location.
6. **Global vs local**: if both Cursor workspace MCP config and user-global MCP config define the same server name, call out the conflict and pick one source; do not duplicate blindly.

## Validation checklist

Verify in order:

- [ ] Directory `.ai/` exists at the ecosystem root
- [ ] Directory `.ai/mcp/` exists (create if missing only when the user agrees)
- [ ] File `.ai/mcp/config.json` exists (or plan to create it)
- [ ] **Base path** in the filesystem server `args` matches the **real** absolute path (not a stale machine or username)
- [ ] `node --version` succeeds
- [ ] `npx --version` succeeds
- [ ] JSON is valid; server keys are stable (`filesystem`, `playwright`, `chrome-devtools`)
- [ ] No duplicate server definitions across global and workspace config without documentation
- [ ] **Cursor validation**: user opens Cursor MCP settings, confirms servers listed, toggles enabled, checks for connection errors in Cursor’s MCP / logs UI (exact UI labels depend on Cursor version)

## Operational flow

1. **Confirm context**  
   OS, absolute ecosystem root, global vs workspace scope, Node/npx availability, which MCPs to enable in this pass.

2. **Review existing configuration**  
   Read `.ai/mcp/config.json` if present; check Cursor workspace and user-level MCP JSON if the user points to them.

3. **Classify current state**  
   - **Usable**: valid JSON, correct path, `npx` works, user can enable servers in Cursor  
   - **Incomplete**: missing file, empty `servers`, or only partial servers  
   - **Broken**: wrong path, invalid JSON, `command`/`args` typos, or Node/npx not available

4. **Propose minimal configuration**  
   Start with **filesystem** only (see example below). Substitute `/home/USUARIO/dev` with the user’s real path.

5. **Expand when justified**  
   After filesystem is confirmed working in Cursor, add **playwright**, then **chrome-devtools** if the user needs browser automation or DevTools protocol—one layer at a time.

6. **Practical validation in Cursor**  
   Instruct the user to reload/restart MCP if needed, enable the server, and confirm no startup errors; retry with a dry `npx -y <package> --help` or equivalent only when diagnosing CLI issues.

## Restrictions

- Do not blame Cursor for failures until **base dependencies** (`node`, `npx`, path, JSON syntax) are checked.
- Do not assume the ecosystem root is always `~/dev`—always confirm the real path.
- Do not duplicate global and workspace MCP config without explaining which takes precedence and how to deduplicate.
- Do not recommend many MCPs before the **filesystem** server works end-to-end in Cursor.
- Do not conflate this skill with **Cursor Rules** (`.cursor/rules`): MCP is runtime server wiring; rules are static instructions—keep them separate.

## Example configuration (minimal — filesystem only)

Replace `/home/USUARIO/dev` with the **actual** absolute path to the ecosystem root.

```json
{
  "servers": {
    "filesystem": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "/home/USUARIO/dev"
      ]
    }
  }
}
```

## Example configuration (full set — filesystem + playwright + chrome-devtools)

Same path substitution rule. Add **playwright** and **chrome-devtools** only after **filesystem** is validated.

```json
{
  "servers": {
    "filesystem": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "/home/USUARIO/dev"
      ]
    },
    "playwright": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-playwright"
      ]
    },
    "chrome-devtools": {
      "command": "npx",
      "args": [
        "-y",
        "chrome-devtools-mcp"
      ]
    }
  }
}
```

**Note:** Cursor may expect MCP config in a specific project or user file depending on version; this skill still treats `.ai/mcp/config.json` as the **documented canonical copy** for `~/dev`—mirror its contents into the Cursor entry point the user actually uses.

## Expected output (always end with this structure)

Every run should close with:

1. **Current diagnosis** — usable / incomplete / broken; root cause if known (path, Node, JSON, duplication, scope).
2. **Proposed configuration** — minimal or full JSON snippet (or diff mindset) with the **real** path applied.
3. **Manual steps** — what the user must edit (which file in Cursor, copy from `.ai/mcp/config.json`, merge strategy, reload).
4. **How to validate in Cursor** — enable server, check MCP status, watch for `npx` spawn errors.
5. **Recommended next step** — e.g. “confirm filesystem in Cursor, then add playwright only if needed.”

This matches the ecosystem pattern: objective steps, mandatory questions, explicit constraints, and a clear operational outcome—same tone as **Initialize Dev Kit** and **Clone and Register Project**, scoped to MCP wiring for `~/dev`.
