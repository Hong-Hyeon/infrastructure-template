#!/bin/bash
# 인프라 시작 스크립트

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

usage() {
  cat <<'EOF'
🚀 로컬 인프라 시작 스크립트 (옵션 기반)

사용법:
  ./scripts/start.sh [옵션...]

옵션:
  base          기본 인프라만 (Redis + Postgres) [기본값]
  kafka         Kafka 스택 추가 (Zookeeper + Kafka + Kafka UI)
  graphdb       GraphDB 스택 추가
  monitoring    모니터링 스택 추가 (Prometheus + Grafana + Jaeger)
  all           kafka + graphdb + monitoring
  -h, --help    도움말

예시:
  ./scripts/start.sh
  ./scripts/start.sh kafka
  ./scripts/start.sh graphdb monitoring
  ./scripts/start.sh all
EOF
}

STACKS=()

if [[ $# -eq 0 ]]; then
  STACKS=("base")
else
  for arg in "$@"; do
    case "$arg" in
      base|kafka|graphdb|monitoring)
        STACKS+=("$arg")
        ;;
      all)
        STACKS+=("kafka" "graphdb" "monitoring")
        ;;
      -h|--help)
        usage
        exit 0
        ;;
      *)
        echo "❌ 알 수 없는 옵션: $arg"
        echo ""
        usage
        exit 1
        ;;
    esac
  done
fi

# 중복 제거
UNIQ_STACKS=()
for s in "${STACKS[@]}"; do
  if [[ ! " ${UNIQ_STACKS[*]} " =~ " ${s} " ]]; then
    UNIQ_STACKS+=("$s")
  fi
done

# base는 항상 포함 (옵션으로 kafka/graphdb/monitoring만 들어와도 base를 같이 띄움)
if [[ ! " ${UNIQ_STACKS[*]} " =~ " base " ]]; then
  UNIQ_STACKS=("base" "${UNIQ_STACKS[@]}")
fi

COMPOSE_ARGS=(-f docker-compose.yml)
for s in "${UNIQ_STACKS[@]}"; do
  case "$s" in
    base) ;;
    kafka) COMPOSE_ARGS+=(-f docker-compose.kafka.yml) ;;
    graphdb) COMPOSE_ARGS+=(-f docker-compose.graphdb.yml) ;;
    monitoring) COMPOSE_ARGS+=(-f docker-compose.monitoring.yml) ;;
  esac
done

echo "🚀 로컬 인프라를 시작합니다..."
echo "✅ 선택된 스택: ${UNIQ_STACKS[*]}"
echo ""

docker-compose "${COMPOSE_ARGS[@]}" up -d

echo ""
echo "✅ 인프라가 시작되었습니다!"
echo ""
echo "📍 엔드포인트:"
echo "   - Redis:      localhost:6379"
echo "   - Postgres:   localhost:5432 (user=local password=local db=local)"

if [[ " ${UNIQ_STACKS[*]} " =~ " kafka " ]]; then
  echo "   - Kafka:      localhost:9092"
  echo "   - Kafka UI:   http://localhost:8080"
  echo "   - Zookeeper:  localhost:2181"
fi

if [[ " ${UNIQ_STACKS[*]} " =~ " graphdb " ]]; then
  echo "   - GraphDB:    http://localhost:7200"
fi

if [[ " ${UNIQ_STACKS[*]} " =~ " monitoring " ]]; then
  echo "   - Grafana:    http://localhost:3000 (admin/admin)"
  echo "   - Prometheus: http://localhost:9090"
  echo "   - Jaeger:     http://localhost:16686"
fi

echo ""
echo "📋 로그 확인: docker-compose ${COMPOSE_ARGS[*]} logs -f"
echo "📋 종료:      ./scripts/stop.sh"
echo ""
