# D-02: Installation und erste Schritte

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new?quickstart=1)

## NovaTech-Szenario
Tom Richter hat den Auftrag, Docker auf dem Entwicklungsserver einzurichten. Die Entwicklerin Nina soll erste Container für die NovaTech-Microservices testen. Jira-Ticket DEV-112: "Docker-Umgebung für Entwicklerteam aufsetzen."

## Lernziele
- Docker-Images suchen und verstehen (Docker Hub)
- Container starten, stoppen, löschen
- Port-Mapping und Umgebungsvariablen nutzen
- Mehrere Container parallel betreiben

## 🚀 Schnellstart mit GitHub Codespaces

> **Keine lokale Installation nötig!** Docker ist in diesem Codespace bereits verfügbar.

1. Klicke oben auf **"Open in GitHub Codespaces"**
2. Warte, bis die Umgebung geladen ist (ca. 1–2 Minuten)
3. Teste: `docker --version` und `docker compose version`
4. Los geht's!

### Was ist vorinstalliert?
- Docker Engine + Docker Compose v2
- VS Code Docker Extension
- Port-Forwarding für Ports 8080, 8081, 3000

## Aufgaben

### Aufgabe 1: Image-Management
Arbeite die Befehle in `aufgaben/image_management.sh` durch. Lerne, wie man Images sucht, pullt, inspiziert und aufräumt.

### Aufgabe 2: Multi-Container-Betrieb
Folge den Anweisungen in `aufgaben/multi_container.sh`. Starte mehrere Container und beobachte deren Zusammenspiel.

## Lösung
Die Musterlösungen findest du im Ordner `loesung/`.
