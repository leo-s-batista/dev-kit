# Skill: Choose Project Template

Ajuda a escolher o template ideal para um projeto dentro do ecossistema.

## Perguntas obrigatórias

- Qual a stack principal?
- O projeto é simples ou vai exigir customizações?
- O projeto é temporário, experimental ou de uso contínuo?
- Há dependências nativas, extensões ou requisitos de imagem customizada?

## Decisão esperada

Escolher entre:
- laravel-simple
- laravel-custom
- php-legacy-simple
- php-legacy-custom
- node-simple
- custom

## Critérios

- simple:
  - usar imagem oficial
  - sem Dockerfile
  - sem pasta docker/ se não houver config real
  - ideal para bootstrap rápido

- custom:
  - usar Dockerfile
  - usar pasta docker/ quando houver arquivos próprios
  - ideal para projetos duradouros ou com requisitos específicos

## Resultado esperado

Template escolhido com justificativa curta e objetiva.
