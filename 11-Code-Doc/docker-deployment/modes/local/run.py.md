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

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/local/__init__.py.md|__init__.py]] (imports)
- [[docker-deployment/modes/local/run.py.md|LOCAL_DIR]] (constant: belongs_to) — *Locate root directories*
- [[docker-deployment/modes/local/run.py.md|MODES_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/local/run.py.md|SCRIPTS_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/local/run.py.md|run_mode_local]] (function: belongs_to)
- [[docker-deployment/scripts/mode_local.py.md|mode_local.py]] (calls)
<!-- SYNC:END -->
