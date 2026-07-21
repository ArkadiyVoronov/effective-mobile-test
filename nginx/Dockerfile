FROM nginx:stable-alpine

# Удаляем дефолтный конфиг, чтобы не мешал
RUN rm /etc/nginx/conf.d/default.conf

COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80