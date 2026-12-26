---
microservice: docker-deployment
type: note
status: active
tags:
- '#service/docker-deployment'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[docker-deployment/modes/local/infra.py.md|MODES_DIR]] (constant: calls)
- [[docker-deployment/modes/local/infra.py.md|SCRIPTS_DIR]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|DEPLOY_DIR]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|WORKSPACE_ROOT]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|audit_timescale_container_volume]] (function: calls)
- [[docker-deployment/scripts/common.py.md|common.py]] (imports)
- [[docker-deployment/scripts/common.py.md|ensure_docker_daemon]] (function: calls)
- [[docker-deployment/scripts/common.py.md|ensure_keys_exist]] (function: calls) — *Ensure RSA 2048-bit keys exist, respecting BASTIEN_PRIVATE_KEY_PATH, /etc/bastien/, or ~/.bastien/keys/.*
- [[docker-deployment/scripts/common.py.md|ensure_loopback_alias]] (function: calls) — *Verify or attempt to configure 127.0.0.2 loopback alias.*
- [[docker-deployment/scripts/common.py.md|ensure_placeholders]] (function: calls)
- [[docker-deployment/scripts/common.py.md|ensure_service_keys_exist]] (function: calls)
- [[docker-deployment/scripts/common.py.md|get_docker_compose_cmd]] (function: calls)
- [[docker-deployment/scripts/common.py.md|get_docker_env]] (function: calls)
- [[docker-deployment/scripts/common.py.md|is_port_listening]] (function: calls) — *Check if a TCP port is actively listening and accepting connections.*
- [[docker-deployment/scripts/common.py.md|reconcile_docker_testdb]] (function: calls)
- [[docker-deployment/scripts/operations.py.md|operations.py]] (imports)
- [[docker-deployment/scripts/operations.py.md|run_status]] (function: calls) — *Inspect and report ecosystem status.*
- [[docker-deployment/scripts/operations.py.md|stop_docker]] (function: calls)

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/docker/run.py.md|DOCKER_MODE_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|MODES_DIR]] (constant: belongs_to) — *Locate root directory*
- [[docker-deployment/modes/docker/run.py.md|SCRIPTS_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|_NON_SECRET_COMPOSE_ENV_KEYS]] (constant: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|_ephemeral_fleet_build_secret]] (function: belongs_to) — *Decrypts GitHub token from native.yaml ENC(...) into an ephemeral 0600 file for BuildKit fleet_token.*
- [[docker-deployment/modes/docker/run.py.md|_ghcr_docker_auth]] (function: belongs_to) — *Use optional, masked GHCR credentials in a temporary Docker config.*
- [[docker-deployment/modes/docker/run.py.md|_pull_published_images]] (function: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|_resolve_ephemeral_db_password]] (function: belongs_to) — *Decrypt capabilities.timescale_db.password in memory for container DB init without writing .env.*
- [[docker-deployment/modes/docker/run.py.md|_sync_non_secret_compose_env_files]] (function: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|run_mode_docker]] (function: belongs_to) — *Run containerized Docker fleet bound to isolated loopback 127.0.0.2.*
- [[docker-deployment/modes/production/run.py.md|run.py]] (calls)
- [[docker-deployment/modes/production/run.py.md|run.py]] (imports)
<!-- SYNC:END -->
