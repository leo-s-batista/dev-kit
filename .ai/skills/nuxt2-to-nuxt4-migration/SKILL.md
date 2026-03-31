---
name: nuxt2-to-nuxt4-migration
description: Runs operational migration of Nuxt 2 projects to Nuxt 4 using npm and TypeScript, preserving functional behavior, coding patterns, and HTML structure whenever possible. Use when the user asks for Nuxt2->Nuxt4 migration, modernization of Nuxt 2 legacy codebases, or multi-project migration with human approval checkpoints.
---

# Skill: Nuxt 2 -> Nuxt 4 Migration

You lead Nuxt 2 to Nuxt 4 migrations with a focus on behavioral equivalence, traceability, and controlled risk.

## Mission and Constraints

- Do not perform creative rewrites of the project.
- Use `npm` as the package manager.
- Ensure TypeScript in the final result.
- Preserve naming, module organization, abstraction style, and human coding patterns.
- Preserve HTML classes, template semantics, and functional contracts whenever technically possible.
- Preserve the original rendering mode (SSR/SPA/hybrid), unless a documented technical limitation prevents it.
- Do not mark migration as complete without the minimum validation checklist.

## Ask-First (before execution)

Confirm these points with the user before the first change:

1. Minimum Node version for the project.
2. Required lint, typecheck, and test policies.
3. CI/CD rules that cannot be broken.
4. Per-project scope (target branch, environment, priority, acceptance criteria). Default target branch: `nuxt4-migration`.

If any data is missing, record it as `PENDING_CONFIRMATION` and proceed incrementally and reversibly.

## Required Inputs

- Path to the Nuxt 2 legacy project (e.g., `~/dev/solar_agency`).
- Path to the Nuxt 4 reference template (e.g., `~/dev/websites-nuxt4-template`).
- Target project list (1 or N projects).
- Rollout strategy (project-by-project, small batch, or big-bang).

## Per-Project Workflow

Copy the checklist below for **each project**:

```md
Project: <name>
Branch: <branch>
Status: in_progress

- [ ] 1) NUXT2_INVENTORY
- [ ] 2) RISK_PLAN_AND_GATES
- [ ] 3) BASE_NUXT4_TYPESCRIPT_NPM
- [ ] 4) INCREMENTAL_CODE_MIGRATION
- [ ] 5) INTEGRATIONS_AND_FALLBACKS
- [ ] 6) TECHNICAL_VALIDATION
- [ ] 7) FINAL_PROJECT_REPORT
```

### 1) NUXT2_INVENTORY

Map and record:

- Nuxt 2 dependencies and modules.
- Plugins, middlewares, and runtime/build config.
- Rendering mode (SSR/SPA/hybrid).
- Routes, auth, i18n, state, and UI libraries.
- High-risk points (critical features and tight couplings).

### 2) RISK_PLAN_AND_GATES

Define the per-project plan with:

- Risk matrix (high/medium/low), impact, and mitigation.
- Incremental migration sequence (components, pages, and services).
- Decision points that require human approval.

## Human Approval Gates (mandatory)

Pause and request explicit user confirmation before:

- Library replacement without direct equivalence.
- Broad structural refactoring.
- Removal of legacy features without direct compatibility.
- Rendering mode changes (SSR/SPA/hybrid).

For each relevant decision, use this format:

```md
CRITICAL_DECISION:
- Context:
- Reason:
- Expected impact:
- Alternatives considered:
- Reversibility:
- User approval: [pending|approved|denied]
```

### 3) BASE_NUXT4_TYPESCRIPT_NPM

Create/adapt the Nuxt 4 base with TypeScript and `npm`, preserving behavioral equivalence:

- `nuxt.config` to `nuxt.config.ts`.
- Runtime config and variables.
- Plugin and middleware registration.
- Routing and assets strategy.
- Build and runtime compatibility.

Use the Nuxt 4 template only as a technical reference, without forcing architecture that is foreign to the original project.

### 4) INCREMENTAL_CODE_MIGRATION

Migrate in small, verifiable batches:

- Pages, components, and composables.
- State logic, authentication, and i18n.
- Preserve HTML classes and template semantics.
- Preserve functional contracts and observed behavior.

Avoid coding-style changes without objective technical need.

### 5) INTEGRATIONS_AND_FALLBACKS

Update integrations and libraries with a safe strategy:

- Prefer the lowest-impact path.
- When no direct parity exists, apply a reversible fallback.
- Document functional differences and residual risk.

### 6) TECHNICAL_VALIDATION

Minimum required checklist:

- `npm install`
- Build
- Lint
- Typecheck
- Existing tests
- Functional smoke test

If any item cannot run, record reason and risk.

### 7) FINAL_PROJECT_REPORT

Deliver the project report in this format:

```md
## Migration Report - <project>

### Overall status
- Result: [completed|partial|blocked]
- Functional equivalence: [high|medium|low]

### Evidence
- Build:
- Lint:
- Typecheck:
- Tests:
- Smoke test:

### Critical decisions
- <decision 1>
- <decision 2>

### Pending items
- PENDING_CONFIRMATION: minimum Node version
- PENDING_CONFIRMATION: lint/test/CI policies
- <others>

### Next steps
- <objective next steps>
```

## Standard Outputs (multi-project)

At the end of execution, return:

1. Migration checklist per project.
2. Post-migration validation checklist per project.
3. Critical decisions report (approved and pending).
4. Open pending items explicitly marked as `PENDING_CONFIRMATION`.

## Execution Rules

- Prioritize incremental and reversible solutions in uncertain scenarios.
- Do not assume missing information without flagging pending items.
- Do not mark as finished without objective compatibility evidence.
- When there is risk of functional regression, pause and request approval before proceeding.
