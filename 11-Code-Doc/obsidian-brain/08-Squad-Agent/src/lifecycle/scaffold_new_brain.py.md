---
source: obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:37.724952
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: scaffold_new_brain.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py`.

> **Essential Process**:
> Scaffolds a new Bastien-Antigravity ecosystem directory or external domain workspace by orchestrating port allocation, YAML/repo-control seeding, vault/workspace template generation, IDE skill baking, optional Docker satellite launch, and 09-RAG-Engine registration/purge.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|execute]] (function: calls) — *Implements Command interface to run a quick mock verification check.*
- [[obsidian-brain/08-Squad-Agent/src/core/controller.py.md|main]] (function: calls) — *Entry point for mock verification command run.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/vault_seeder.py.md|bake_satellite_squad_skills]] (function: calls) — *Runs convert-agents inside the newly scaffolded satellite brain to bake IDE skills.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/vault_seeder.py.md|seed_satellite_brain_files]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/brain_templates/vault_seeder.py.md|seed_workspace_files]] (function: calls)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_microservice.py.md|scaffold_microservice.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_microservice.py.md|scaffold_microservice.py]] (same_package)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py.md|_register_workspace_with_rag]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py.md|_resolve_rag_base_url]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py.md|_resolve_rag_purge_url]] (function: belongs_to) — *Resolves the 09-RAG-Engine REST purge URL.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py.md|destroy_sandbox_brain]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py.md|launch_satellite_docker]] (function: belongs_to) — *Launches the newly scaffolded satellite brain squad-agent in Docker.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py.md|main]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py.md|scaffold_brain]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/scaffold_new_brain.py.md|scaffold_workspace]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
