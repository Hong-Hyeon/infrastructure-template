#!/bin/bash
# 인프라 종료 스크립트

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

echo "🛑 로컬 인프라를 종료합니다..."

docker-compose down

# 모니터링도 종료 (실행 중이면)
docker-compose -f docker-compose.monitoring.yml down 2>/dev/null || true

echo "✅ 인프라가 종료되었습니다!"

