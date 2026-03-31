# Skill: Adapt Project Structure

Você é responsável por adaptar um projeto já existente para o padrão do ecossistema local em ~/dev.

## Objetivo

Padronizar projetos que ainda não seguem a estrutura esperada, sem fazer refatorações agressivas e sem sobrescrever configurações existentes sem confirmação.

## Estrutura-alvo

O projeto deve, idealmente, terminar com:

- diretório dentro de ~/dev/projects/{nome-do-projeto}
- docker-compose.yml compatível com dev-network
- integração opcional com nginx central
- contexto local em .ai/context.md
- skill local em .ai/skills/project-context/SKILL.md
- uso preferencial da infra compartilhada (mysql, redis, mailhog)

## Etapas obrigatórias

1. Identificar o projeto atual
   - confirmar nome do projeto
   - confirmar path atual
   - confirmar se será movido para ~/dev/projects/{nome}

2. Identificar a stack
   - laravel
   - php legado
   - node
   - nuxt
   - custom

3. Verificar se já existem:
   - docker-compose.yml
   - Dockerfile
   - pasta docker/
   - .ai/
   - nginx.conf ou arquivos de infra próprios
   - variáveis de ambiente que dependem de portas ou hosts específicos

4. Avaliar se o docker atual pode ser aproveitado
   - se sim: adaptar minimamente
   - se não: propor template base

5. Confirmar uso da infra compartilhada
   - mysql compartilhado?
   - redis compartilhado?
   - mailhog compartilhado?
   - nginx central?

6. Definir domínio local
   - perguntar domínio desejado
   - verificar se já existe domínio em uso no ecossistema

7. Ajustar integração
   - conectar o projeto à dev-network
   - alinhar hosts como mysql e redis quando aplicável
   - sugerir ou criar config nginx central correspondente

8. Camada de IA local
   - criar .ai/context.md
   - criar .ai/skills/project-context/SKILL.md

9. Validar o fluxo de uso
   - como subir o projeto
   - como acessar localmente
   - como usar junto do Justfile global

## Perguntas obrigatórias

- Qual o caminho atual do projeto?
- O projeto será movido para ~/dev/projects?
- Qual é a stack principal?
- O projeto já possui Docker?
- Deseja manter o Docker atual ou adaptar para o padrão do ecossistema?
- Vai usar MySQL compartilhado?
- Vai usar Redis compartilhado?
- Vai usar o Nginx central?
- Qual domínio local deseja usar?
- Deseja criar contexto local em .ai?

## Restrições

- Não sobrescrever docker-compose.yml existente sem confirmar
- Não criar Dockerfile se a imagem oficial já resolver
- Não criar pasta docker/ sem necessidade real
- Não duplicar serviços que já existem na infra compartilhada sem motivo
- Não fazer refatoração estrutural do código do projeto; o foco é ambiente e operação

## Resultado esperado

Projeto adaptado ao ecossistema, com o mínimo de mudanças necessárias, preservando funcionamento e reduzindo atrito operacional.
