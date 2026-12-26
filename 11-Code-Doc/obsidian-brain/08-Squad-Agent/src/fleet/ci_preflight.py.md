---
source: obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py
workspace: 08-Squad-Agent
type: code-mirror
status: auto-generated
last_sync: 2026-12-24T14:30:56.521385+00:00
---

# Mirror: ci_preflight.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py`.

> **Essential Process**:
> CI-Aligned Polyglot Pre-Commit and Pre-Push Unit Test Preflight Engine. Executes the exact unit test, vet, and lint verification commands enforced by 05-Fleet-Operation/.github/workflows/master-ci.yml locally before commits or pushes (Go GOWORK=off go vet + go test -race, Python ruff F811/F821 + pytest with exit-5 guard or scripts/tests unittest, Rust cargo test --locked, and C/C++ CTest / Makefile test).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|fleet_audit.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|fleet_audit.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_DEFAULT_TIMEOUT_SEC]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_SKIP_DIR_NAMES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_build_clean_preflight_env]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_discover_cpp_dirs]] (function: belongs_to) — *Discovers testable C/C++ project directories matching master-ci.yml CPP discovery.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_discover_local_ffi_dirs]] (function: belongs_to) — *Discovers directories inside repo_path (depth <= 3) containing compiled CGO shared libraries.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_discover_python_dirs]] (function: belongs_to) — *Discovers unique Python manifest directories matching master-ci.yml discovery.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_has_python_test_files]] (function: belongs_to) — *Returns True if mod_dir contains a tests/ directory or any test_*.py / *_test.py files.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_resolve_python_and_ruff]] (function: belongs_to) — *Resolves the project virtualenv Python interpreter and ruff executable when available.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_run_cpp_preflight]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_run_go_preflight]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_run_preflight_cmd]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_run_python_preflight]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_run_rust_preflight]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|_tail_output]] (function: belongs_to) — *Returns a compact tail snippet combining stderr and stdout for failure diagnostics.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/ci_preflight.py.md|run_repo_ci_preflight]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|fleet_commander.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|fleet_commander.py]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
