# Hier erstellt ihr alle Befehle damit die komplette Entwicklungsumgebung, installiert und gestartet werden kann
# Die einzelnen Schrite um die Anwedungen zu starten findet ihr im README.md

.PHONY: first clean

first:
	cd backend && .\mvnw.cmd test

clean:
	cd backend && .\mvnw.cmd clean