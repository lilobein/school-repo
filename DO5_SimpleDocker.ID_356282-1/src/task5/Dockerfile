FROM debian:bookworm-slim AS base

RUN apt-get update && apt-get install -y \
    nginx spawn-fcgi gcc libfcgi-dev libc6-dev curl && rm -rf /var/lib/apt/lists

RUN useradd -r -s /bin/false userapp && mkdir -p /var/lib/nginx /var/log/nginx/ /run \
    && chown -R userapp:userapp /var/lib/nginx /var/log/nginx/ /run

COPY hello.c /app/server.c
RUN gcc -o /app/server /app/server.c -lfcgi

COPY nginx/nginx.conf /etc/nginx/nginx.conf

COPY start.sh /app/start.sh

USER userapp
CMD ["/app/start.sh"]
