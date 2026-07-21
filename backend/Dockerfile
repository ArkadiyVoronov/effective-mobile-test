FROM python:3.9-slim

WORKDIR /app

COPY app.py .

# Создаем непривилегированного пользователя
RUN useradd -m appuser
USER appuser

EXPOSE 8080

CMD ["python", "app.py"]