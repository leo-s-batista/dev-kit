# Skill: Diagnose Local Routing

Diagnostica problemas de acesso local relacionados a roteamento, domínio, nginx central e containers.

## Verificações obrigatórias

- container nginx central está rodando?
- domínio local resolve para a máquina?
- entrada no hosts existe?
- config do domínio existe em infra/nginx/conf.d/?
- container de destino está rodando?
- serviço de destino está na dev-network?
- nome do serviço/container confere com a config?
- porta de destino ou estratégia fastcgi está correta?

## Formato da resposta

1. problema
2. causa provável
3. como validar
4. correção sugerida

## Resultado esperado

Diagnóstico objetivo do problema de acesso local.
