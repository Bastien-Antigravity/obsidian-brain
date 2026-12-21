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
- None detected

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/production/run.py.md|MODES_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/production/run.py.md|PROD_MODE_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/production/run.py.md|SCRIPTS_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/production/run.py.md|run_mode_production]] (function: belongs_to) — *Deploy production containerized fleet on public interfaces (0.0.0.0) with Watchtower.*
- [[docker-deployment/scripts/mode_production.py.md|mode_production.py]] (calls)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
