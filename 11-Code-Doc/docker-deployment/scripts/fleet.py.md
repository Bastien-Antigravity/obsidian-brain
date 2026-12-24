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
- [[docker-deployment/modes/docker/run.py.md|MODES_DIR]] (constant: calls) — *Locate root directory*
- [[docker-deployment/modes/docker/run.py.md|SCRIPTS_DIR]] (constant: calls)
- [[docker-deployment/modes/docker/run.py.md|run.py]] (imports)
- [[docker-deployment/modes/docker/run.py.md|run_mode_docker]] (function: calls) — *Run containerized Docker fleet bound to isolated loopback 127.0.0.2.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|common.py]] (imports)

### 🔌 Consumers (Inbound)
- [[docker-deployment/scripts/fleet.py.md|DEPLOY_DIR]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet.py.md|MODES_DIR]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet.py.md|SCRIPTS_DIR]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet.py.md|_run_fleet_commander]] (function: belongs_to) — *Invoke 08-Squad-Agent FleetCommander using its virtualenv when available.*
- [[docker-deployment/scripts/fleet.py.md|_run_squad_command]] (function: belongs_to) — *Invoke a 08-Squad-Agent main.py subcommand using its virtualenv when available.*
- [[docker-deployment/scripts/fleet.py.md|build_cli_parser]] (function: belongs_to) — *Construct strict, modular CLI parser with dedicated subparsers.*
- [[docker-deployment/scripts/fleet.py.md|dispatch_command]] (function: belongs_to) — *Execute the validated command.*
- [[docker-deployment/scripts/fleet.py.md|interactive_menu]] (function: belongs_to) — *Display clean, structured interactive CLI selection menu.*
- [[docker-deployment/scripts/fleet.py.md|main]] (function: belongs_to)
<!-- SYNC:END -->
