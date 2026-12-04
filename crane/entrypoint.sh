#!/bin/sh
# web-gateway entrypoint — rootless variant (2026-12-04)
# Behaviour is identical to ~/workspace/back4app-xray/entrypoint.sh, except
# every writable path lives under /tmp, so the container also runs as a
# non-root user (OpenShift restricted SCC, other sandboxed PaaS) without the
# CrashLoopBackOff that killed the first Red Hat import.
# Public behaviour is unchanged: nginx listens on $PORT (default 8080),
# / -> status page, /healthz -> ok, /tk-rail -> xray on 127.0.0.1:10000.
set -eu
PORT="${PORT:-8080}"
: "${UUID:?UUID environment variable is required}"
TMP="${TMPDIR:-/tmp}"
CONFIG="$TMP/xray-config.json"
NGINX_CONF="$TMP/nginx.conf"
mkdir -p "$TMP/nginx-tmp/client_body" "$TMP/nginx-tmp/proxy" "$TMP/nginx-tmp/fastcgi" "$TMP/nginx-tmp/uwsgi" "$TMP/nginx-tmp/scgi" "$TMP/nginx-prefix"
sed "s/__UUID__/${UUID}/g" /app/config.json.template > "$CONFIG"
sed "s/__PORT__/${PORT}/g" /etc/nginx/nginx.conf > "$NGINX_CONF"
/usr/local/bin/xray run -c "$CONFIG" &
exec nginx -c "$NGINX_CONF" -p "$TMP/nginx-prefix/" -g 'daemon off;'
