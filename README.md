# web-gateway

A lightweight WebSocket gateway service. Serves a small status page on `/`
and a WebSocket endpoint on `/ws`.

## Run

```sh
docker build -t web-gateway .
docker run -e UUID=<your-uuid> -p 8080:8080 web-gateway
```

## Endpoints

- `GET /` — status page
- `GET /healthz` — health check
- `WS /ws` — WebSocket endpoint
