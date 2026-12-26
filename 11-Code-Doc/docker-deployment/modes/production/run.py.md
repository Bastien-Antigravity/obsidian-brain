---
source: docker-deployment/modes/production/run.py
workspace: docker-deployment
type: code-mirror
status: auto-generated
last_sync: 2026-09-13 19:49:59.588881
microservice: docker-deployment
tags:
- '#service/docker-deployment'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: run.py

## 📝 Description
Automatically generated mirror for `docker-deployment/modes/production/run.py`.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[docker-deployment/modes/docker/run.py.md|MODES_DIR]] (constant: calls) — *Locate root directory*
- [[docker-deployment/modes/docker/run.py.md|SCRIPTS_DIR]] (constant: calls)
- [[docker-deployment/modes/docker/run.py.md|_resolve_ephemeral_db_password]] (function: calls) — *Decrypt capabilities.timescale_db.password in memory for container DB init without writing .env.*
- [[docker-deployment/modes/docker/run.py.md|run.py]] (imports)
- [[docker-deployment/scripts/common.py.md|DEPLOY_DIR]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|WORKSPACE_ROOT]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|audit_timescale_container_volume]] (function: calls)
- [[docker-deployment/scripts/common.py.md|common.py]] (imports)
- [[docker-deployment/scripts/common.py.md|ensure_docker_daemon]] (function: calls)
- [[docker-deployment/scripts/common.py.md|ensure_keys_exist]] (function: calls) — *Ensure RSA 2048-bit keys exist, respecting BASTIEN_PRIVATE_KEY_PATH, /etc/bastien/, or ~/.bastien/keys/.*
- [[docker-deployment/scripts/common.py.md|ensure_placeholders]] (function: calls)
- [[docker-deployment/scripts/common.py.md|ensure_service_keys_exist]] (function: calls)
- [[docker-deployment/scripts/common.py.md|get_docker_compose_cmd]] (function: calls)
- [[docker-deployment/scripts/common.py.md|get_docker_env]] (function: calls)
- [[docker-deployment/scripts/common.py.md|reconcile_docker_testdb]] (function: calls)
- [[docker-deployment/scripts/operations.py.md|operations.py]] (imports)
- [[docker-deployment/scripts/operations.py.md|run_status]] (function: calls) — *Inspect and report ecosystem status.*
- [[docker-deployment/scripts/operations.py.md|stop_all]] (function: calls) — *Terminate all services across Docker and Native.*

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/production/run.py.md|MODES_DIR]] (constant: belongs_to) — *Locate root directory*
- [[docker-deployment/modes/production/run.py.md|PROD_MODE_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/production/run.py.md|SCRIPTS_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/production/run.py.md|run_mode_production]] (function: belongs_to) — *Deploy production containerized fleet on public interfaces (0.0.0.0) with Watchtower.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
