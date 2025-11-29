DC := docker compose -f srcs/docker-compose.yml
# := (immediate assignment when loading the makefile)
# := (przypisanie natychmiastowe podczas ładowania pliku makefile)
# docker (Docker CLI client)
# docker (klient wiersza poleceń Dockera)
# compose (Docker Compose v2 subcommand (manages multi‑container applications from a YAML file))
# podpolecenie Compose Dockera w wersji 2 (zarządza aplikacjami wielokontenerowymi na podstawie pliku YAML)
# -f srcs/docker-compose.yml (use the specified Compose file instead of the default docker-compose.yml)
# -f srcs/docker-compose.yml (użyj określonego pliku Compose zamiast domyślnego docker-compose.yml)

SSL_DIR = srcs/requirements/nginx/ssl
CERT_FILE = $(SSL_DIR)/inception.crt
KEY_FILE = $(SSL_DIR)/inception.key

up: $(CERT_FILE)
	mkdir -p /home/$(USER)/data/wordpress /home/$(USER)/data/mariadb 
# -p parent directories as needed (no error if existing)
# -p katalogi nadrzędne w razie potrzeby (brak błędu, jeśli istnieją)
	$(DC) up -d --build
# up (create and start containers)
# -d (detached mode: run containers in the background)
# --build (build images before starting containers)

$(CERT_FILE):
	@echo "Creating SSL certificate and key..."
	@mkdir -p $(SSL_DIR)
	@openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
		-keyout $(KEY_FILE) \
		-out $(CERT_FILE) \
		-subj "/C=PL/ST=Mazovia/L=Warsaw/O=42/OU=ltomasze/CN=ltomasze.42.fr"

down:
	$(DC) down
clean:
	$(DC) down -v --rmi local
# -v (remove named volumes declared in the `volumes` section of the Compose file and anonymous volumes attached to containers)
# -V (usuniećie powiązanych wolumenów zadeklarowanych w sekcji `volumes` pliku Compose)
# --rmi all (remove all images used by any service)
	sudo rm -rf /home/${USER}/data/mariadb /home/${USER}/data/wordpress
	rm -rf $(SSL_DIR)
# -rf (force removal of files and directories recursively)
# -rf (wymuszone usunięcie plików i katalogów rekursywnie)
all: up
.PHONY: up down clean all