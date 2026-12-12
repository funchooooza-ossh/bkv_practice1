SHELL := /bin/bash

ROOT            := $(CURDIR)
GPROLOG_PREFIX  := $(ROOT)/assets/gprolog/install
GPLC            := $(GPROLOG_PREFIX)/bin/gplc

export PATH := $(GPROLOG_PREFIX)/bin:$(PATH)

TARGET          := bin/task1
SRCS            := src/family.pl src/kinship.pl src/main.pl

.PHONY: all build-gprolog fetch-data compile run test audit clean distclean

all: build-gprolog fetch-data compile

build-gprolog:
	bash scripts/build_gprolog.sh

fetch-data:
	bash scripts/fetch_data.sh

compile: build-gprolog $(TARGET)

$(TARGET): $(SRCS)
	mkdir -p bin
	$(GPLC) -o $@ $(SRCS)

run: all
	./$(TARGET)

test: all
	diff -u tests/expected.txt <(./$(TARGET))

audit: compile
	mkdir -p bin
	$(GPLC) -o bin/audit tests/audit.pl src/family.pl src/kinship.pl
	./bin/audit

clean:
	rm -rf bin

distclean: clean
	rm -rf assets
