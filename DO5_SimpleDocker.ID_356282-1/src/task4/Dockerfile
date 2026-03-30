FROM nginx:alpine AS build

RUN apk update && apk add gcc libc-dev fcgi-dev spawn-fcgi && \
    rm -rf /var/cache/apk/*

COPY hello.c /app/hello.c
RUN gcc -o /app/server /app/hello.c -lfcgi

FROM nginx:alpine

RUN apk add  spawn-fcgi fcgi && rm -rf /var/cache/apk/*

COPY --from=build /app/server /app/server
COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY start.sh /app/start.sh

EXPOSE 80
CMD ["/app/start.sh"]