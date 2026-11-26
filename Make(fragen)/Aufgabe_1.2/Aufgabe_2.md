**Q: Ein Makefile enthält einen Vorgang, welcher ausschliesslich die installierte Version der Software make ausgibt. Das Target wird version genannt**

**Q1: Was würde passieren, wenn ein File mit dem Namen version erstellt würde?**

A1: Make überspringt es, weil ein Target bereits vorhanden ist (Versio)

**Q2: Wie kann sichergestellt werden, dass der Vorgang version zuverlässig ausgeführt wird? Erstelle das entsprechende Makefile.**

A2: Man benutzt PHONY.