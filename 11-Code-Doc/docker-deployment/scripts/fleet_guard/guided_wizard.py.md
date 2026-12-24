---
source: docker-deployment/scripts/fleet_guard/guided_wizard.py
workspace: docker-deployment
type: code-mirror
status: auto-generated
last_sync: 2026-10-01 01:10:01.851802
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: guided_wizard.py

## 📝 Description
Automatically generated mirror for `docker-deployment/scripts/fleet_guard/guided_wizard.py`.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|Colors]] (class: belongs_to)
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|IS_WINDOWS]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|_format_val]] (function: belongs_to)
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|_make_ssl_context]] (function: belongs_to) — *Create a resilient SSL context using certifi if present, falling back to default.*
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|run_guided_setup]] (function: belongs_to)
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|set_os_environment_variable]] (function: belongs_to) — *Set variable in current process and guide user to persist in OS environment (shell / registry).*
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|update_yaml_field]] (function: belongs_to) — *Safely replace or update a field under a section (supports dotted paths like 'capabilities.squad_agent') while preser...*
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|verify_discord_token]] (function: belongs_to) — *Verify Discord bot token against Discord REST API (/users/@me) with resilient SSL fallbacks.*
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|verify_github_token]] (function: belongs_to) — *Verify GitHub Personal Access Token against GitHub API (/user) with resilient SSL fallbacks.*
- [[docker-deployment/scripts/fleet_guard/guided_wizard.py.md|verify_telegram_token]] (function: belongs_to) — *Verify Telegram bot token against Telegram Bot API (getMe) with resilient SSL fallbacks.*
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|param_inspector.py]] (calls)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|param_inspector.py]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
