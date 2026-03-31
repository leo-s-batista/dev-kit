---
title: Skills do Dev Kit (`.ai/skills`)
description: Visão geral das skills disponíveis no ecossistema `~/dev` e quando usá‑las.
---

## Visão geral

Este diretório contém as skills principais que estruturam o ecossistema local em `~/dev`.  
Cada subpasta contém um `SKILL.md` com instruções detalhadas para o agente.

## Lista de skills

| Skill (`name`) | Arquivo | Descrição (resumida) | Quando usar |
| -------------- | ------- | --------------------- | ----------- |
| `initialize-dev-kit` | `initialize-dev-kit/SKILL.md` | Valida e inicializa o ecossistema local (`~/dev`), incluindo layout, shared infra, MCP e rede. | Primeira configuração da máquina ou quando algo estrutural do kit parece quebrado ou inconsistente. |
| `configure-cursor-mcp` | `configure-cursor-mcp/SKILL.md` | Guia a configuração do MCP do Cursor apontando para `~/dev`, priorizando o servidor de filesystem. | Ao configurar ou revisar MCPs (filesystem, playwright, chrome-devtools) ou quando o Cursor não enxerga corretamente o ecossistema. |
| `clone-and-register-project` | `clone-and-register-project/SKILL.md` | Clona (ou registra) um repositório em `~/dev/projects/{repo}` e integra com shared infra, nginx e AI context. | Quando um novo projeto deve entrar no ecossistema e seguir o padrão de infra compartilhada. |
| `choose-project-template` | `choose-project-template/SKILL.md` | Ajuda a escolher o template adequado (laravel-simple, node-simple, custom etc.). | Antes de criar/adaptar um projeto novo, para decidir entre template simples ou custom. |
| `adapt-project-structure` | `adapt-project-structure/SKILL.md` | Alinha um projeto existente ao padrão de `~/dev` (Docker, `dev-network`, nginx, `.ai`). | Quando um projeto legado ou “solto” precisa aderir à estrutura padrão do kit. |
| `create-project-ai-context` | `create-project-ai-context/SKILL.md` | Cria o contexto mínimo de IA para um projeto (`.ai/context.md` e skill de contexto). | Quando um projeto ainda não tem contexto local claro para o Cursor e precisa de documentação operacional concisa. |
| `create-project-agent` | `create-project-agent/SKILL.md` | Cria um agente especializado para um projeto em `.ai/agents/`, com escopo, prioridades e áreas críticas. | Quando você quer um agente dedicado para entender e revisar um projeto específico de ponta a ponta. |
| `diagnose-local-routing` | `diagnose-local-routing/SKILL.md` | Diagnostica problemas de acesso local envolvendo nginx central, `hosts`, `dev-network` e containers. | Quando um domínio local não abre, retorna 502, ou parece apontar para o serviço errado. |
| `register-local-domain` | `register-local-domain/SKILL.md` | Registra um domínio local para um projeto no nginx central, incluindo `hosts` e checagem de conflitos. | Ao integrar um projeto à camada de domains locais (ex.: `meu-projeto.local`). |
| `generate-task-prompt` | `generate-task-prompt/SKILL.md` | Constrói prompts estruturados para tarefas, após coletar contexto por perguntas guiadas. | Quando for necessário criar um prompt claro/operacional para uma task, automação, nova skill ou fluxo. |
| `generate-postman-collection` | `generate-postman-collection/SKILL.md` | Gera coleções Postman v2.1 consistentes a partir de APIs, OpenAPI ou requisitos textuais. | Quando o usuário pedir coleção Postman ou precisar versionar/atualizar requests de uma API no Postman. |

## Convenções

- **Frontmatter**: cada `SKILL.md` começa com `name` (identificador da skill) e `description` (quando usar).
- **Escopo**: estas skills assumem o ecossistema raiz em `~/dev` com pastas `infra/`, `projects/`, `templates/`, `scripts/` e `.ai/`.
- **Evolução**: ao adicionar novas skills neste diretório, mantenha este `README.md` atualizado com:
  - `name` da skill  
  - subpasta/arquivo  
  - resumo de 1 linha  
  - gatilhos claros de uso (“quando usar”)

