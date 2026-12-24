---
source: obsidian-brain/08-Squad-Agent/src/agents/base_agent.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:34.591662
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: base_agent.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/agents/base_agent.py`.

> **Essential Process**:
> Autonomous Agent Base Class and Tool Execution Engine for the AI Squad. Provides unified LLM prompt compilation, tool calling, memory history retrieval, cross-brain task_context handoffs, and reactive event bus message processing.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|_RESERVED_PRIMARY_BRAINS]] (constant: calls)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|discover_registered_domain_workspaces]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|is_bastien_compliant_workspace]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|is_valid_domain_workspace]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|translate_workspace_path]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|validate_mutation_target]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|workspace_discovery.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|write_atomic_synced]] (function: calls) — *Atomically persists file contents via .tmp write + fsync + Path.replace with guaranteed cleanup.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|execute]] (function: calls) — *Implements Command interface to run a quick mock verification check.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|BaseAgent]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_AUDITED_EXTENSIONS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_AUDITED_FILENAMES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_BLOCKED_IN_WORKTREE_TOOLS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_LIST_EXCLUDED_DIRS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_MAX_LISTED_FILES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_MAX_TOOL_OUTPUT_CHARS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_MUTATING_TOOL_NAMES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_READ_ONLY_ROLES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_SANDBOX_SHELL_META_CHARS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_SCRUBBED_SUBPROCESS_SECRETS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_audit_written_file]] (function: belongs_to) — *Runs ComplianceAuditor on newly written/edited source and manifest files and formats feedback.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_compile_active_instruction]] (function: belongs_to) — *Compiles system instruction with dynamic task_context details when active.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_execute_sandboxed_command]] (function: belongs_to) — *Executes strictly allowlisted test/check binaries with shell=False inside the worktree jail.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_fetch_history]] (function: belongs_to) — *Queries postgres squad_chat_logs for history turns.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_get_effective_tools]] (function: belongs_to) — *Returns active LLM tools filtered by read_only or worktree_sandbox_mode policy.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_get_squad_capability]] (function: belongs_to) — *Reads squad_agent capability settings from AppConfig data or accessor.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_init_genai_client]] (function: belongs_to) — *Initialises or updates the Google GenAI Client with active credentials.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_is_tool_blocked_by_readonly]] (function: belongs_to) — *Checks whether tool_name is blocked by active read-only policy.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_is_valid_domain_workspace]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_load_system_prompt]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_publish_agent_response]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_read_optional_text]] (function: belongs_to) — *Directly reads an optional text file without a TOCTOU pre-check.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_refresh_llm_config]] (function: belongs_to) — *Dynamically re-reads LLM configuration strictly from config YAML capability or environment (no hardcoded model fallba...*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_resolve_active_workspace_root]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_resolve_guarded_workspace_root]] (function: belongs_to) — *Resolves active workspace root for tool calls, failing fast if explicit target_workspace_path is invalid.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_resolve_or_mint_mission_id]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_run_mock_think_and_respond]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_save_log]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_validate_mutation_target]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|_write_atomic_synced]] (function: belongs_to) — *Atomically persists file contents via .tmp write + fsync + os.replace with guaranteed cleanup.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|current_mission_id]] (function: belongs_to) — *Task-isolated active X-Bastien-Mission-ID correlation identifier.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|current_source_brain]] (function: belongs_to) — *Task-isolated active source brain identifier (race-free across concurrent async turns).*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|current_task_context]] (function: belongs_to) — *Task-isolated active cross-brain context dictionary (race-free across concurrent async turns).*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|db_insert]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|db_query]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|enable_readonly_mode]] (function: belongs_to) — *Enforces strict read-only tool permissions on this agent instance.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|enable_worktree_sandbox_mode]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|execute_tool]] (function: belongs_to) — *Dynamic tool execution handler.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|msg_cb]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|on_chat_message]] (function: belongs_to) — *Callback invoked when a new message arrives in the room.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|start]] (function: belongs_to) — *Registers the agent message consumer loop.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|stop]] (function: belongs_to) — *Clean shut down.*
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|think_and_respond]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
