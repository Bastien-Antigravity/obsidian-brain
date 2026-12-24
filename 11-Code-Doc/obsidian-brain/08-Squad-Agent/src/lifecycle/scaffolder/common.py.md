---
source: obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py
workspace: 08-Squad-Agent
type: code-mirror
status: auto-generated
last_sync: 2026-11-26T19:45:04.169413
---

# Mirror: common.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py`.

> **Essential Process**:
> Shared filesystem helpers, workspace/Cargo/Go-work registration utilities, OpenMFE Web Component bundle builder, multi-stage Docker/CI/Makefile common file generator, and BDD specification emitter for Bastien-Antigravity microservice scaffolding.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|_is_core_workspace]] (function: calls) — *Returns True when target_dir resides inside the local core Bastien-Antigravity workspace.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|resolve_workspace_root]] (function: calls) — *Resolves the active workspace root dynamically without hardcoded folder names.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/workspace_wiring.py.md|workspace_wiring.py]] (imports)

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/docker/run.py.md|run.py]] (imports)
- [[docker-deployment/scripts/fleet.py.md|fleet.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_microservice.py.md|scaffold_microservice.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|_get_logger]] (function: belongs_to) — *Lazily resolves the 08-Squad-Agent UniLog singleton from src.bootstrap.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|create_file]] (function: belongs_to) — *Creates a file with parent directory creation, respecting dry-run mode.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|create_symlink]] (function: belongs_to) — *Creates a symbolic link, respecting dry-run mode.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|generate_bdd_spec]] (function: belongs_to) — *Generates the initial BDD behavior specification note in 02-Business-BDD and service spec in 06-Microservices.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|generate_common_files]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|load_fleet_ffi_shas]] (function: belongs_to) — *Loads canonical 40-char library commit SHAs from 08-Squad-Agent/fleet-ffi.lock with pinned defaults.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/common.py.md|render_fleet_ffi_lock]] (function: belongs_to) — *Renders canonical fleet-ffi.lock contents for scaffolded Python/C++ services.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/cpp_generator.py.md|cpp_generator.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/cpp_generator.py.md|cpp_generator.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/cpp_generator.py.md|cpp_generator.py]] (same_package)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/rust_generator.py.md|rust_generator.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/rust_generator.py.md|rust_generator.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffolder/rust_generator.py.md|rust_generator.py]] (same_package)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
