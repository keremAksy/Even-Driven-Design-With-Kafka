#!/bin/bash
set -e

echo "Waiting for Kafka to be ready..."
cub kafka-ready -b kafka:9092 1 30

echo "Creating topics..."

kafka-topics --bootstrap-server kafka:9092 --create \
  --if-not-exists --topic order-created --partitions 3 --replication-factor 1

kafka-topics --bootstrap-server kafka:9092 --create \
  --if-not-exists --topic payment-processed --partitions 3 --replication-factor 1

kafka-topics --bootstrap-server kafka:9092 --create \
  --if-not-exists --topic payment-failed --partitions 3 --replication-factor 1

kafka-topics --bootstrap-server kafka:9092 --create \
  --if-not-exists --topic order-completed --partitions 3 --replication-factor 1

kafka-topics --bootstrap-server kafka:9092 --create \
  --if-not-exists --topic order-cancelled --partitions 3 --replication-factor 1

echo "Kafka topics created successfully"
