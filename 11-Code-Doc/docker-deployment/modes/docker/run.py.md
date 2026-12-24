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
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|extract_yaml_value]] (function: calls) — *Extracts a scalar value at a dotted nested key path respecting YAML section & indentation boundaries.*
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|param_inspector.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|common.py]] (imports)

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/docker/run.py.md|DOCKER_MODE_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|MODES_DIR]] (constant: belongs_to) — *Locate root directory*
- [[docker-deployment/modes/docker/run.py.md|SCRIPTS_DIR]] (constant: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|_ephemeral_fleet_build_secret]] (function: belongs_to) — *Decrypts GitHub token from native.yaml ENC(...) into an ephemeral 0600 file for BuildKit fleet_token.*
- [[docker-deployment/modes/docker/run.py.md|_ghcr_docker_auth]] (function: belongs_to) — *Use optional, masked GHCR credentials in a temporary Docker config.*
- [[docker-deployment/modes/docker/run.py.md|_pull_published_images]] (function: belongs_to)
- [[docker-deployment/modes/docker/run.py.md|run_mode_docker]] (function: belongs_to) — *Run containerized Docker fleet bound to isolated loopback 127.0.0.2.*
- [[docker-deployment/scripts/mode_docker.py.md|mode_docker.py]] (calls)
<!-- SYNC:END -->
