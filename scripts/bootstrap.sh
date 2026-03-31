sl
#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="${1:-$HOME/dev}"

echo "[1/5] Garantindo estrutura base em: $BASE_DIR"
mkdir -p "$BASE_DIR"/{.ai,infra,templates,projects,scripts}

echo "[2/5] Verificando docker"
command -v docker >/dev/null 2>&1 || { echo "Docker não encontrado"; exit 1; }
docker info >/dev/null 2>&1 || { echo "Docker não está rodando"; exit 1; }

echo "[3/5] Garantindo network dev-network"
docker network inspect dev-network >/dev/null 2>&1 || docker network create dev-network

echo "[4/5] Validando just"
if ! command -v just >/dev/null 2>&1; then
  echo "Aviso: just não encontrado. Instale antes de usar o fluxo principal."
fi

echo "[5/5] Bootstrap concluído"
echo "Próximos passos:"
echo "  cd $BASE_DIR"
echo "  just infra-up"
echo "  just use siopi-facil"
echo "  just open"
