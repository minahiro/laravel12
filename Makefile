SHELL := /bin/bash

PUID ?= $(shell id -u)
PGID ?= $(shell id -g)

export PUID
export PGID

DOCKER_COMPOSE := docker compose

.PHONY: build up down sh bash logs fresh artisan tinker composer npm

build:
	$(DOCKER_COMPOSE) build --no-cache

up:
	$(DOCKER_COMPOSE) up -d --build

stop:
	$(DOCKER_COMPOSE) stop

down:
	$(DOCKER_COMPOSE) down --remove-orphans

logs:
	$(DOCKER_COMPOSE) logs -f | cat

sh:
	$(DOCKER_COMPOSE) exec app sh

bash:
	$(DOCKER_COMPOSE) exec app bash || $(DOCKER_COMPOSE) exec app sh

artisan:
	$(DOCKER_COMPOSE) exec app php artisan $(cmd)

composer:
	$(DOCKER_COMPOSE) exec app composer $(cmd)

npm:
	$(DOCKER_COMPOSE) exec app pnpm $(cmd)

fresh:
	$(DOCKER_COMPOSE) down --remove-orphans
	$(DOCKER_COMPOSE) build --pull --no-cache
	$(DOCKER_COMPOSE) up -d 