# Skill: Create Project Agent

Você é responsável por criar um agente especializado para um projeto específico do ecossistema.

## Objetivo

Gerar um agente que compreenda o projeto como um todo, revisando estrutura, fluxo, regras de negócio, integrações e pontos sensíveis para conseguir ligar os pontos durante análises futuras.

## Arquivos esperados

- .ai/agents/project-agent.md
- opcionalmente atualizar .ai/context.md se faltarem informações essenciais

## Etapas obrigatórias

1. Fazer reconhecimento do projeto
   - mapear estrutura de pastas
   - identificar stack principal
   - identificar entrypoints relevantes
   - identificar módulos, domínios e áreas de negócio

2. Entender a operação do sistema
   - como o projeto sobe localmente
   - quais serviços externos ele usa
   - como se conecta a banco, redis, filas, jobs, scraping, APIs ou integrações

3. Levantar regras e fluxos importantes
   - regras de negócio explícitas no código
   - convenções importantes
   - fluxos críticos
   - dependências entre módulos
   - partes legadas ou frágeis
   - áreas onde não se deve refatorar agressivamente

4. Perguntas obrigatórias para fechar lacunas
   - Qual é o papel do projeto no ecossistema?
   - Quais regras de negócio são mais sensíveis?
   - Quais partes do sistema mais quebram ou exigem cuidado?
   - Quais integrações externas são críticas?
   - O que deve ser evitado ao alterar o projeto?

5. Gerar o agente
   - agente objetivo, técnico e específico
   - focado em análise, manutenção, evolução incremental e ligação entre contexto técnico e regra de negócio
   - evitar texto genérico
   - registrar formato esperado de resposta do agente

## Estrutura sugerida do agente

- especialidade do agente
- escopo do projeto
- prioridades
- áreas críticas
- restrições
- formato de análise e resposta

## Restrições

- Não inventar regras de negócio sem base
- Não produzir um agente genérico demais
- Não focar apenas em stack; incluir operação, contexto e domínio
- Não ignorar partes legadas, integrações e riscos

## Resultado esperado

Agente local realmente útil, capaz de revisar o projeto inteiro, entender como as partes se conectam e responder com mais precisão em tarefas futuras.
