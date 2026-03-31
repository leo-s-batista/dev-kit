# Dev Ecosystem Kit

Kit base para um ecossistema de desenvolvimento local com:

- Docker-first
- infra compartilhada
- Nginx central
- MySQL, Redis e Mailhog compartilhados
- projetos isolados em `projects/`
- `.ai/` global e `.ai/` local por projeto
- skills operacionais para Cursor
- `Justfile` global como interface principal
- templates para novos projetos

## Estrutura

```txt
~/dev/
  .ai/
  infra/
  templates/
  projects/
  scripts/
  Justfile
  .env.dev
```

## Fluxo sugerido

```bash
cd ~/dev
./scripts/bootstrap.sh
just infra-up
just use siopi-facil
just open
just app-up
```

## Observações

1. Ajuste o path em `.ai/mcp/config.json` para o caminho real da sua máquina.
2. Adicione os domínios locais no arquivo `hosts`.
3. O `Justfile` global concentra os comandos padrão do ecossistema.
4. `Justfile` local só deve existir quando o projeto tiver tarefas próprias relevantes.
