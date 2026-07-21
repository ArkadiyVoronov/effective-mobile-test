FROM nginx:stable-alpine

# Удаляем дефолтный конфиг, чтобы не мешал
RUN rm /etc/nginx/conf.d/nginx.conf

COPY nginx.conf /etc/nginx/conf.d/nginx.conf

EXPOSE 80