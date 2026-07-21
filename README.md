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