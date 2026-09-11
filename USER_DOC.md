# USER_DOC — Inception User Documentation

## 1. Services provided by the stack

This Inception stack provides a containerized web platform with:

- **NGINX**: secure web entry point (HTTPS/TLS)
- **WordPress (PHP-FPM)**: website/CMS service
- **MariaDB**: relational database backend

Services communicate through an internal Docker network and store persistent data in Docker volumes.

---

## 2. Start and stop the project

From the repository root:

```bash
make
```
or:
```bash
make up
```

Start containers:
```bash
make start
```

Stop containers:
```bash
make stop
```

Remove containers:
```bash
make down
```

Restart services:

```bash
make re
```


---

## 3. Access website and administration panel

After startup:

- Public website: `https://mmouis.42.fr/`
- Admin panel: `https://mmouis.42.fr//wp-admin`

If a custom local domain is used, ensure it is mapped correctly in your host resolver configuration.

---

## 4. Locate and manage credentials

Credentials are usually defined via:

- Environment variables (`.env`)
- Secret files mounted into containers

Typical credentials include:

- MariaDB database name/user/password
- WordPress admin username/password/email

### Important rules

- Do **not** commit secret files or real passwords to Git.
- Rotate compromised credentials immediately.
- Keep development and production credentials separate.

---

## 5. Check services are running correctly

### Check container status

```bash
docker compose ps
```
(or `docker-compose ps` depending on your setup)

Expected: all required services show as **Up**.

### Inspect logs

```bash
docker compose logs -f
```

Or per-service:

```bash
docker compose logs -f nginx
docker compose logs -f wordpress
docker compose logs -f mariadb
```

### Functional checks

- Open the HTTPS URL in a browser.
- Confirm WordPress front page loads.
- Open `/wp-admin` and verify login works.
- Verify content changes persist after container restart (volume persistence check).

---

## 6. Basic maintenance

### Rebuild after config changes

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

### remove containers 

```bash
make down
```

### Full reset (destructive, if supported by Makefile)

```bash
make fclean
```

This may remove volumes and delete persisted data. Use with caution.

---

## 7. Troubleshooting quick list

- **Port already in use**: free the conflicting host port or adjust compose mapping.
- **TLS/certificate issues**: verify cert/key paths and NGINX config.
- **Database connection error**: confirm DB credentials match WordPress config.
- **Service not reachable**: verify container is Up, network is attached, and NGINX upstream config is correct.
