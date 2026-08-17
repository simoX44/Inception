NAME = inception

COMPOSE_FILE = srcs/docker-compose.yml
DATA_PATH = /home/mmouis/data

all: prepare up

prepare:
	@mkdir -p $(DATA_PATH)/mariadb
	@mkdir -p $(DATA_PATH)/wordpress

up:
	docker compose -f $(COMPOSE_FILE) up -d --build

down:
	docker compose -f $(COMPOSE_FILE) down

clean: down
	@echo "Stopping containers and removing volumes..."
	docker compose -f $(COMPOSE_FILE) down -v --remove-orphans

fclean: clean
	@echo "Cleaning up host volume directories and docker volume registry..."
	@docker volume rm srcs_db_data srcs_wp_data 2>/dev/null || true
	@sudo rm -rf $(DATA_PATH)
	@docker system prune -a --volumes -f

re: fclean all

.PHONY: all prepare up down clean fclean re





# NAME = inception
#
# COMPOSE_FILE = srcs/docker-compose.yml
# DATA_PATH = /home/mmouis/data
#
# all: prepare up
#
# prepare:
# 	@mkdir -p $(DATA_PATH)/mariadb
# 	@mkdir -p $(DATA_PATH)/wordpress
#
# up:
# 	docker compose -f $(COMPOSE_FILE) up -d --build
#
# down:
# 	docker compose -f $(COMPOSE_FILE) down
#
# clean: down
# 	@echo "Stopping containers and removing volumes..."
# 	docker compose -f $(COMPOSE_FILE) down -v --remove-orphans
#
# fclean: clean
# 	@echo "Cleaning up host volume directories and docker system..."
# 	sudo rm -rf $(DATA_PATH)
# 	docker system prune -a --volumes -f
#
# re: fclean all
#
# .PHONY: all prepare up down clean fclean re
