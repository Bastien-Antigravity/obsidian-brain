---
source: obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:37.736009
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: install_git_hooks.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py`.

> **Essential Process**:
> Installs fleet-wide pre-commit, pre-push (with Raw-Push Guard), and vault post-commit/post-merge Git hooks across obsidian-brain and all repositories listed in inventory.json.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|_HOOK_MARKER]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|_LEGACY_BASTIEN_SIGNATURES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|_LOCAL_HOOK_CHAIN_SNIPPET]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|_RESOLVE_SQUAD_SNIPPET]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|_add]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|build_hooks_map]] (function: belongs_to) — *Constructs POSIX hook script contents for either obsidian-brain or a microservice repository.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|discover_fleet_repositories]] (function: belongs_to) — *Loads existing Git repository roots from inventory.json alongside obsidian-brain.*
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|install_fleet_hooks]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|install_hooks]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|main]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/lifecycle/install_git_hooks.py.md|resolve_git_hooks_dir]] (function: belongs_to) — *Resolves the Git hooks directory using git rev-parse (handles submodules and worktrees).*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
