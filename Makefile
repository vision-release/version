APP := version
GOCACHE := $(CURDIR)/.cache/go-build
PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin

.PHONY: build test integration-test fmt uninstall

build:
	GOCACHE=$(GOCACHE) go -C src build -o ../bin/$(APP) .

test:
	GOCACHE=$(GOCACHE) go -C src test ./...

integration-test:
	./scripts/integration_test.sh

fmt:
	GOCACHE=$(GOCACHE) go -C src fmt ./...

uninstall:
	@if [ -e "$(BINDIR)/$(APP)" ] || [ -L "$(BINDIR)/$(APP)" ]; then \
		rm -f "$(BINDIR)/$(APP)" && echo "removed $(BINDIR)/$(APP)"; \
	else \
		echo "$(BINDIR)/$(APP) is not installed"; \
	fi
