---
source: obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:56:03.282267
---

# Mirror: fleet_compliance_tools.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py`.

> **Essential Process**:
> Fleet Git orchestration, deterministic coding/architecture standard retrieval, and mechanical code compliance audit MCP tools.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/09-RAG-Engine/src/core/workspace_registry.py.md|resolve_vault_root]] (function: calls) — *Resolves the Obsidian vault root directory for the given brain_id (defaults to primary).*
- [[obsidian-brain/09-RAG-Engine/src/core/workspace_registry.py.md|resolve_workspace_root]] (function: calls) — *Resolves the workspace root directory for the given brain_id (defaults to primary).*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|_load_arch_docs]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|_load_coding_docs]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|_resolve_squad_python_and_main]] (function: belongs_to) — *Resolves 08-Squad-Agent's virtualenv Python binary (fallback to current interpreter) and main.py.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|_run]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|get_architecture_standard]] (function: belongs_to) — *Retrieve authoritative architectural standards for a specific ecosystem category (ports, config, networking, docker, ...*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|get_coding_standard]] (function: belongs_to) — *Retrieve authoritative, unabridged coding standards for a specific programming language (go, rust, python, cpp, vba).*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|get_fleet_status]] (function: belongs_to) — *Audit Git status, branch, clean/dirty state, and ahead/behind commit counts across the fleet or for a target repo.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|sync_fleet]] (function: belongs_to) — *Perform atomic pull, submodule updates, and push across the fleet or for a target repo.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|validate_code_compliance]] (function: belongs_to) — *Mechanically audits a source code file or directory against ecosystem invariants (Triple-Block header, section divide...*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fleet_compliance_tools.py.md|vault_sync]] (function: belongs_to) — *Perform an atomic sync of obsidian-brain submodules and parent pointer.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
