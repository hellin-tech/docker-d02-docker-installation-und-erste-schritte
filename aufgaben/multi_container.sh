#!/bin/bash
# Mehrere Container gleichzeitig verwalten

echo "=== NovaTech Dev-Umgebung starten ==="

# Webserver
docker run -d --name novatech-web -p 8080:80 nginx:1.25-alpine

# Datenbank
docker run -d --name novatech-db \
  -e POSTGRES_DB=novatech \
  -e POSTGRES_USER=novatech \
  -e POSTGRES_PASSWORD=dev-password \
  -p 5432:5432 \
  postgres:16-alpine

# Redis Cache
docker run -d --name novatech-cache -p 6379:6379 redis:7-alpine

echo ""
echo "=== Status prüfen ==="
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"

echo ""
echo "=== Fragen ==="
echo "1. Wie viel Memory verbrauchen die drei Container zusammen?"
echo "   Tipp: docker stats --no-stream"
echo ""
echo "2. Kannst du dich mit der Datenbank verbinden?"
echo "   Tipp: docker exec -it novatech-db psql -U novatech -d novatech"
echo ""
echo "3. Wie stoppst und löschst du alle drei Container?"

echo ""
echo "=== Aufräumen ==="
echo "docker rm -f novatech-web novatech-db novatech-cache"
