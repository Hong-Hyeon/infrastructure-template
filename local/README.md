# Local Infrastructure

로컬 개발용 공유 인프라입니다.

## 📦 포함된 서비스

| 서비스 | 포트 | 설명 |
|--------|------|------|
| Redis | 6379 | 캐시, 세션 |
| PostgreSQL | 5432 | RDB (로컬 개발용 기본 DB) |

### 데이터 파이프라인/이벤트 스트리밍 (선택)

| 서비스 | 포트 | 설명 |
|--------|------|------|
| Kafka | 9092 | 메시지 브로커 |
| Zookeeper | 2181 | Kafka 의존성 |
| Kafka UI | 8080 | Kafka 관리 UI |

### GraphDB (선택)

| 서비스 | 포트 | 설명 |
|--------|------|------|
| GraphDB | 7200 | RDF Graph Database (SPARQL) |

### 모니터링 (선택)

| 서비스 | 포트 | 설명 |
|--------|------|------|
| Prometheus | 9090 | 메트릭 수집 |
| Grafana | 3000 | 대시보드 (admin/admin) |
| Jaeger | 16686 | 분산 트레이싱 |

## 🚀 사용법

### 1. 인프라 시작

```bash
cd infrastructure/local

# 기본(Base)만: Redis + PostgreSQL
./scripts/start.sh
# 또는
./scripts/start.sh base
```

### 2. 용도별 스택 포함 시작 (선택)

```bash
# Kafka 스택
./scripts/start.sh kafka

# GraphDB 스택
./scripts/start.sh graphdb

# 모니터링 스택
./scripts/start.sh monitoring

# 여러 스택 조합
./scripts/start.sh kafka graphdb

# 전체(= kafka + graphdb + monitoring)
./scripts/start.sh all
```

### 2-1. (참고) docker-compose로 직접 올리기

```bash
# 기본만
docker-compose up -d

# 기본 + Kafka
docker-compose -f docker-compose.yml -f docker-compose.kafka.yml up -d

# 기본 + GraphDB
docker-compose -f docker-compose.yml -f docker-compose.graphdb.yml up -d

# 기본 + 모니터링
docker-compose -f docker-compose.yml -f docker-compose.monitoring.yml up -d

# 기본 + 모니터링 + Kafka + GraphDB
docker-compose -f docker-compose.yml -f docker-compose.monitoring.yml -f docker-compose.kafka.yml -f docker-compose.graphdb.yml up -d
```

### 3. Kafka 토픽 생성 (선택)

```bash
./scripts/create-kafka-topics.sh
```

### 4. 서비스 실행

인프라가 실행된 상태에서 각 서비스를 실행합니다:

```bash
# 다른 터미널에서
cd services/order-service
docker-compose up -d
```

### 5. 종료

```bash
./scripts/stop.sh

# 데이터까지 삭제하려면
./scripts/clean.sh
```

## 🌐 접속 URL

- **Kafka UI**: http://localhost:8080
- **Grafana**: http://localhost:3000 (admin/admin)
- **Prometheus**: http://localhost:9090
- **Jaeger**: http://localhost:16686
- **GraphDB**: http://localhost:7200

## 🔧 서비스에서 연결

각 서비스의 `.env`에서:

```bash
# Redis
REDIS_URL=redis://localhost:6379/0

# Kafka (로컬에서 직접 실행 시)
KAFKA_BOOTSTRAP_SERVERS=localhost:9092

# Kafka (Docker에서 실행 시)
KAFKA_BOOTSTRAP_SERVERS=kafka:29092
```

## 📁 구조

```
infrastructure/local/
├── docker-compose.yml              # 기본 인프라
├── docker-compose.kafka.yml        # Kafka 스택 (선택)
├── docker-compose.monitoring.yml   # 모니터링 (선택)
├── docker-compose.graphdb.yml      # GraphDB (선택)
├── config/
│   └── prometheus.yml              # Prometheus 설정
├── scripts/
│   ├── start.sh                    # 시작
│   ├── stop.sh                     # 종료
│   ├── clean.sh                    # 완전 삭제
│   └── create-kafka-topics.sh      # 토픽 생성
└── README.md
```

## ⚠️ 주의사항

- 이 인프라는 **로컬 개발 전용**입니다
- 프로덕션에서는 AWS MSK, RDS, ElastiCache를 사용하세요
- 데이터는 Docker 볼륨에 저장됩니다 (clean.sh로 삭제 가능)

