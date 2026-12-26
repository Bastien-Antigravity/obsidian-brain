---
source: docker-deployment/scripts/docker_image_lifecycle.py
workspace: docker-deployment
type: code-mirror
status: auto-generated
last_sync: 2026-12-25T12:05:02.916347+00:00
---

# Mirror: docker_image_lifecycle.py

## 📝 Description
Automatically generated mirror for `docker-deployment/scripts/docker_image_lifecycle.py`.

> **Essential Process**:
> Version-aware Docker image lifecycle manager for Bastien-Antigravity fleet orchestration. Inspects local image versions (OCI `org.opencontainers.image.version` label or embedded `VERSION.txt`) against workspace `VERSION.txt` and remote registry metadata so `./fleet.sh docker` skips reloading images whose version already exists locally, pulls or builds only when missing or a newer version exists, and prunes superseded old local image versions after container cutover. External boundary failure policy: Bounded CLI subprocess timeouts (8-15s) with explicit non-fatal fallback on offline registry probes and Fail-Fast when `VERSION.txt` is missing during local builds.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|_SEMVER_RE]] (constant: belongs_to)
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|_extract_version_txt_from_image]] (function: belongs_to) — *Read embedded VERSION.txt from an existing local image without starting a container.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|_fetch_local_images_via_cli]] (function: belongs_to) — *Cross-platform fallback listing local images via fast `docker image ls`.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|_fetch_local_images_via_socket]] (function: belongs_to) — *Query Engine API GET /images/json over Unix socket for instant IDs and OCI labels.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|_is_newer_version]] (function: belongs_to) — *Return True when candidate_ver is strictly newer than current_ver.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|_list_container_in_use_image_ids]] (function: belongs_to) — *Return full image IDs currently referenced by any existing Docker container.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|_resolve_docker_unix_socket]] (function: belongs_to) — *Locate the active Docker Engine Unix socket across macOS Docker Desktop, Linux, and containers.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|collect_build_version_env]] (function: belongs_to) — *Collect per-service OCI build version environment variables from repository VERSION.txt files.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|inspect_local_image]] (function: belongs_to) — *Inspect a local Docker image via fast Engine API /images/json (with CLI fallback).*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|inspect_remote_image_version]] (function: belongs_to) — *Query remote OCI image config label org.opencontainers.image.version without downloading layers.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|parse_semver_key]] (function: belongs_to) — *Parse a semantic version string (e.g. '0.0.2' or 'v1.2.3') into a comparable tuple.*
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|prepare_fleet_images]] (function: belongs_to)
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|prune_superseded_images]] (function: belongs_to)
- [[docker-deployment/scripts/docker_image_lifecycle.py.md|read_repo_version]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
