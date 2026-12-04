# syntax=docker/dockerfile:1
# Stage 1: official xray image - binary source only
FROM ghcr.io/xtls/xray-core:latest AS xray
# Stage 2: Alpine runtime with nginx in front (health check + status page)
FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata nginx
COPY --from=xray /usr/local/bin/xray /usr/local/bin/xray
WORKDIR /app
COPY nginx.conf /etc/nginx/nginx.conf
COPY config.json.template /app/config.json.template
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh
EXPOSE 8080
ENTRYPOINT ["/app/entrypoint.sh"]
