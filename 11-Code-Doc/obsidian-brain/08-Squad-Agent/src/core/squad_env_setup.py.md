---
source: obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:55:38.723335
---

# Mirror: squad_env_setup.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py`.

> **Essential Process**:
> MCP server registration, preflight/health audits, Python environment verification, and background ecosystem service supervision extracted from start_squad.py.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/utils/mcp_ai_config.py.md|mcp_ai_config.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/utils/mcp_ai_config.py.md|safe_load_and_repair_json]] (function: calls)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py.md|check_environment_impl]] (function: belongs_to) — *Verifies that required Python packages are installed, attempting repair if missing.*
- [[obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py.md|check_rag_attached_impl]] (function: belongs_to) — *Returns True if the 09-RAG-Engine exists and a valid server entrypoint is available.*
- [[obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py.md|check_session_health_impl]] (function: belongs_to) — *Checks for uncommitted changes across the fleet and enforces mode-specific guardrails.*
- [[obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py.md|check_single_repo]] (function: belongs_to) — *Worker function for parallel git status checks.*
- [[obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py.md|ensure_background_services_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py.md|run_preflight_impl]] (function: belongs_to) — *Runs the preflight and brain-health governance audit scripts before session startup.*
- [[obsidian-brain/08-Squad-Agent/src/core/squad_env_setup.py.md|setup_mcp_impl]] (function: belongs_to) — *Configures MCP filesystem or obsidian_rag SSE servers across AI IDE/CLI JSON settings.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
