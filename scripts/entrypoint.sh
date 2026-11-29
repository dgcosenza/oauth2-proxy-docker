#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 0 ]; then
  case "$1" in
    oauth2-proxy|/bin/oauth2-proxy)
      exec "$@"
      ;;
    --*)
      ;;
    *)
      exec "$@"
      ;;
  esac
fi

if [ -n "${OAUTH2_PROXY_CLIENT_SECRET_FILE:-}" ] && [ -r "${OAUTH2_PROXY_CLIENT_SECRET_FILE}" ]; then
  OAUTH2_PROXY_CLIENT_SECRET="$(tr -d '\r\n' < "${OAUTH2_PROXY_CLIENT_SECRET_FILE}")"
  export OAUTH2_PROXY_CLIENT_SECRET
elif [ -z "${OAUTH2_PROXY_CLIENT_SECRET:-}" ] && [ -r /run/secrets/oauth2_proxy_client_secret ]; then
  OAUTH2_PROXY_CLIENT_SECRET="$(tr -d '\r\n' < /run/secrets/oauth2_proxy_client_secret)"
  export OAUTH2_PROXY_CLIENT_SECRET
fi

if [ -n "${OAUTH2_PROXY_COOKIE_SECRET_FILE:-}" ] && [ -r "${OAUTH2_PROXY_COOKIE_SECRET_FILE}" ]; then
  OAUTH2_PROXY_COOKIE_SECRET="$(tr -d '\r\n' < "${OAUTH2_PROXY_COOKIE_SECRET_FILE}")"
  export OAUTH2_PROXY_COOKIE_SECRET
elif [ -z "${OAUTH2_PROXY_COOKIE_SECRET:-}" ] && [ -r /run/secrets/oauth2_proxy_cookie_secret ]; then
  OAUTH2_PROXY_COOKIE_SECRET="$(tr -d '\r\n' < /run/secrets/oauth2_proxy_cookie_secret)"
  export OAUTH2_PROXY_COOKIE_SECRET
fi

if [ "$#" -eq 0 ] && [ -r /config/oauth2-proxy.cfg ]; then
  exec /bin/oauth2-proxy --config=/config/oauth2-proxy.cfg
fi

exec /bin/oauth2-proxy "$@"
