*This project has been created as part of the 42 curriculum by mmouis.*

# Inception

## Description

**Inception** is a system administration and container orchestration project from the 42 curriculum.  
Its goal is to build and run a small, secure infrastructure using **Docker** and **Docker Compose**.

This repository provides a multi-service stack typically including:

- **NGINX** with TLS (entry point / reverse proxy)
- **WordPress** (PHP-FPM)
- **MariaDB** (database)
- Persistent storage using Docker volumes
- Isolated service communication through Docker networks

The project emphasizes reproducibility, isolation, security basics, and service separation.

---

## Project Description (Docker choices and architecture)

The project is designed around independent containers, each with a single responsibility.  
Main design choices generally include:

- One container per core service (NGINX, WordPress, MariaDB)
- Custom Docker images built from Dockerfiles
- `.env` + secrets-driven configuration
- Volumes for persistent data (database + website files)
- A dedicated Docker network for inter-service communication
- Makefile commands as the standard operator interface

### Sources included in the project

Typical source folders/files in this repository:

- `srcs/` (or equivalent): Docker Compose file, service definitions, configuration
- `requirements/` (or equivalent): service-specific Dockerfiles and configs
- `Makefile`: build/up/down/clean helpers
- Environment template or runtime env files (`.env`-style)
- Secret files (excluded from Git) for sensitive values

---

## Required Comparisons

### 1) Virtual Machines vs Docker

- **Virtual Machines (VMs)** virtualize full operating systems, include their own kernel abstraction layer, and are heavier in CPU/RAM/storage.
- **Docker containers** share the host kernel and isolate processes at OS level, making them lighter and faster to start.
- For Inception, Docker is preferred for fast iteration, reproducible builds, and simpler service packaging.

### 2) Secrets vs Environment Variables

- **Environment variables** are convenient for non-sensitive configuration but can be exposed in logs, process listings, or inspect output.
- **Docker secrets** are intended for sensitive data (passwords, keys), mounted at runtime with tighter access boundaries.
- Best practice in this project: store sensitive credentials as secrets or in excluded files, and keep only safe config in env vars.

### 3) Docker Network vs Host Network

- **Docker bridge/custom networks** provide scoped isolation and service discovery by container name.
- **Host network mode** removes network namespace isolation and directly exposes container networking through the host stack.
- Inception architecture generally favors Docker networks for better separation and safer defaults.

### 4) Docker Volumes vs Bind Mounts

- **Docker volumes** are managed by Docker, portable across compose workflows, and ideal for persistent service data.
- **Bind mounts** map host paths directly; useful in development but more coupled to host structure/permissions.
- Inception commonly uses volumes for DB/WordPress persistence and controlled lifecycle management.

---

## Instructions

> Use your repository’s actual targets if they differ; below is the standard workflow for Inception-style projects.

### Prerequisites

- Docker Engine installed
- Docker Compose plugin installed
- GNU Make installed
- Proper host configuration if required (example: local domain mapping)

### Setup

1. Clone repository:
   ```bash
   cd Inception
   ```

2. Prepare environment/secrets:
   - Create/update `.env` if your project uses one.
   - Create required secret files (DB credentials, WP admin credentials, etc.).
   - Ensure secrets are **not committed** (use `.gitignore`).

3. Build and start:
   ```bash
   make
   ```
   or:
   ```bash
   make up
   ```

### Common commands

```bash
make build      # build/rebuild images
make up         # start services
make down       # stop services
make re         # restart stack
make clean      # cleanup containers/images (project-defined)
make fclean     # full cleanup including volumes (project-defined)
```

### Access

- Website: `https://mmouis.42.fr/`
- Admin panel (WordPress): `https://mmouis.42.fr/wp-admin`

---

## Resources

Classic references related to this topic:

- Docker documentation: https://docs.docker.com/
- Docker Compose documentation: https://docs.docker.com/compose/
- Docker networking: https://docs.docker.com/network/
- Docker volumes: https://docs.docker.com/storage/volumes/
- Docker secrets: https://docs.docker.com/engine/swarm/secrets/
- NGINX docs: https://nginx.org/en/docs/
- MariaDB docs: https://mariadb.com/kb/en/documentation/
- WordPress docs: https://wordpress.org/documentation/

### AI usage disclosure

AI tools were used to support:

- Documentation drafting and structuring (`README.md`, `USER_DOC.md`, `DEV_DOC.md`)
- Wording clarity and formatting improvements in English
- Comparative explanations (VM vs Docker, secrets vs env vars, network modes, storage choices)

AI was **not** used to replace manual validation of infrastructure behavior.  
All operational commands, configuration choices, and runtime verification remain the developer’s responsibility.

---

## Additional Notes

For detailed operation and maintenance:

- See `USER_DOC.md` for end-user/admin operations
- See `DEV_DOC.md` for developer setup and lifecycle commands
