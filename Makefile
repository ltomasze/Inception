DC := docker compose -f srcs/docker-compose.yml -p inception
# := (immediate assignment when loading the makefile)
# := (przypisanie natychmiastowe podczas ładowania pliku makefile)
# docker (Docker CLI client)
# docker (klient wiersza poleceń Dockera)
# compose (Docker Compose v2 subcommand (manages multi‑container applications from a YAML file))
# podpolecenie Compose Dockera w wersji 2 (zarządza aplikacjami wielokontenerowymi na podstawie pliku YAML)
# -f srcs/docker-compose.yml (use the specified Compose file instead of the default docker-compose.yml)
# -f srcs/docker-compose.yml (użyj określonego pliku Compose zamiast domyślnego docker-compose.yml)
# -p inception (project name; prefixes container names, networks, volumes, etc. to avoid conflicts)
# -p inception (nazwa projektu; dodaje prefiksy do nazw kontenerów, sieci, woluminów itp., aby uniknąć konfliktów)

LOGIN ?= $(shell grep -E '^LOGIN=' srcs/.env 2>/dev/null | cut -d= -f2)
# LOGIN ?= ... (get LOGIN from srcs/.env; silent if file doesn't exist)
# LOGIN ?= ... (pobierz LOGIN z srcs/.env; bez komunikatów, jeśli plik nie istnieje)
# $(shell ...) (execute shell command and capture its output)
# $(shell ...) (wykonaj polecenie powłoki i przechwyć jego wynik)
# grep -E '^LOGIN=' srcs/.env (search for line starting with LOGIN= in srcs/.env)
# grep -E '^LOGIN=' srcs/.env (wyszukaj linię zaczynającą się od LOGIN= w srcs/.env)
# 2>/dev/null (suppress error messages if srcs/.env doesn't exist)
# 2>/dev/null (tłumienie komunikatów o błędach, jeśli srcs/.env nie istnieje)
# cut -d= -f2 (extract the value after '=')
# cut -d= -f2 (wyodrębnij wartość po '=')

DATA_DIR := /home/$(LOGIN)/data
WP_DIR := $(DATA_DIR)/wordpress
DB_DIR := $(DATA_DIR)/mariadb

.PHONY: all env-check dirs up down start stop status clean re
# .PHONY: (declare phony targets that are not files)
# .PHONY: (zadeklaruj cele fikcyjne, które nie są plikami, jeśli w katalogu istnieje plik np. down to i tak uruchomi komendę down, a nie uzna celu za zbudowany)

all: up
# all: up (default target to bring up the services)
# all: up (domyślny cel do uruchomienia usług)

env-check:
	@if [ ! -f srcs/.env ]; then echo "No file srcs/.env"; exit 1; fi
	@if [ -z "$(LOGIN)" ]; then echo "No LOGIN in srcs/.env"; exit 1; fi
	@if ! echo "$(LOGIN)" | grep -Eq '^[a-zA-Z0-9_-]+$$'; then echo "LOGIN forbidden signs"; exit 1; fi
	@if [ ! -d "/home/$(LOGIN)" ]; then echo "Directory /home/$(LOGIN) does not exist"; exit 1; fi
# @ (if ...) (silent conditional execution in makefile)
# @ (if ...) (ciche warunkowe wykonanie w makefile, który nie wypisze samej komendy tylko echo)
# [] (test conditions in shell)
# [] (testuj warunki w powłoce)
# -f srcs/.env (check if srcs/.env file exists)
# -f srcs/.env (sprawdź, czy istnieje plik srcs/.env)
# -z (check if string is empty)
# grep -Eq '^[a-zA-Z0-9_-]+$$' (validate LOGIN against allowed characters)
# grep -Eq '^[a-zA-Z0-9_-]+$$' (zwaliduj LOGIN pod kątem dozwolonych znaków)
# -E (extended regex) (-E (rozszerzone wyrażenia regularne))
# -q (quiet/silent mode) (-q (tryb cichy))
# ^ beginning of string (^ początek ciągu)
# [a-zA-Z0-9_-]+ (allowed characters (letters, digits, underscore, hyphen)) (dozwolone znaki (litery, cyfry, podkreślenie, myślnik))
# $ end of string ($ koniec ciągu) 
# -d "/home/$(LOGIN)" (check if /home/LOGIN directory exists)
# -d "/home/$(LOGIN)" (sprawdź, czy istnieje katalog /home/LOGIN)
# fi (exit 1) (exit with error code if any check fails)
# fi (exit 1) (wyjdź z kodem błędu, jeśli którykolwiek test nie powiedzie się)

dirs: env-check
	@mkdir -p $(WP_DIR) $(DB_DIR)

up: dirs
	$(DC) up -d --build
# up: dirs (bring up services after ensuring directories exist)
# up: dirs (uruchom usługi po upewnieniu się, że katalogi istnieją)
# $(DC) up -d --build (start services in detached mode, building images if necessary)
# $(DC) up -d --build (uruchom usługi w tle, tworząc kontenery i budując obrazy w razie potrzeby)

down:
	$(DC) down
# $(DC) down (stop and remove containers, networks, etc. created by up)
# $(DC) down (zatrzymaj i usuń kontenery, sieci itp. utworzone przez up)

start:
	$(DC) start
# $(DC) start (start existing stopped containers)
# $(DC) start (uruchom istniejące zatrzymane kontenery)

stop:
	$(DC) stop
# $(DC) stop (stop running containers)
# $(DC) stop (zatrzymaj działające kontenery)

status:
	$(DC) ps
# $(DC) ps (list status of containers)
# $(DC) ps (wyświetl status kontenerów)

clean: down
	@echo "Clean: only containers and network (data remains)"

re: clean up
# first clean (down and remove images), then up (rebuild and start services)