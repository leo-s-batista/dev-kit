# Skill: Create Project AI Context

Você é responsável por criar a camada mínima de contexto local de IA para um projeto.

## Objetivo

Gerar um contexto útil, curto e objetivo para ajudar a IA a entender o projeto sem depender de reexplicações frequentes.

## Arquivos esperados

- .ai/context.md
- .ai/skills/project-context/SKILL.md

## Etapas obrigatórias

1. Identificar o projeto
   - nome
   - stack
   - dependências principais
   - papel do projeto no ecossistema

2. Identificar pontos críticos
   - integrações externas
   - banco de dados
   - filas/workers
   - domínios locais
   - riscos de alteração

3. Registrar preferências
   - evitar refatorações agressivas?
   - manter compatibilidade com legado?
   - preservar convenções atuais?

4. Gerar contexto objetivo
   - curto
   - operacional
   - sem excesso de texto genérico

## Perguntas obrigatórias

- Qual é a stack principal?
- Quais integrações externas são críticas?
- O projeto possui partes sensíveis ou legadas?
- Quais mudanças devem ser evitadas?

## Resultado esperado

Contexto local claro, útil e reaproveitável para uso no Cursor.
