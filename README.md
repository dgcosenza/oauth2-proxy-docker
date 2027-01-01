# OAuth2 Proxy - Hardened Debian 13 (trixie-slim) Container Image

[![Daily CI](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/oauth2-proxy-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/oauth2-proxy-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17305/badge)](https://www.bestpractices.dev/projects/17305)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Foauth2-proxy%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Foauth2-proxy%2Fsupply-chain.json)](https://github.com/dgcosenza/oauth2-proxy-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Foauth2-proxy%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/oauth2-proxy-docker?label=version&logo=github)](https://github.com/dgcosenza/oauth2-proxy-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/oauth2-proxy-docker?label=released&logo=github)](https://github.com/dgcosenza/oauth2-proxy-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/oauth2-proxy-docker?logo=github)](https://github.com/dgcosenza/oauth2-proxy-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/oauth2-proxy?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/oauth2-proxy)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/oauth2-proxy/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/oauth2-proxy)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/pkgs/container/oauth2-proxy)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/oauth2-proxy/oauth2-proxy/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/oauth2-proxy-docker?logo=github)](https://github.com/dgcosenza/oauth2-proxy-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Web & Reverse Proxy):** Identity-aware reverse proxy and ForwardAuth middleware that protects internal web apps with OIDC/OAuth2 SSO login via Google, GitHub, Keycloak, Authentik, or Entra ID.

A hardened, rootless, read-only-rootfs **OAuth2 Proxy** identity-aware reverse proxy built from official upstream source on **Debian 13 (`trixie-slim`)** with patched Go modules and 0 fixable CVEs. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/oauth2-proxy`](https://hub.docker.com/r/dgcosenza/oauth2-proxy)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/oauth2-proxy`](https://github.com/dgcosenza/oauth2-proxy-docker/pkgs/container/oauth2-proxy) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/oauth2-proxy`](https://gitlab.com/dgcosenza/containers/container_registry/13089834) (identical signed digest)
- **Source Repository:** [`dgcosenza/oauth2-proxy-docker`](https://github.com/dgcosenza/oauth2-proxy-docker)

## Overview

`dgcosenza/oauth2-proxy` is a hardened, drop-in replacement for `quay.io/oauth2-proxy/oauth2-proxy`. It compiles official `oauth2-proxy/oauth2-proxy` releases from source with patched Go modules (`golang.org/x/crypto`, `golang.org/x/net`, `golang.org/x/sys`), supports Docker secret files (`OAUTH2_PROXY_CLIENT_SECRET_FILE`, `OAUTH2_PROXY_COOKIE_SECRET_FILE`) and `/config/oauth2-proxy.cfg`, and runs strictly as non-root **UID/GID `1000:1000`** with `read_only: true` and `cap_drop: [ALL]`.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| OAuth2 Proxy | `7.15.6` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 47.8 MB, arm64: 145.1 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/oauth2-proxy@sha256:e34437274ce5a184b5c49f41206ef9b50bf4614ae78aef1205a72bbcc14d7fef` |
| GHCR mirror | `ghcr.io/dgcosenza/oauth2-proxy@sha256:e34437274ce5a184b5c49f41206ef9b50bf4614ae78aef1205a72bbcc14d7fef` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/oauth2-proxy@sha256:e34437274ce5a184b5c49f41206ef9b50bf4614ae78aef1205a72bbcc14d7fef` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (22 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/oauth2-proxy`), **GHCR** (`ghcr.io/dgcosenza/oauth2-proxy`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/oauth2-proxy`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `7.15.6`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/oauth2-proxy@sha256:<digest>` or `ghcr.io/dgcosenza/oauth2-proxy@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` before `docker compose up -d`.

```bash
docker run -d --name oauth2-proxy --restart unless-stopped \
  --read-only --tmpfs /tmp:uid=1000,gid=1000 \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -p 127.0.0.1:4180:4180 \
  -e OAUTH2_PROXY_PROVIDER=google \
  -e OAUTH2_PROXY_CLIENT_ID=your-client-id \
  -e OAUTH2_PROXY_CLIENT_SECRET_FILE=/run/secrets/oauth2_proxy_client_secret \
  -e OAUTH2_PROXY_COOKIE_SECRET_FILE=/run/secrets/oauth2_proxy_cookie_secret \
  -e OAUTH2_PROXY_EMAIL_DOMAINS="*" \
  -e OAUTH2_PROXY_UPSTREAMS="http://upstream:8080" \
  dgcosenza/oauth2-proxy:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  oauth2-proxy:
    image: dgcosenza/oauth2-proxy:latest
    container_name: oauth2-proxy
    restart: unless-stopped
    read_only: true
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
    tmpfs:
      - /tmp:uid=1000,gid=1000
    ports:
      - "127.0.0.1:4180:4180"
    environment:
      TZ: "Etc/UTC"
      OAUTH2_PROXY_PROVIDER: "oidc"
      OAUTH2_PROXY_OIDC_ISSUER_URL: "https://idp.example.com"
      OAUTH2_PROXY_CLIENT_ID: "oauth2-proxy"
      OAUTH2_PROXY_CLIENT_SECRET_FILE: "/run/secrets/oauth2_proxy_client_secret"
      OAUTH2_PROXY_COOKIE_SECRET_FILE: "/run/secrets/oauth2_proxy_cookie_secret"
      OAUTH2_PROXY_EMAIL_DOMAINS: "*"
      OAUTH2_PROXY_UPSTREAMS: "http://127.0.0.1:8080"
      OAUTH2_PROXY_HTTP_ADDRESS: "0.0.0.0:4180"
    secrets:
      - oauth2_proxy_client_secret
      - oauth2_proxy_cookie_secret
    volumes:
      - oauth2_proxy_config:/config

secrets:
  oauth2_proxy_client_secret:
    file: ./secrets/oauth2_proxy_client_secret.txt
  oauth2_proxy_cookie_secret:
    file: ./secrets/oauth2_proxy_cookie_secret.txt

volumes:
  oauth2_proxy_config:
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `OAUTH2_PROXY_HTTP_ADDRESS` | `0.0.0.0:4180` | HTTP listening address and port. |
| `OAUTH2_PROXY_PROVIDER` | `google` | OAuth2 / OIDC provider (`oidc`, `google`, `github`, `entra-id`, `keycloak-oidc`, etc.). |
| `OAUTH2_PROXY_CLIENT_ID` | *(required)* | OAuth2 client ID. |
| `OAUTH2_PROXY_CLIENT_SECRET_FILE` | `/run/secrets/oauth2_proxy_client_secret` | Path to file containing the OAuth2 client secret. |
| `OAUTH2_PROXY_COOKIE_SECRET_FILE` | `/run/secrets/oauth2_proxy_cookie_secret` | Path to file containing the 16/24/32-byte cookie secret. |
| `OAUTH2_PROXY_EMAIL_DOMAINS` | `*` | Allowed email domains. |
| `OAUTH2_PROXY_UPSTREAMS` | *(optional)* | Upstream HTTP URLs or `static://200`. |

**Ports:** `4180/tcp` (OAuth2 Proxy HTTP endpoint and `/ping` health probe). **Volumes:** `/config` (optional `oauth2-proxy.cfg` and custom templates). **User:** `oauth2proxy` (`UID/GID 1000:1000`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD ["/usr/local/bin/oauth2-proxy-healthcheck"]
```

Probes `http://127.0.0.1:4180/ping` and verifies an exact `OK` response.

## Upgrade / Migration from `quay.io/oauth2-proxy/oauth2-proxy`

1. Replace image with `dgcosenza/oauth2-proxy@sha256:<digest>`.
2. Keep existing CLI flags or `OAUTH2_PROXY_*` environment variables (binary remains at `/bin/oauth2-proxy`).

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/oauth2-proxy-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/oauth2-proxy:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/oauth2-proxy:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/oauth2-proxy:latest)

gh attestation verify oci://ghcr.io/dgcosenza/oauth2-proxy:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Hardened runtime:** Runs under `tini` PID 1 with least-privilege capabilities and `no-new-privileges:true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/oauth2-proxy:local .
./tests/smoke.sh dgcosenza/oauth2-proxy:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:42 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **Source-built with patched Go modules:** Eliminates Go stdlib and `golang.org/x/crypto` vulnerabilities.
- **Secret-file native:** Supports `OAUTH2_PROXY_CLIENT_SECRET_FILE` and `OAUTH2_PROXY_COOKIE_SECRET_FILE` out of the box.

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: MIT`) are licensed under the [MIT License](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party upstream notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/oauth2-proxy-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream project: [oauth2-proxy/oauth2-proxy](https://github.com/oauth2-proxy/oauth2-proxy).
