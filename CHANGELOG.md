# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [7.15.6] — 2026-11-29

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) OAuth2 Proxy `7.15.6` rootless image built from official source with patched Go modules (0 fixable CVEs in Trivy and Grype), `read_only: true` and `cap_drop: [ALL]` support, Docker secret file loaders, live `/ping` `HEALTHCHECK`, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
