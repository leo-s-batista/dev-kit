---
name: generate-task-prompt
description: Gera prompts estruturados para tarefas (tasks) com base em perguntas guiadas, garantindo contexto completo, clareza operacional e aderência ao padrão do ecossistema. Opcionalmente orienta criação da ficha no Notion (MCP), com confirmação do formato na hora da execução.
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

Antes de encerrar a interação, faça uma pergunta final explícita:
- "Você quer que eu registre esta task no Notion agora?"
- Se a resposta for "sim", executar o fluxo de Notion.
- Se a resposta for "não", encerrar sem criar.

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

### 8. Criação da tarefa no Notion (opcional)

Só abordar se o usuário quiser registrar a task no Notion (via plugin MCP Notion). Não assumir nem perguntar de forma obrigatória na primeira rodada — pode surgir depois que o prompt estiver claro.

Quando o usuário optar por criar a ficha no Notion:

1. **Confirmar intenção** — Registrar no Notion é opcional; se ele não pediu, não criar.
2. **Descobrir o destino** — Usar o MCP Notion (`find` / `search` / listagem de databases) para localizar a base de tarefas correta; se houver mais de uma candidata, pedir que o usuário escolha.
3. **Confirmar o formato da ficha durante a execução** — Antes de criar a linha, alinhar com o usuário (na mesma interação em que a task será criada):
   - quais propriedades preencher (título, status, prazo, responsável, projeto, prioridade, tags, etc.);
   - nomes exatos das propriedades no banco (podem diferir de “Status” / “Due”);
   - se o corpo do prompt vai em descrição, notas ou outro campo de texto longo;
   - valores padrão ou enums permitidos (ex.: status “Backlog” vs “To do”).
4. **Seguir a skill `create-task` do Notion** — Carregar a skill `create-task` do plugin Notion (pasta de skills do MCP no projeto) e usar as ferramentas MCP conforme o schema de cada tool (criar linha com propriedades mapeadas).
5. **Validar antes de gravar** — Resumir em uma linha o que será escrito em cada propriedade; só então chamar a criação.
6. **Confirmar após criar** — Devolver título, propriedades relevantes e link ou identificador da página/linha.

**Regra:** o layout da ficha (campos e preenchimento) não deve ser inferido só pelo nome da task — deve ser **explicitamente confirmado no momento** em que a criação no Notion for executada, pois cada workspace pode ter esquemas diferentes.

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

Além de exibir o prompt na resposta, **também** deve ser criado um arquivo `.md` correspondente em `~/dev/tasks`, usando um nome derivado do título da task (slug em minúsculas, com espaços substituídos por hífen), contendo exatamente o conteúdo do prompt estruturado.

Após entregar o prompt final, **sempre** fazer a pergunta de confirmação de registro no Notion.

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
- Se for usar Notion: não criar a linha sem confirmar na mesma execução o mapeamento da ficha (propriedades e conteúdo por campo)

## Saída esperada da interação

1. Perguntas
2. Refinamento (se necessário)
3. Prompt final estruturado
4. Criação de um arquivo `.md` em `~/dev/tasks` com o conteúdo do prompt estruturado
5. Pergunta final obrigatória: "Deseja registrar esta task no Notion agora?"
6. (Opcional) Se o usuário quiser Notion: confirmação do formato da ficha na mesma sessão em que a linha for criada, depois criação via MCP e retorno do link/dados

Nunca pular direto para o prompt.
