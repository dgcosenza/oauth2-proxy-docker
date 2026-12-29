# syntax=docker/dockerfile:1.7

ARG GO_BASE=golang:1.27.5-trixie@sha256:523e75d7317f946a01ec5c2be132f9b54a7440a23c82cc1c05410652921e8001
ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG OAUTH2_PROXY_VERSION=7.15.6

FROM ${GO_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG OAUTH2_PROXY_VERSION
WORKDIR /src

# hadolint ignore=DL3062
RUN expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi \
    && git clone --depth 1 --branch "v${OAUTH2_PROXY_VERSION}" https://github.com/oauth2-proxy/oauth2-proxy.git /src \
    && go get golang.org/x/crypto@v0.60.0 golang.org/x/net@v0.64.0 golang.org/x/sys@v0.50.1-0.20261202160119-705e4ffdf943 \
    && go mod tidy \
    && CGO_ENABLED=0 go build -trimpath \
        -ldflags="-s -w -X github.com/oauth2-proxy/oauth2-proxy/v7/pkg/version.VERSION=v${OAUTH2_PROXY_VERSION}" \
        -o /out/oauth2-proxy . \
    && touch /out/jwt_signing_key.pem

FROM ${DEBIAN_BASE} AS runtime-root

ARG TARGETARCH
ARG OAUTH2_PROXY_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/oauth2-proxy-docker"
ARG DEBIAN_FRONTEND=noninteractive

RUN expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi \
    && apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        tini \
        tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 1000 oauth2proxy \
    && useradd --uid 1000 --gid 1000 --home-dir /config --shell /usr/sbin/nologin oauth2proxy \
    && mkdir -p /config /etc/ssl/private \
    && chown -R 1000:1000 /config

COPY --from=builder /out/oauth2-proxy /bin/oauth2-proxy
COPY --from=builder --chown=1000:1000 /out/jwt_signing_key.pem /etc/ssl/private/jwt_signing_key.pem
COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/oauth2-proxy-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/oauth2-proxy-healthcheck

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG OAUTH2_PROXY_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/oauth2-proxy-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV TZ=Etc/UTC \
    OAUTH2_PROXY_HTTP_ADDRESS=0.0.0.0:4180 \
    OAUTH2_PROXY_PING_PATH=/ping

WORKDIR /config
VOLUME ["/config"]
EXPOSE 4180/tcp

USER 1000:1000

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/oauth2-proxy-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/oauth2-proxy-entrypoint"]

LABEL org.opencontainers.image.title="OAuth2 Proxy Reverse Proxy (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless source-built multi-arch OAuth2 Proxy identity-aware reverse proxy on Debian 13 (trixie-slim) with 0 fixable CVEs, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/oauth2-proxy" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${OAUTH2_PROXY_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.oauth2-proxy.upstream_version="${OAUTH2_PROXY_VERSION}"
