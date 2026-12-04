#!/bin/sh
set -eu
PORT="${PORT:-8080}"
: "${UUID:?UUID environment variable is required}"
sed "s/__UUID__/${UUID}/g" /app/config.json.template > /etc/xray-config.json
sed -i "s/__PORT__/${PORT}/g" /etc/nginx/nginx.conf
mkdir -p /var/log/nginx /var/lib/nginx /run/nginx
/usr/local/bin/xray run -c /etc/xray-config.json &
exec nginx -g 'daemon off;'
