#!/usr/bin/env bash
set -euo pipefail

TYPE="${1:-}"
NAME="${2:-}"

if [ -z "$TYPE" ] || [ -z "$NAME" ]; then
  echo "Uso: ./scripts/init-project.sh <template> <nome>"
  exit 1
fi

BASE_DIR="${HOME}/dev"

test -d "$BASE_DIR/templates/$TYPE" || { echo "Template não encontrado: $TYPE"; exit 1; }

mkdir -p "$BASE_DIR/projects/$NAME"
cp -R "$BASE_DIR/templates/$TYPE/." "$BASE_DIR/projects/$NAME/"

echo "Projeto criado em: $BASE_DIR/projects/$NAME"
