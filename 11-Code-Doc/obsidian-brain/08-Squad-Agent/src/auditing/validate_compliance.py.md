---
source: obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-10-13 02:56:37.777762
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: validate_compliance.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py`.

> **Essential Process**:
> Mechanical Code Compliance and Architectural Invariant Auditor. Scans source code files across the Bastien-Antigravity fleet to verify strict adherence to: 1. Triple-Block Header Standard (ESSENTIAL PROCESS, DATA FLOW, KEY PARAMETERS) 2. Section Divider Standard (// --------- or # ---------) 3. Dynamic Port Invariant (No hardcoded canonical ports in production code) 4. Production Cleanliness Invariant (No test mocks, EnsureSafeLogger, or nil fallbacks in bin source) 5. Dynamic Host Invariant (No hardcoded 127.0.0.1 / localhost in capability connection logic) 6. Ecosystem Tooling Invariant (Entrypoints must use BootstrapService / bootstrap_microservice) 7. Observability Invariant (Zero bare print/println in production code) 8. Path Sovereignty Invariant (Zero legacy manual sys.path climbing) 9. SSoT Configuration Invariant (No direct parsing of standalone.yaml) 10. Dynamic Versioning Invariant (No manual directory loops for VERSION.txt) 11. Platform Schema SSoT Invariant (logger.capnp & notifier.capnp exclusively in microservice-toolbox; no legacy local schema imports) 12. Polyglot Local-First Workspace Resolution (Zero local filesystem path overrides in go.mod, Cargo.toml, pyproject.toml, requirements*.txt, or CMakeLists.txt) 13. Secret Invariant (Encrypted parameters, tokens, and passwords must never be logged in plaintext)

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_dependabot_impl]] (function: calls) — *Audits .github/dependabot.yml files for governance headers and coordinated gomod ignore rules.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_dockerenv_prohibited_impl]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_dockerfile_impl]] (function: calls) — *Audits a Dockerfile for baseline runtime pinning, OCI labels, and lockfile-reproducible builds.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_github_workflow_impl]] (function: calls) — *Audits .github/workflows/*.yml files for governance headers and centralized workflow delegation.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_relative_source_path_safety_impl]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_tier0_pure_config_impl]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_tier1_distconf_dynamism_impl]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_tier2_flexible_logger_dynamism_impl]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_tier2_toolbox_dynamism_impl]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_toolbox_bypass_impl]] (function: calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_unit_test_isolation_impl]] (function: calls)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|fleet_audit.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|fleet_audit.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|fleet_audit.py]] (same_package)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|ComplianceAuditor]] (class: belongs_to) — *Mechanical compliance scanner for code files.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|_AUDITING_DIR]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|_SQUAD_ROOT]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|_audit_cross_os_top_level_imports]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|_audit_dockerenv_prohibited]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|_audit_go_mod]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|_audit_gofmt]] (function: belongs_to) — *Runs a single batched gofmt -l check matching master-ci.yml formatting enforcement.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|_audit_unit_test_isolation]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|_is_external_local_path]] (function: belongs_to) — *Returns True if a manifest path escapes the repository root or uses an absolute/Windows path.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_cargo_toml]] (function: belongs_to) — *Audits a Cargo.toml file for local filesystem path dependencies.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_cmake_lists]] (function: belongs_to) — *Audits a service CMakeLists.txt for local path pollution.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_dependabot]] (function: belongs_to) — *Audits .github/dependabot.yml files for governance headers and coordinated gomod ignore rules.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_dockerfile]] (function: belongs_to) — *Audits a Dockerfile for runtime pinning, OCI labels, and go.work initialization.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_file]] (function: belongs_to) — *Audits a single source file and returns a list of detected violations.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_github_workflow]] (function: belongs_to) — *Audits .github/workflows/*.yml files for governance headers and master workflow delegation.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_path]] (function: belongs_to) — *Audits a path (file or recursive directory).*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_python_imports]] (function: belongs_to) — *Audits a Python source file for Bastien Granular Functional Imports and camelCase aliasing.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_python_manifest]] (function: belongs_to) — *Audits pyproject.toml and requirements*.txt manifests for local filesystem dependency paths.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|audit_staged]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|fix_go_mod]] (function: belongs_to) — *Safely strips local filesystem replace directives from go.mod.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|format_report]] (function: belongs_to) — *Formats violations list into human and agent readable report.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|main]] (function: belongs_to) — *CLI runner for standalone audit execution.*
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|fleet_commander.py]] (calls)
- [[obsidian-brain/08-Squad-Agent/src/fleet/fleet_commander.py.md|fleet_commander.py]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
