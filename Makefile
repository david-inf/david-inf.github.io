export HOST_UID := $(shell id -u)
export HOST_GID := $(shell id -g)

COMPOSE := docker compose

.PHONY: help dev down build clean

help: ## Show the available commands
	@grep -E '^[a-z-]+:.*##' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  make %-8s %s\n", $$1, $$2}'

dev: themes/PaperMod/theme.toml ## Serve with live reload on http://localhost:1313 (PORT=... to change)
	$(COMPOSE) up dev

down: ## Stop and remove the dev container
	$(COMPOSE) down

build: themes/PaperMod/theme.toml ## Production build into public/
	$(COMPOSE) run --rm -T build --gc --minify --cleanDestinationDir $(HUGO_ARGS)

clean: ## Delete generated files
	rm -rf public resources .hugo_build.lock

themes/PaperMod/theme.toml:
	git submodule update --init --recursive
