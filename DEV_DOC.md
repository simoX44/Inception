# DEV_DOC — Inception Developer Documentation

## 1. Environment setup from scratch

### 1.1 Prerequisites

Install:

- Docker Engine
- Docker Compose plugin
- GNU Make
- Git

Check tools:

```bash
docker --version
docker compose version
make --version
git --version
```

### 1.2 Clone the repository

```bash
cd Inception
```

### 1.3 Project variables used by Makefile

From your `Makefile`:

- `COMPOSE_FILE = srcs/docker-compose.yml`
- `DATA_PATH = /home/mmouis/data`

The stack creates host directories:

- `/home/mmouis/data/mariadb`
- `/home/mmouis/data/wordpress`

These are prepared automatically by the `prepare` target.

---

## 2. Build and launch (actual Makefile behavior)

## 2.1 Default command

```bash
make
```

`make` runs target `all`, which does:

1. `prepare`
2. `up`

### 2.2 What `prepare` does

```bash
mkdir -p /home/mmouis/data/mariadb
mkdir -p /home/mmouis/data/wordpress
```

### 2.3 What `up` does (build + run)

```bash
docker compose -f srcs/docker-compose.yml up -d --build
```

So **build and run happen together** in your project with `up` (and therefore with `make`).

---

## 3. Makefile commands you actually use

### Start (with build)

```bash
make
```
or:
```bash
make up
```

### Start containers
```bash
make start
```

### Stop containers
```bash
make stop
```

### Remove containers

```bash
make down
```
Runs:
```bash
docker compose -f srcs/docker-compose.yml down
```

### make down + remove volumes/orphans

```bash
make clean
```
Runs:
```bash
docker compose -f srcs/docker-compose.yml down -v --remove-orphans
```

### Full cleanup (destructive)

```bash
make fclean
```

This performs:

1. `make clean`
2. `docker volume rm srcs_db_data srcs_wp_data` (ignore errors)
3. `sudo rm -rf /home/mmouis/data`
4. `docker system prune -a --volumes -f`

### Rebuild from zero

```bash
make re
```

`re` runs `fclean` then `all`.

---

## 4. Direct Docker Compose equivalents

Your Makefile wraps these commands:

- Up/build:
  ```bash
  docker compose -f srcs/docker-compose.yml up -d --build
  ```
- Down:
  ```bash
  docker compose -f srcs/docker-compose.yml down
  ```
- Down + volumes + orphans:
  ```bash
  docker compose -f srcs/docker-compose.yml down -v --remove-orphans
  ```

---

## 5. Check services and logs

### Running containers

```bash
docker compose -f srcs/docker-compose.yml ps
```

### Logs

```bash
docker compose -f srcs/docker-compose.yml logs -f
```

Single service:

```bash
docker compose -f srcs/docker-compose.yml logs -f nginx
docker compose -f srcs/docker-compose.yml logs -f wordpress
docker compose -f srcs/docker-compose.yml logs -f mariadb
```

---

## 6. Data persistence and storage

Persistent data is stored on host path:

- `/home/mmouis/data/mariadb`
- `/home/mmouis/data/wordpress`

And through Docker volumes (notably removed in `fclean`):

- `srcs_db_data`
- `srcs_wp_data`

Data survives container restarts unless you run `clean`/`fclean` steps that remove volumes/data.

---

## 7. Important caution

`make fclean` is **destructive**:

- Deletes Docker volumes
- Deletes `/home/mmouis/data`
- Prunes Docker images/volumes system-wide

Use only when you intentionally want a full reset.

---

## 8. Recommended day-to-day workflow

1. Start stack (build included):
   ```bash
   make
   ```
2. Verify:
   ```bash
   docker compose -f srcs/docker-compose.yml ps
   ```
3. Work / test.
4. Stop:
   ```bash
   make down
   ```
5. If you need full reset:
   ```bash
   make re
   ```
