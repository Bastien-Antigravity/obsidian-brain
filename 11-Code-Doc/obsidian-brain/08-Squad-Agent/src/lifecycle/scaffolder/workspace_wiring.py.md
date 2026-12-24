---
source: obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:55:38.749363
---

# Mirror: workspace_wiring.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py`.

> **Essential Process**:
> Workspace root discovery, go.work and .cargo/config.toml local-first registration, brain name resolution, and isolated sandbox/domain service registration helpers for the microservice scaffolder.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_microservice.py.md|scaffold_microservice.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|common.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|common.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|common.py]] (same_package)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_discover_rust_library_crates]] (function: belongs_to) — *Scans workspace_root for local Rust library crates (Cargo.toml + src/lib.rs).*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_get_logger]] (function: belongs_to) — *Lazily resolves the 08-Squad-Agent UniLog singleton from src.bootstrap.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_is_accessible_dir]] (function: belongs_to) — *Returns True when candidate is a stat-accessible directory.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_is_core_workspace]] (function: belongs_to) — *Returns True when target_dir resides inside the local core Bastien-Antigravity workspace.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_is_external_domain_workspace]] (function: belongs_to) — *Returns True when brain_dir is a domain vault inside an external domain workspace.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_is_valid_workspace]] (function: belongs_to) — *Returns True when candidate holds microservice-toolbox and fleet/workspace markers.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_register_in_cargo_config]] (function: belongs_to) — *Registers local Rust library crates in workspace_root / '.cargo' / 'config.toml'.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_register_in_go_work]] (function: belongs_to) — *Ensures a newly scaffolded Go microservice is registered in the workspace go.work file.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_resolve_brain_name]] (function: belongs_to) — *Resolves the concrete target knowledge brain directory name for ServiceSpec.DocLink.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_to_pascal_case]] (function: belongs_to) — *Converts a kebab/snake identifier into PascalCase.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|ensure_git_repo_initialized]] (function: belongs_to) — *Initializes a Git repository on the canonical 'develop' branch when missing.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|register_sandbox_service]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|resolve_workspace_root]] (function: belongs_to) — *Resolves the active workspace root dynamically without hardcoded folder names.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
