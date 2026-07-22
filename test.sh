#!/bin/bash

set -e

echo "🚀 Starting Effective Mobile Advanced Test Suite..."

# 1. Проверка структуры и Best Practices (Git & Docker)
echo "📂 Checking project structure and best practices..."
REQUIRED_FILES=("backend/Dockerfile" "backend/app.py" "nginx/nginx.conf" "docker-compose.yml" "README.md")
for file in "${REQUIRED_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo "❌ Missing required file: $file"
        exit 1
    fi
done

if [ -f ".gitignore" ]; then
    echo "✅ .gitignore found."
else
    echo "⚠️ Warning: .gitignore is missing."
fi

if [ -f "backend/.dockerignore" ]; then
    echo "✅ backend/.dockerignore found."
else
    echo "⚠️ Warning: backend/.dockerignore is missing."
fi

# 2. Проверка Docker Compose контекста
echo "🔍 Checking docker-compose context..."
if grep -q "build: ./nginx" docker-compose.yml; then
    echo "✅ Nginx build context is correctly set to ./nginx."
else
    echo "❌ Nginx build context might be incorrect."
fi

# 3. Запуск и проверка работоспособности
echo "🐳 Starting containers..."
docker compose up -d --build > /dev/null 2>&1
sleep 5

echo "🔍 Checking application response..."
RESPONSE=$(curl -s http://localhost)
if [[ "$RESPONSE" == *"Hello from Effective Mobile!"* ]]; then
    echo "✅ Application responds correctly via Nginx."
else
    echo "❌ Unexpected response: $RESPONSE"
    docker compose down
    exit 1
fi

# 4. Проверка безопасности (Сеть)
echo "🛡️ Checking network security..."
if curl -s --connect-timeout 2 http://localhost:8080 > /dev/null 2>&1; then
    echo "❌ FAIL: Backend port 8080 is exposed to the host!"
    docker compose down
    exit 1
else
    echo "✅ Backend port 8080 is NOT exposed to the host."
fi

# 5. Проверка пользователя (Security Best Practice)
echo "👤 Checking user permissions..."
USER_CHECK=$(docker exec em-backend whoami)
if [[ "$USER_CHECK" != "root" ]]; then
    echo "✅ Backend runs as non-root user: $USER_CHECK"
else
    echo "⚠️ Warning: Backend is running as root."
fi

# 6. Валидация Nginx Config (Проверка на ошибки синтаксиса)
echo "⚙️ Validating Nginx configuration..."
NGINX_TEST=$(docker exec em-nginx nginx -t 2>&1)
if [[ "$NGINX_TEST" == *"syntax is ok"* ]] && [[ "$NGINX_TEST" == *"test is successful"* ]]; then
    echo "✅ Nginx configuration syntax is valid."
else
    echo "❌ Nginx configuration error:"
    echo "$NGINX_TEST"
    docker compose down
    exit 1
fi

# Очистка
echo "🧹 Cleaning up..."
docker compose down > /dev/null 2>&1

echo "🎉 All tests passed! The solution is robust and meets requirements."