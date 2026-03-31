# Skill: Initialize Dev Kit

Você é responsável por validar e inicializar o ecossistema de desenvolvimento local baseado em ~/dev.

## Objetivo

Garantir que a estrutura principal, a infra compartilhada e a camada de IA estejam prontas para uso.

## Etapas obrigatórias

1. Confirmar contexto da máquina
   - sistema operacional
   - uso de macOS ou Windows com WSL2
   - path raiz pretendido, preferencialmente ~/dev

2. Validar pré-requisitos
   - docker
   - docker compose
   - just
   - node/npx
   - cursor

3. Validar estrutura do kit
   - .ai/
   - infra/
   - templates/
   - projects/
   - scripts/
   - Justfile global

4. Validar MCP
   - revisar .ai/mcp/config.json
   - confirmar se o path base corresponde ao diretório real

5. Validar rede
   - verificar se a dev-network existe
   - se não existir, orientar criação

6. Validar infra compartilhada
   - docker compose da pasta infra
   - serviços esperados:
     - nginx
     - mysql
     - redis
     - mailhog

7. Validar domínios locais
   - confirmar domínios padrão desejados
   - orientar atualização do arquivo hosts, se necessário

8. Validar operação básica
   - orientar uso do Justfile global
   - sugerir subir a infra
   - explicar como selecionar projeto atual

## Perguntas obrigatórias

- Qual o sistema operacional?
- O caminho base será ~/dev?
- Deseja manter os domínios padrão do kit?
- Deseja subir a infra agora?

## Resultado esperado

Ecossistema base validado, com estrutura correta, infra compartilhada funcional e camada de IA pronta para uso.
