#!/bin/bash
# 인프라 시작 스크립트

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

echo "🚀 로컬 인프라를 시작합니다..."

# 기본 인프라 시작
docker-compose up -d

echo ""
echo "✅ 인프라가 시작되었습니다!"
echo ""
echo "📍 엔드포인트:"
echo "   - Redis:      localhost:6379"
echo "   - Kafka:      localhost:9092"
echo "   - Kafka UI:   http://localhost:8080"
echo "   - Zookeeper:  localhost:2181"
echo ""
echo "📋 로그 확인: docker-compose logs -f"
echo "📋 종료:      ./scripts/stop.sh"
echo ""
echo "💡 모니터링도 필요하면:"
echo "   docker-compose -f docker-compose.yml -f docker-compose.monitoring.yml up -d"

