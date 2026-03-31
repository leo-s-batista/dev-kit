---
name: generate-postman-collection
description: Gera ou estrutura coleções Postman (formato Collection v2.1), variáveis de ambiente e pastas a partir de APIs, OpenAPI ou requisitos descritos. Usar quando o usuário pedir coleção Postman, import JSON, documentar endpoints, ou sincronizar requests com um backend.
---

# Skill: Generate Postman Collection

## Objetivo

Produzir coleções Postman **consistentes e importáveis**, com pastas lógicas, variáveis (`{{baseUrl}}`, tokens, IDs), e requests com método, URL, headers, query, body e descrições úteis.

## Quando usar

- Pedido explícito de “coleção Postman”, “collection JSON”, “importar no Postman”
- API REST sem coleção ou com coleção desatualizada
- OpenAPI/Swagger existente que deve virar requests executáveis
- Documentação de fluxos (auth → recursos → ações)

## Formato de saída preferido

1. **Arquivo JSON Collection v2.1** (schema Postman) — pronto para **Import** no Postman ou gravação em `*.postman_collection.json`.
2. Opcionalmente, **Environment** separado (`*.postman_environment.json`) com variáveis por ambiente (dev/staging/prod).

Se o ecossistema tiver Postman MCP e o usuário quiser **criar no workspace**, usar as ferramentas de escrita do servidor (ex.: criar collection, pastas e requests) em vez de só entregar JSON — mas o JSON permanece válido como fallback e para versionamento no repositório.

## Estrutura da coleção

- **info**: `name`, `description`, `schema` (`https://schema.getpostman.com/json/collection/v2.1.0/collection.json`).
- **variable** (nível coleção): `baseUrl`, versão da API, prefixos comuns.
- **item**: array de pastas (`name` + `item` aninhado) ou requests diretos.
- Cada **request**:
  - `name` descritivo (verbo + recurso, ex.: `POST /users — criar`)
  - `request.method`, `request.url` como objeto (`raw` + `host` + `path` + `query`) ou `raw` string com `{{baseUrl}}`
  - `header`, `body` (raw/json, urlencoded, etc.) quando aplicável
  - `description` em markdown curto: propósito, pré-requisitos, campos obrigatórios

## Variáveis e ambientes

- Nunca hardcodar segredos no JSON da coleção versionada; usar `{{variable}}` e documentar no environment (ou `.env` local não commitado).
- Padronizar: `baseUrl`, `apiVersion` se existir, `accessToken` ou `Authorization` conforme o projeto.

## A partir de OpenAPI

- Mapear `servers` → `baseUrl`
- Agrupar por `tags` ou por `paths` em pastas
- Para cada operação: método, path, parâmetros path/query/header, requestBody, responses resumidas na descrição
- Gerar exemplos de body a partir de `example` ou primeiro schema de `content`

## Checklist antes de entregar

- [ ] JSON válido (v2.1) e importável
- [ ] Pastas com nomes estáveis (evitar duplicação confusa)
- [ ] URLs usam variáveis, não host fixo sensível ao ambiente
- [ ] Auth documentada (Bearer, API Key, Basic) como variável ou tipo correto no Postman
- [ ] Requests críticos (login, refresh) primeiro ou em pasta “Auth”

## O que não fazer

- Misturar formato v1 com v2.1
- Omitir `schema` em `info` sem motivo
- Colocar tokens reais em exemplos commitados

## Saída esperada

- Coleção (e opcionalmente environment) em blocos de código com nomes de arquivo sugeridos, **ou** instruções claras para criação via MCP quando o usuário preferir workspace cloud.
