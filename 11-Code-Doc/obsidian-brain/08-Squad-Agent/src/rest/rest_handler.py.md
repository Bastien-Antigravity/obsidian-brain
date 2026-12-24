---
source: obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:37.805233
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: rest_handler.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py`.

> **Essential Process**:
> Provides the REST API endpoints wrapping the Squad Command Controller. Allows external clients (like web-interface) to query status, switch modes, list commands, and run commands via SSE stream.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|get_active_mode]] (function: calls) — *Reads active mode from the orchestration manual.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|get_chat_history]] (function: calls) — *Retrieves squad chat logs from Postgres or in-memory memory store as fallback.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|get_mode_details]] (function: calls) — *Returns name and description for a mode.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|get_status]] (function: calls) — *Checks Squad daemon layer health including gRPC and agent readiness states.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|list_brains]] (function: calls) — *Lists the primary brain and all discovered domain brains or external repositories.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|list_commands]] (function: calls) — *Returns a list of available subcommands, descriptions, and REST allowlist flags.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|publish_user_message]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|reload_domain_brains]] (function: calls) — *Dynamically discovers and starts any newly added domain agents without restarting the daemon.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|set_autorepair_enabled]] (function: calls) — *Enables or disables AutoRepair real-time triage dynamically on the fly.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|switch_mode]] (function: calls) — *Switches active mode in configuration files.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|unfreeze_autorepair_service]] (function: calls) — *Resets 3-strike circuit breaker freeze for a service.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|SAFE_REST_COMMANDS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|SquadRESTHandler]] (class: belongs_to) — *REST API Handler exposing squad controller capabilities.*
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|_decrypt_config_value]] (function: belongs_to) — *Decrypts ENC(...) secrets in memory via AppConfig.decrypt_secret() without manual prefix checks.*
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|approve_incident]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|event_generator]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|get_active_mode]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|get_autorepair_status]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|get_chat_history]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|get_commands]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|get_contracts]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|get_github_user]] (function: belongs_to) — *Returns the decrypted configured GitHub user handle or default organization.*
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|get_incident]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|get_status]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|is_github_configured]] (function: belongs_to) — *Verifies if a valid GitHub personal access token is configured and decryptable in memory.*
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|list_brains]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|list_incidents]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|msg_cb]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|post_chat_message]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|read_json_dict]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|register_routes]] (function: belongs_to) — *Registers the REST routes to the FastAPI application.*
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|reject_incident]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|reload_brains]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|require_github]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|resolve_incident]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|run_command_stream]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|stream_chat_messages]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|switch_mode]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|toggle_autorepair]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/rest/rest_handler.py.md|unfreeze_autorepair_service]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/web/server.py.md|server.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/web/server.py.md|server.py]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
