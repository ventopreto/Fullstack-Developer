SHELL = /bin/bash
.ONESHELL:
.DEFAULT_GOAL: help

help: ## Prints available commands
	@awk 'BEGIN {FS = ":.*##"; printf "Usage: make \033[36m<target>\033[0m\n"} /^[.a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-25s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) } ' $(MAKEFILE_LIST)

up: ## Start the service
	docker compose up -d

down: ## Stop the service
	docker compose down --remove-orphans

logs: ## View logs for all services
	@docker compose logs -f

tests: ## Run tests
	@docker compose run --rm web rspec

setup: ## Set up the API service
	@docker compose build
	@docker compose run --rm web bundle
	@docker compose run --rm web bin/rails db:create
	@docker compose run --rm web bin/rails db:migrate

bash: ## Open a bash shell in the API container
	@docker compose run --rm web bash

