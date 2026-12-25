# Serves the game as a static file on port 8080 (Caddy on the VPS proxies to it).
FROM nginxinc/nginx-unprivileged:stable-alpine

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --chown=101:101 index.html /usr/share/nginx/html/index.html

EXPOSE 8080
