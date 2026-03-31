#!/usr/bin/env bash
set -euo pipefail

# Uso:
#   integrate-laravel-shared-infra.sh <repo-basename> <local-domain> [--no-nginx]
# Ex.:
#   integrate-laravel-shared-infra.sh pes1_backend pes1-backend.local
#   integrate-laravel-shared-infra.sh pes1_backend pes1-backend.local --no-nginx

BASE="${HOME}/dev"
PROJECT="${1:?nome do projeto (pasta em projects/)}"
DOMAIN="${2:?domínio local (ex.: pes1-backend.local)}"
NO_NGINX="${3:-}"

PROJECT_PATH="$BASE/projects/$PROJECT"
TEMPLATE="$BASE/templates/laravel-shared-infra"
INFRA_NGINX="$BASE/infra/nginx/conf.d"
MYSQL_INIT="$BASE/infra/mysql/init/01-create-databases.sql"

if [ ! -f "$PROJECT_PATH/artisan" ]; then
  echo "Esperado Laravel em: $PROJECT_PATH (arquivo artisan ausente)."
  echo "Clone o repositório primeiro, por exemplo:"
  echo "  mkdir -p $BASE/projects && git clone <url> $PROJECT_PATH"
  exit 1
fi

PREFIX="${PROJECT//_/-}"
DB_NAME="$PROJECT"

replace_placeholders() {
  sed -e "s/__PREFIX__/${PREFIX}/g" \
      -e "s/__PROJECT__/${PROJECT}/g" \
      -e "s/__DOMAIN__/${DOMAIN}/g" \
      -e "s/__DB_NAME__/${DB_NAME}/g"
}

for f in Dockerfile .dockerignore Justfile; do
  cp "$TEMPLATE/$f" "$PROJECT_PATH/$f"
done
replace_placeholders < "$TEMPLATE/docker-compose.yml" > "$PROJECT_PATH/docker-compose.yml"

mkdir -p "$PROJECT_PATH/.ai"
replace_placeholders < "$TEMPLATE/dot-ai-context.md.template" > "$PROJECT_PATH/.ai/context.md"

NGINX_OUT="$INFRA_NGINX/${DOMAIN}.conf"
if [ "$NO_NGINX" != "--no-nginx" ]; then
  replace_placeholders < "$TEMPLATE/nginx-site.conf.template" > "$NGINX_OUT"
  echo "Nginx escrito em $NGINX_OUT"
else
  echo "Registro no nginx ignorado (--no-nginx)."
fi

if ! grep -q "CREATE DATABASE IF NOT EXISTS ${DB_NAME}" "$MYSQL_INIT" 2>/dev/null; then
  echo "CREATE DATABASE IF NOT EXISTS ${DB_NAME};" >> "$MYSQL_INIT"
  echo "Banco '${DB_NAME}' adicionado em $MYSQL_INIT (recrie o MySQL ou crie o DB manualmente se o volume já existir)."
fi

if [ ! -f "$PROJECT_PATH/.env" ] && [ -f "$PROJECT_PATH/.env.example" ]; then
  cp "$PROJECT_PATH/.env.example" "$PROJECT_PATH/.env"
  echo "Criado .env a partir de .env.example — ajuste DB_DATABASE, DB_HOST=mysql, REDIS_HOST=redis."
fi

echo ""
echo "Próximos passos:"
if [ "$NO_NGINX" != "--no-nginx" ]; then
  echo "  1. /etc/hosts: 127.0.0.1 ${DOMAIN}"
else
  echo "  1. (opcional) quando quiser acesso por domínio, rode sem --no-nginx e adicione ${DOMAIN} no hosts."
fi
echo "  2. Em .env: DB_HOST=mysql DB_DATABASE=${DB_NAME} REDIS_HOST=redis (e credenciais root se usar MySQL compartilhado)"
echo "  3. cd $BASE/infra && docker compose up -d"
echo "  4. cd $PROJECT_PATH && docker compose build && docker compose up -d"
echo "  5. docker compose exec app composer install && php artisan key:generate && php artisan migrate"
