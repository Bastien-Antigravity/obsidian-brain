---
source: obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:55:38.730678
---

# Mirror: manifest_rules.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py`.

> **Essential Process**:
> Polyglot build manifest compliance rules blocking local filesystem path pollution across go.mod, Cargo.toml, pyproject.toml, requirements*.txt, and CMakeLists.txt, enforcing exact Go subversion parity (CANONICAL_GO_VERSION), retired Python tool bans, and Python manifest dependency completeness via AST import scanning, plus go.mod auto-fix.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|CANONICAL_GO_VERSION]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|_BASTIEN_GIT_URL_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|_HEX_SHA40_RE]] (constant: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|_audit_python_manifest_completeness]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|_collect_required_imports_from_ast]] (function: belongs_to) — *Collects unconditional import module identifiers from a Python AST, skipping optional/TYPE_CHECKING blocks.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|_is_optional_import_try]] (function: belongs_to) — *Returns True if an AST Try block catches ImportError, ModuleNotFoundError, Exception, or bare except.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|_normalize_dist_name]] (function: belongs_to) — *Normalizes a PEP 503 Python distribution name for case- and separator-insensitive matching.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|_parse_declared_python_dists]] (function: belongs_to) — *Extracts normalized PEP 503 distribution names declared in requirements*.txt or pyproject.toml.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|_visit]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|audit_cargo_toml_impl]] (function: belongs_to) — *Audits a Cargo.toml file for local filesystem path dependencies in dependency or [patch] sections.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|audit_cmake_lists_impl]] (function: belongs_to) — *Audits a service CMakeLists.txt for local path pollution that breaks standalone CI/Docker builds.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|audit_go_mod_impl]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|audit_python_manifest_impl]] (function: belongs_to) — *Audits pyproject.toml and requirements*.txt manifests for local paths, unpinned refs, retired tools, and missing deps.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|fix_go_mod_impl]] (function: belongs_to) — *Safely strips local filesystem replace directives and aligns go.mod to CANONICAL_GO_VERSION.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/compliance/manifest_rules.py.md|is_external_local_path]] (function: belongs_to) — *Returns True if a manifest path escapes the repository root or uses an absolute/Windows path.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
