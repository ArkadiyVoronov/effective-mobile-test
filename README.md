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

## Technical Validation

To ensure the solution meets all requirements and best practices, an automated test suite (`test.sh`) is included. It verifies:

1.  **Project Structure**: Presence of all required files and best-practice ignores (`.gitignore`, `.dockerignore`).
2.  **Functionality**: Correct HTTP response via Nginx reverse proxy.
3.  **Security**: 
    *   Backend port (8080) is NOT exposed to the host.
    *   Application runs as a non-root user (`appuser`).
4.  **Configuration Validity**: Nginx configuration passes the `nginx -t` syntax check.

Run the validation:
```bash
chmod +x test.sh
./test.sh