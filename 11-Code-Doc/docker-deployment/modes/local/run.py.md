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
- [[docker-deployment/modes/local/branch.py.md|branch.py]] (imports)
- [[docker-deployment/modes/local/branch.py.md|branch.py]] (same_package)
- [[docker-deployment/modes/local/branch.py.md|check_develop_branches]] (function: calls)
- [[docker-deployment/modes/local/health.py.md|DEPLOY_DIR]] (constant: calls)
- [[docker-deployment/modes/local/health.py.md|health.py]] (imports)
- [[docker-deployment/modes/local/health.py.md|health.py]] (same_package)
- [[docker-deployment/modes/local/health.py.md|wait_for_fleet_readiness]] (function: calls)
- [[docker-deployment/modes/local/ide/setup_ide.py.md|setup_antigravity_ide]] (function: calls)
- [[docker-deployment/modes/local/ide/setup_ide.py.md|setup_ide.py]] (imports)
- [[docker-deployment/modes/local/infra.py.md|ensure_infrastructure_local]] (function: calls)
- [[docker-deployment/modes/local/infra.py.md|infra.py]] (imports)
- [[docker-deployment/modes/local/infra.py.md|infra.py]] (same_package)
- [[docker-deployment/scripts/common.py.md|EXE_EXT]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|WORKSPACE_ROOT]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|ensure_keys_exist]] (function: calls) — *Ensure RSA 2048-bit keys exist, respecting BASTIEN_PRIVATE_KEY_PATH, /etc/bastien/, or ~/.bastien/keys/.*
- [[docker-deployment/scripts/common.py.md|flush_stdin]] (function: calls) — *Flush pending input characters from console and sys.stdin buffer.*
- [[docker-deployment/scripts/common.py.md|get_native_config]] (function: calls)
- [[docker-deployment/scripts/common.py.md|get_service_ip]] (function: calls) — *Dynamically resolve host/IP for a service respecting env and native.yaml.*
- [[docker-deployment/scripts/common.py.md|get_service_port]] (function: calls) — *Dynamically get listening port for a service, respecting env overrides and native.yaml.*
- [[docker-deployment/scripts/fleet_guard/engine.py.md|run_preflight]] (function: calls) — *Convenience functional entry point for mode runners.*
- [[docker-deployment/scripts/operations.py.md|ensure_fleet_cloned]] (function: calls) — *Check and clone missing ecosystem repositories into WORKSPACE_ROOT.*
- [[docker-deployment/scripts/operations.py.md|run_status]] (function: calls) — *Inspect and report ecosystem status.*
<<<<<<< HEAD
- [[docker-deployment/scripts/operations.py.md|stop_native]] (function: calls) — *Stop all native processes cleanly with graceful SIGTERM drain before SIGKILL escalation.*
=======
- [[docker-deployment/scripts/operations.py.md|stop_native]] (function: calls) — *Stop all native processes cleanly with full per-service visibility.*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[docker-deployment/scripts/operations.py.md|verify_native_artifacts]] (function: calls)

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/local/__init__.py.md|__init__.py]] (imports)
- [[docker-deployment/modes/local/run.py.md|LOCAL_DIR]] (constant: belongs_to) — *Locate root directories*
- [[docker-deployment/modes/local/run.py.md|MODES_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/local/run.py.md|SCRIPTS_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/local/run.py.md|run_mode_local]] (function: belongs_to)
- [[docker-deployment/scripts/fleet.py.md|fleet.py]] (calls)
- [[docker-deployment/scripts/mode_local.py.md|mode_local.py]] (calls)
<!-- SYNC:END -->
