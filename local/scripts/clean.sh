#!/bin/bash
# 인프라 완전 삭제 스크립트 (볼륨 포함)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

echo "🧹 로컬 인프라를 완전히 삭제합니다 (데이터 포함)..."
read -p "정말 삭제하시겠습니까? (y/N) " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    docker-compose down -v --remove-orphans
    docker-compose -f docker-compose.monitoring.yml down -v --remove-orphans 2>/dev/null || true
    docker-compose -f docker-compose.kafka.yml down -v --remove-orphans 2>/dev/null || true
    docker-compose -f docker-compose.graphdb.yml down -v --remove-orphans 2>/dev/null || true
    
    echo "✅ 인프라와 데이터가 삭제되었습니다!"
else
    echo "취소되었습니다."
fi

