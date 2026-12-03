.DEFAULT_GOAL := help
.PHONY: help dev down logs test

##@ General

help: ## Show this help message
	@awk 'BEGIN {FS = ":.*##[[:space:]]*"; printf "Usage:\n  make \033[36m<target>\033[0m\n"} /^[a-zA-Z0-9_-]+:.*##/ { printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) }' $(MAKEFILE_LIST)

##@ Development

dev: ## Start the app on an emulator (Docker on Linux, native emulator/simulator on macOS)
	@./scripts/dev.sh

down: ## Stop Docker Compose emulator and Flutter containers
	docker compose down

logs: ## Follow flutter-run container logs
	docker compose logs -f flutter-run

test: ## Run Flutter unit and widget tests
	flutter test
