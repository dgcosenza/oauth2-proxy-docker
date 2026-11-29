# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [7.15.6] — 2026-11-29

### Automated Daily Build
- Verified components: OAuth2 Proxy `7.15.6`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (15 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/oauth2-proxy@sha256:d70d7a0e445049488087f6a3138131437e380418d227a7adca52669da828edf0` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [7.15.6] — 2026-11-29

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) OAuth2 Proxy `7.15.6` rootless image built from official source with patched Go modules (0 fixable CVEs in Trivy and Grype), `read_only: true` and `cap_drop: [ALL]` support, Docker secret file loaders, live `/ping` `HEALTHCHECK`, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
