set shell := ["bash", "-cu"]

# -------- INFRA --------

infra-up:
    cd infra && docker compose up -d

infra-down:
    cd infra && docker compose down

infra-logs:
    cd infra && docker compose logs -f --tail=100

# -------- PROJECT CONTROL --------

use project:
    test -d "$HOME/dev/projects/{{project}}" || (echo "Projeto não encontrado: $HOME/dev/projects/{{project}}" && exit 1)
    echo "CURRENT_PROJECT={{project}}" > .env.dev
    echo "CURRENT_PATH=$HOME/dev/projects/{{project}}" >> .env.dev
    echo "Projeto atual: {{project}}"

app-up:
    source .env.dev && test -n "$CURRENT_PATH" && cd "$CURRENT_PATH" && docker compose up -d

app-down:
    source .env.dev && test -n "$CURRENT_PATH" && cd "$CURRENT_PATH" && docker compose down

app-logs:
    source .env.dev && test -n "$CURRENT_PATH" && cd "$CURRENT_PATH" && docker compose logs -f --tail=100

app-shell service="app":
    source .env.dev && test -n "$CURRENT_PATH" && cd "$CURRENT_PATH" && docker compose exec {{service}} sh || docker compose exec {{service}} bash

# -------- INIT / SCAFFOLD --------

init type name:
    test -d "templates/{{type}}" || (echo "Template não encontrado: templates/{{type}}" && exit 1)
    mkdir -p "projects/{{name}}"
    cp -R templates/{{type}}/. "projects/{{name}}/"
    echo "Projeto {{name}} criado com template {{type}}"

# -------- UTIL --------

open:
    source .env.dev && test -n "$CURRENT_PATH" && cursor "$CURRENT_PATH"

status:
    @echo "=== Containers ==="
    docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
    @echo ""
    @echo "=== Projeto atual ==="
    @cat .env.dev || true

network-create:
    docker network inspect dev-network >/dev/null 2>&1 || docker network create dev-network

mysql-shell:
    docker exec -it mysql mysql -uroot -proot
