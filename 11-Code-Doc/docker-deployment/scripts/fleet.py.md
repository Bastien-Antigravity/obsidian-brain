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
