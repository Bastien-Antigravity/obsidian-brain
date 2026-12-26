---
source: obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:55:38.733160
---

# Mirror: yaml_seeder.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py`.

> **Essential Process**:
> Filesystem writers, standalone.yaml profile generation, isolated repo-control JSON seeding, and workspace Cargo/Go resolution config generation for scaffold_new_brain.py.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/memory/postgres_store.py.md|add]] (function: calls) — *Persists a new message turn to the database.*

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/vault_seeder.py.md|vault_seeder.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/vault_seeder.py.md|vault_seeder.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|_build_full_capabilities_yaml]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|_scan_root_for_crates]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|_seed_workspace_cargo_config]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|_seed_workspace_go_work]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|create_file]] (function: belongs_to) — *Creates a file with parent directory creation, respecting dry-run mode.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|create_symlink]] (function: belongs_to) — *Creates a symbolic link, respecting dry-run mode.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|generate_sandbox_standalone_yaml]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|seed_domain_repo_control]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/yaml_seeder.py.md|seed_sandbox_repo_control]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
