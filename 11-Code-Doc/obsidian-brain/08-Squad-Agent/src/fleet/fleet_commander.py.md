---
source: obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:34.759841
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: fleet_commander.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py`.

> **Essential Process**:
> Fleet Commander - Unified Fleet Git, Synchronization, and Architectural Compliance. Native first-class Engine Room orchestrator in 08-Squad-Agent.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|ComplianceAuditor]] (class: calls) — *Mechanical compliance scanner for code files.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_file]] (function: calls) — *Audits a single source file and returns a list of detected violations.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|main]] (function: calls) — *CLI runner for standalone audit execution.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|validate_compliance.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|ci_preflight.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|run_repo_ci_preflight]] (function: calls)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|FleetCommander]] (class: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_GIT_REMOTE_SUBCOMMANDS]] (constant: belongs_to) — *Git subcommands that perform HTTPS remote operations and consume GitHub credentials.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_audit_worktree_safety]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_collect_upstream_develop_shas]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_dispatch_action]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_find_repo_manifests]] (function: belongs_to) — *Finds manifest files up to depth 3 while ignoring scratch, integration, and archive trees.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_load_inventory]] (function: belongs_to) — *Loads repository paths from inventory.json and populates compliance exclusions.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_log]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_match_active_repos]] (function: belongs_to) — *Matches inventory repositories to active workspace names, expanding vault submodules when the vault is active.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_push_with_rebase_fallback]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_resolve_active_workspaces]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_run_command]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_sort_repos_topologically]] (function: belongs_to) — *Orders repositories by dynamically computed dependency tier (libraries -> services -> vault -> sandbox).*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_step]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_sync_repo_go_manifests]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_sync_repo_python_and_ffi_locks]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_sync_repo_rust_lockfiles]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|_validate_tag_matches_version]] (function: belongs_to) — *Validates that self.tag matches VERSION.txt (v<semver>) when VERSION.txt exists.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|audit_code_and_tests]] (function: belongs_to) — *Runs fast mechanical compliance on modified files and enforces 0-removed-tests non-regression.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|audit_docs]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|audit_isolation_zone]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|execute_fleet_push]] (function: belongs_to) — *Main execution loop for mass git operations with Sovereignty compliance audits.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|execute_fleet_status]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|execute_fleet_sync]] (function: belongs_to) — *Pulls latest changes on develop branch and pushes if ahead, strictly skipping dirty repos.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|execute_github_sync]] (function: belongs_to) — *Idempotently syncs GitHub repository descriptions, topics, and optional FLEET_ACCESS_TOKEN.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|execute_sync_deps]] (function: belongs_to) — *Synchronizes Go go.mod/go.sum and Rust Cargo.lock pins across target repositories.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|execute_vault_sync]] (function: belongs_to) — *Performs atomic synchronization across all obsidian-brain submodules and parent pointer.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|main]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|sync_repo_dependencies]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|validate_architecture]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|verify_repo_unit_tests]] (function: belongs_to) — *Executes CI-aligned polyglot unit tests locally before committing or pushing.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
