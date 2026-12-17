

SONAR_HOST_URL ?= http://localhost:9000
SONAR_NETWORK ?= sonar-net
SONAR_TOKEN ?=


.PHONY: docker

docker:
	docker build -t grade-compass-backend:latest backend




.PHONY: coverage linting


coverage:
	mvn -f backend/pom.xml test
	mvn -f backend/pom.xml dependency:copy-dependencies -DoutputDirectory=target/dependency

linting: coverage
	docker run --rm \
		-e SONAR_HOST_URL="$(SONAR_HOST_URL)" \
		-e SONAR_TOKEN="$(SONAR_TOKEN)" \
		--network "$(SONAR_NETWORK)" \
		-v "$(PWD):/usr/src" \
		-u "$$(id -u):$$(id -g)" \
		sonarsource/sonar-scanner-cli



.PHONY: test clean

test:
	mvn --file backend/pom.xml test

clean:
	mvn --file backend/pom.xml clean






.PHONY: docker-clean

docker-clean:
	-docker rm -f notenkompass-backend notenkompass-backend-2
	docker compose -f backend/compose.yaml down
	-docker rmi grade-compass-backend:latest grade-compass-backend:2.0



docker-frontend:
	docker build -t frontend ./frontend


frontend/node_modules: frontend/package-lock.json
	cd frontend && npm ci

.PHONY: compile checkstyle pmd spotbugs eslint linting

compile:
	mvn -B -f backend/pom.xml compile

checkstyle:
	mvn -B -f backend/pom.xml checkstyle:check

pmd: compile
	mvn -B -f backend/pom.xml pmd:check

spotbugs: compile
	mvn -B -f backend/pom.xml spotbugs:check

eslint:
	cd frontend && npm run lint

linting: checkstyle pmd spotbugs eslint