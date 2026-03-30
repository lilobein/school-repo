#!/bin/sh
spawn-fcgi -p 8080 -f /app/server
nginx -g "daemon off;"