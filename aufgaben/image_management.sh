#!/bin/bash
# Image-Management: Arbeite die Befehle durch

echo "=== 1. Images suchen ==="
docker search nginx --limit 5
# Was bedeuten die Spalten OFFICIAL und STARS?

echo ""
echo "=== 2. Image laden ==="
docker pull nginx:1.25
docker pull nginx:1.25-alpine
# Was ist der Unterschied zwischen den beiden Tags?

echo ""
echo "=== 3. Lokale Images anzeigen ==="
docker images
# Vergleiche die Größe von nginx:1.25 und nginx:1.25-alpine

echo ""
echo "=== 4. Image inspizieren ==="
docker inspect nginx:1.25 | head -50
# Welche Informationen findest du? (OS, Architektur, Layers)

echo ""
echo "=== 5. Image-History ==="
docker history nginx:1.25
# Was zeigt dieser Befehl? Was sind "Layers"?

echo ""
echo "=== 6. Images aufräumen ==="
# Unbenutzte Images entfernen:
docker image prune
# ALLE ungenutzten Images entfernen:
# docker image prune -a
