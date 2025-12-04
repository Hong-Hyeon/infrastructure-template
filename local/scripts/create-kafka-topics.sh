#!/bin/bash
# Kafka 토픽 생성 스크립트

set -e

KAFKA_CONTAINER="local-kafka"
BOOTSTRAP_SERVER="localhost:9092"

echo "📝 Kafka 토픽을 생성합니다..."

# 토픽 목록 (필요에 따라 추가)
TOPICS=(
    # User Service
    "user.user.created"
    "user.user.updated"
    "user.user.deleted"
    
    # Order Service
    "order.order.created"
    "order.order.confirmed"
    "order.order.cancelled"
    "order.order.status-changed"
    
    # Payment Service
    "payment.payment.completed"
    "payment.payment.failed"
    "payment.refund.completed"
    
    # Product Service
    "product.product.created"
    "product.product.updated"
    "product.stock.updated"
    
    # Inventory Service
    "inventory.stock.reserved"
    "inventory.stock.released"
)

for TOPIC in "${TOPICS[@]}"; do
    echo "Creating topic: $TOPIC"
    docker exec $KAFKA_CONTAINER kafka-topics \
        --bootstrap-server $BOOTSTRAP_SERVER \
        --create \
        --if-not-exists \
        --topic "$TOPIC" \
        --partitions 3 \
        --replication-factor 1 \
    || true
done

echo ""
echo "✅ 토픽 생성 완료!"
echo ""
echo "📋 생성된 토픽 목록:"
docker exec $KAFKA_CONTAINER kafka-topics \
    --bootstrap-server $BOOTSTRAP_SERVER \
    --list

