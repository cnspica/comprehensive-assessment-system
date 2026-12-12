#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if ! command -v docker >/dev/null 2>&1; then
  echo "错误：未检测到 Docker，请先安装 Docker Desktop 或 Docker Engine。" >&2
  exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "错误：当前 Docker 不支持 'docker compose'，请安装 Docker Compose v2。" >&2
  exit 1
fi

PORT="${PORT:-4173}"

echo "==> 构建并启动 安护评估（Comprehensive Assessment System）..."
docker compose up -d --build

if command -v curl >/dev/null 2>&1; then
  echo "==> 等待服务健康检查..."
  for _ in $(seq 1 30); do
    if curl -fsS "http://localhost:${PORT}/" >/dev/null 2>&1; then
      echo "==> 服务已就绪"
      break
    fi
    sleep 2
  done
fi

echo ""
echo "[OK] 部署完成"
echo "    访问地址: http://localhost:${PORT}"
echo ""
echo "常用命令:"
echo "    查看日志: docker compose logs -f"
echo "    停止服务: docker compose down"
echo "    更新部署: git pull && bash deploy.sh"
