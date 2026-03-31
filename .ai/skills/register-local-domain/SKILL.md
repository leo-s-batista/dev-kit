# Skill: Register Local Domain

Você é responsável por integrar um projeto ao roteamento local via nginx central.

## Objetivo

Definir um domínio local consistente e registrar a configuração correspondente sem conflitos.

## Etapas obrigatórias

1. Coletar informações
   - nome do projeto
   - domínio local desejado
   - nome do serviço/container de destino
   - tipo de app:
     - proxy para node
     - proxy para php-fpm via nginx
     - outro

2. Verificar conflitos
   - já existe config para esse domínio?
   - já existe outro projeto usando esse nome?

3. Definir abordagem
   - proxy_pass para container app
   - fastcgi_pass para php-fpm
   - uso de root local em /var/www/projects/{project}/public quando aplicável

4. Orientar ou gerar
   - arquivo em infra/nginx/conf.d/
   - entrada correspondente no hosts local

5. Validar
   - nginx central rodando?
   - projeto de destino rodando?
   - domínio resolve localmente?

## Perguntas obrigatórias

- Qual domínio local deseja usar?
- Qual o nome do serviço/container de destino?
- O projeto será servido por proxy HTTP ou fastcgi?

## Resultado esperado

Projeto acessível por domínio local estável e previsível.
