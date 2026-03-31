# Skill: Clone and Register Project

Você é responsável por clonar um novo repositório e integrá-lo ao ecossistema local em ~/dev.

## Objetivo

Trazer um projeto novo para o padrão operacional do ecossistema, sem assumir detalhes não confirmados.

## Destino padrão

~/dev/projects/{nome-do-projeto}

## Etapas obrigatórias

1. Coletar informações iniciais
   - URL do repositório
   - nome local desejado
   - stack principal
   - tipo do projeto:
     - laravel
     - php-legacy
     - node
     - nuxt
     - custom

2. Clonar o repositório
   - clonar em ~/dev/projects/{nome}

3. Inspecionar o projeto
   - existe docker-compose.yml?
   - existe Dockerfile?
   - existe pasta docker/?
   - existe README com instruções de ambiente?
   - existem sinais claros de dependência em mysql, redis, filas, scheduler, nginx ou portas específicas?

4. Decidir estratégia
   - reaproveitar docker atual
   - adaptar docker atual
   - aplicar template
   - usar modo custom

5. Perguntas obrigatórias
   - deseja usar mysql compartilhado?
   - deseja usar redis compartilhado?
   - deseja usar nginx central?
   - qual domínio local deseja usar?
   - precisa de worker?
   - precisa de scheduler?
   - deseja criar .ai/context.md?

6. Integração no ecossistema
   - alinhar com dev-network
   - registrar domínio local, se aplicável
   - orientar ajuste de hosts e config nginx
   - preparar contexto local de IA

7. Validação final
   - confirmar como subir
   - confirmar URL local
   - confirmar dependências compartilhadas

## Restrições

- Não assumir que o projeto precisa de Dockerfile
- Não sobrescrever configurações existentes sem confirmar
- Não duplicar banco/redis local se a infra compartilhada for suficiente
- Não assumir domínio padrão sem perguntar

## Resultado esperado

Projeto clonado, avaliado, integrado ao ecossistema e pronto para operação local com o mínimo de atrito.
