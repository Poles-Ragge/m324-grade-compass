.PHONY: all build compile run clean

IMAGE_NAME = cpp-docker

all: build

build: compile
	docker build -t cpp-docker .
	rm -f a.out

compile:
	g++ main.cpp -o a.out

run:
	docker run --rm cpp-docker

clean:
	docker rmi cpp-docker

