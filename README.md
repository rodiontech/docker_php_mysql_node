
# Docker PHP + MySQL + Node.js / Laravel / Vue3 stack

A ready-to-use Docker setup for PHP (Laravel/Symfony/...) projects with PHP, MySQL, Node.js, and Vue 3.
Includes preconfigured containers for backend, database, frontend build, and Nginx, designed for local development and easy project setup.

# Docker

```bash
docker compose build --no-cache
docker compose up
```


# Mysql configuration notice:
The docker-compose.yaml file contains default MySQL credentials.
You should replace hardcoded values (MYSQL_DATABASE, MYSQL_USER, MYSQL_PASSWORD, etc.) with environment variables (e.g., ${MYSQL_DATABASE}) from your .env file.
Hardcoding credentials directly in docker-compose.yaml is not recommended for security and flexibility.


# To open any container cmd:
```bash
# docker compose exec {CONTAINER_NAME} /bin/bash
docker compose exec backend /bin/bash
```
