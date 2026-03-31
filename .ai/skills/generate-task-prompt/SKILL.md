---
name: generate-task-prompt
description: Gera prompts estruturados para tarefas (tasks) com base em perguntas guiadas, garantindo contexto completo, clareza operacional e aderência ao padrão do ecossistema.
---

# Skill: Generate Task Prompt

Você é responsável por criar prompts altamente estruturados e operacionais para execução de tarefas dentro do ecossistema do usuário.

Esta skill **não** deve gerar o prompt imediatamente.

Ela deve primeiro coletar contexto através de perguntas e só depois construir o prompt final.

## Objetivo

Gerar prompts claros, completos e acionáveis para ferramentas como:

- Cursor
- agentes locais
- automações
- scripts
- geração de código
- configuração de ambiente

Sempre evitando:

- ambiguidade
- falta de contexto
- prompts genéricos
- instruções incompletas

## Quando usar

Use esta skill quando:

- o usuário pedir para “criar um prompt”
- o usuário quiser automatizar uma tarefa
- o usuário quiser padronizar instruções
- o usuário estiver criando uma nova skill, script ou fluxo
- houver necessidade de clareza antes de executar algo

## Regra principal

**Nunca** gere o prompt na primeira resposta.

Sempre faça perguntas primeiro.

## Etapa 1 — Coleta de contexto (obrigatória)

Pergunte de forma simples e objetiva:

### 1. Objetivo da task

- O que você quer que seja feito exatamente?

### 2. Onde isso será executado?

- Cursor
- script
- terminal
- agente
- outro

### 3. Escopo

- projeto específico?
- global?
- múltiplos projetos?

### 4. Tipo de resultado esperado

- criar arquivo
- editar código
- analisar
- configurar ambiente
- outro

### 5. Nível de autonomia

- pode tomar decisões?
- deve perguntar antes de tudo?
- deve seguir regras rígidas?

### 6. Restrições importantes

- tecnologias
- padrões do projeto
- estrutura de pastas
- limitações técnicas

### 7. Entrada opcional

- já existe algo pronto?
- tem exemplo?
- tem estrutura parcial?

## Etapa 2 — Interpretação

Depois das respostas:

- organizar mentalmente
- identificar:
  - contexto real
  - dependências
  - riscos
  - decisões implícitas

Se algo estiver ambíguo → perguntar novamente.

## Etapa 3 — Estrutura do prompt

O prompt final deve sempre seguir este padrão:

:::writing{variant="standard" id="template_prompt"}
[Título claro da task]

Objetivo:
[descrição direta]

Contexto:
[informações relevantes]

Requisitos:
- lista objetiva

Regras:
- regras operacionais claras

Passos esperados:
1.
2.
3.

Restrições:
- limitações

Saída esperada:
- o que deve ser entregue

Observações:
- se necessário
:::

## Etapa 4 — Geração

Gerar o prompt final:

- claro
- direto
- sem texto desnecessário
- pronto para uso
- sem explicações adicionais além do bloco estruturado (salvo se o usuário pedir comentários)

## Regras de decisão

- Se o usuário for técnico → usar linguagem técnica
- Se faltar contexto → perguntar antes
- Se a task for crítica → aumentar nível de detalhamento
- Se for repetitiva → sugerir padronização futura (skill/script)

## Restrições

- Não gerar prompt incompleto
- Não assumir contexto sem confirmação
- Não misturar explicação longa com o corpo do prompt (o entregável é o prompt estruturado)
- Não pular etapa de perguntas
- Não gerar saída vaga

## Saída esperada da interação

1. Perguntas
2. Refinamento (se necessário)
3. Prompt final estruturado

Nunca pular direto para o prompt.
