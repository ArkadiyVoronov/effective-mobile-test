# Effective Mobile Test Task

Simple web application with Nginx reverse proxy and Python backend running in Docker.

## Architecture


- **Nginx**: Acts as a reverse proxy, listens on port 80.
- **Backend**: Simple Python HTTP server, listens on port 8080 (internal only).

## How to run

1. Clone the repository.
2. Run the following command in the root directory:
   ```bash
   docker-compose up --build -d


## How to check

Execute:
```bash
   curl http://localhost
```
Expected output:
```bash
   Hello from Effective Mobile!
```

## Improvements & Best Practices applied

* **Security**: Backend runs as a non-root user (appuser).
* **Networking**: Backend is not exposed to the host; communication happens via internal Docker network.
* **Optimization**: Used .dockerignore to minimize build context and image size.
* **Configuration**: Nginx uses a dedicated config file for clean separation of concerns.
* **Git**: Added .gitignore to keep the repository clean.

## Stop services

Execute:
```bash
   docker compose down
```