---
source: obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:55:38.698368
---

# Mirror: workspace_discovery.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py`.

> **Essential Process**:
> Provides domain workspace discovery, role slug normalization, fail-fast mutation boundary guards, and atomic synced file persistence for autonomous squad agents.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|base_agent.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/agents/base_agent.py.md|base_agent.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|_BLOCKED_WORKSPACE_ROOTS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|_PROTECTED_SANDBOX_FILENAMES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|_RESERVED_PRIMARY_BRAINS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|_infer_domain_vault_path]] (function: belongs_to) — *Infers the Obsidian vault root inside a registered domain workspace.*
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|_parse_extra_workspaces_env]] (function: belongs_to) — *Splits EXTRA_WORKSPACES supporting both comma and colon entry delimiters.*
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|_register]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|discover_registered_domain_workspaces]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|is_bastien_compliant_workspace]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|is_valid_domain_workspace]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|slugify_role_name]] (function: belongs_to) — *Normalizes a prompt stem or role label into a canonical lowercase slug.*
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|translate_workspace_path]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|validate_mutation_target]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/agents/workspace_discovery.py.md|write_atomic_synced]] (function: belongs_to) — *Atomically persists file contents via .tmp write + fsync + Path.replace with guaranteed cleanup.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|controller.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|controller.py]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
