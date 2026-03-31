#!/usr/bin/env bash
set -euo pipefail

PROJECT="${1:-}"
BASE_DIR="${HOME}/dev"

if [ -z "$PROJECT" ]; then
  echo "Uso: ./scripts/use-project.sh <nome-do-projeto>"
  exit 1
fi

test -d "$BASE_DIR/projects/$PROJECT" || { echo "Projeto não encontrado: $PROJECT"; exit 1; }

echo "CURRENT_PROJECT=$PROJECT" > "$BASE_DIR/.env.dev"
echo "CURRENT_PATH=$BASE_DIR/projects/$PROJECT" >> "$BASE_DIR/.env.dev"

echo "Projeto atual definido: $PROJECT"
