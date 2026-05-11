# D-02 Musterlösungen

## Aufgabe 1: docker version
- **Client**: Das CLI-Tool auf deinem Rechner, das Befehle an den Docker Daemon sendet.
- **Server (Docker Engine)**: Der Hintergrundprozess (Daemon), der Container tatsächlich erstellt und verwaltet. Client und Server kommunizieren über eine REST-API (Unix-Socket oder TCP).

## Aufgabe 2: Image-Größen
- `nginx:1.25` basiert auf Debian → ca. 140 MB
- `nginx:1.25-alpine` basiert auf Alpine Linux → ca. 40 MB
- Alpine-Images sind kleiner, weil Alpine ein minimales Linux mit musl statt glibc verwendet.

## Aufgabe 3: API-Server
Der `curl`-Befehl sollte zurückgeben:
```json
{"status":"ok","version":"1.0.0","env":"development"}
```
Die Umgebungsvariablen (`API_VERSION`, `NODE_ENV`) werden über `-e` an den Container übergeben und sind dort als `process.env.*` verfügbar.

## Aufgabe 4: Multi-Container
1. `docker stats --no-stream` zeigt CPU und Memory pro Container.
2. `docker exec -it novatech-db psql -U novatech -d novatech` → `\dt` zeigt (leere) Tabellen.
3. `docker rm -f novatech-web novatech-db novatech-cache`
