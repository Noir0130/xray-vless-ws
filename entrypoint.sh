#!/bin/sh
set -eu
PORT="${PORT:-8080}"
sed "s/__PORT__/${PORT}/g" /etc/nginx/nginx.conf.template > /tmp/nginx.conf
xray run -config /etc/xray/config.json &
exec nginx -c /tmp/nginx.conf -g 'daemon off;'
