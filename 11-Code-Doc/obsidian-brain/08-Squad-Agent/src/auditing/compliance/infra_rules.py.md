---
source: obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:55:38.709882
---

# Mirror: infra_rules.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py`.

> **Essential Process**:
> Infrastructure and test-isolation compliance rules auditing Dockerfiles, GitHub Actions workflows, Zone 1 unit test isolation, prohibited literal /.dockerenv checks, and microservice-toolbox bypass governance.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/__init__.py.md|__init__.py]] (imports)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_ABS_PATH_EXACT_NAMES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_ABS_PATH_VAR_PREFIXES]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_DISTCONF_CLOUD_ALLOWED_ENVS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_DISTCONF_ENV_CALL_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_DISTCONF_FALLBACK_LITERAL_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_DISTCONF_PURE_SUBDIRS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_DISTCONF_STRICT_LOGGER_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_FLEX_LOGGER_ENV_CALL_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_FLEX_LOGGER_FORBIDDEN_LITERAL_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_FLEX_LOGGER_PATHS_ALLOWED_ENVS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_NATS_RAW_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_SIGNAL_RAW_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_SPEC_WIRE_RAW_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_TIER0_FORBIDDEN_ENV_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_TOOLBOX_BYPASS_EXEMPT_PARTS]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_TOOLBOX_FORBIDDEN_ENV_OR_FALLBACK_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_expr_looks_like_chunk_abs_source_path]] (function: belongs_to) — *Detects explicit absolute paths, URLs, or .resolve()/abspath() calls assigned to ChunkMetadata.source_path.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_expr_looks_like_unvalidated_abs_path]] (function: belongs_to) — *Detects AST expressions that carry raw/absolute filesystem paths into relative path fields.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_is_abs_path_name]] (function: belongs_to) — *Returns True when an identifier represents an absolute or unvalidated filesystem path.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_line_has_safe_ignore]] (function: belongs_to) — *Checks whether line_num or the immediately preceding line carries a 'safe:ignore' annotation.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|_python_docstring_lines]] (function: belongs_to) — *Returns 1-based line numbers belonging exclusively to Python docstrings.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_dependabot_impl]] (function: belongs_to) — *Audits .github/dependabot.yml files for governance headers and coordinated gomod ignore rules.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_dockerenv_prohibited_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_dockerfile_impl]] (function: belongs_to) — *Audits a Dockerfile for baseline runtime pinning, OCI labels, and lockfile-reproducible builds.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_github_workflow_impl]] (function: belongs_to) — *Audits .github/workflows/*.yml files for governance headers and centralized workflow delegation.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_relative_source_path_safety_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_tier0_pure_config_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_tier1_distconf_dynamism_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_tier2_flexible_logger_dynamism_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_tier2_toolbox_dynamism_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_toolbox_bypass_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/infra_rules.py.md|audit_unit_test_isolation_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/validate_compliance.py.md|validate_compliance.py]] (calls)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
