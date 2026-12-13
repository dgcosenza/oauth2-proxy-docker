#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="oauth2-proxy-smoke-$$"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
}
trap cleanup EXIT

docker run --rm "$IMAGE" --version | grep "oauth2-proxy" >/dev/null

docker run -d --name "$CTR" \
  --read-only --tmpfs /tmp:uid=1000,gid=1000 \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -e OAUTH2_PROXY_PROVIDER=google \
  -e OAUTH2_PROXY_CLIENT_ID=smoke-client-id \
  -e OAUTH2_PROXY_CLIENT_SECRET=smoke-placeholder \
  -e OAUTH2_PROXY_COOKIE_SECRET="$(head -c 32 /dev/zero | tr '\0' 'x')" \
  -e OAUTH2_PROXY_EMAIL_DOMAINS="*" \
  -e OAUTH2_PROXY_UPSTREAMS="static://200" \
  -e OAUTH2_PROXY_HTTP_ADDRESS="0.0.0.0:4180" \
  "$IMAGE" >/dev/null

for _ in $(seq 1 30); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

[ "$(docker exec "$CTR" id -u)" = "1000" ]
[ "$(docker exec "$CTR" curl -fsS http://127.0.0.1:4180/ping)" = "OK" ]

if docker exec -e OAUTH2_PROXY_HTTP_ADDRESS="127.0.0.1:59999" "$CTR" /usr/local/bin/oauth2-proxy-healthcheck; then
  echo "ERROR: healthcheck passed on closed port!" >&2
  exit 1
fi
echo "==> OAuth2 Proxy smoke test PASSED."
