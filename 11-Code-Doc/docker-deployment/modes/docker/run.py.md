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
- None detected

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/docker/run.py.md|DOCKER_MODE_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|MODES_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|SCRIPTS_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|run_mode_docker]] (function: belongs_to) — *Run containerized Docker fleet bound to isolated loopback 127.0.0.2.*
- [[docker-deployment/scripts/mode_docker.py.md|mode_docker.py]] (calls)
<!-- SYNC:END -->
