---
source: obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py
workspace: 08-Squad-Agent
type: code-mirror
status: auto-generated
last_sync: 2026-12-21T17:46:17.510047+00:00
---

# Mirror: fleet_audit.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py`.

> **Essential Process**:
> Unified Polyglot Fleet Compliance Orchestrator (`fleet-audit` / `./fleet.sh audit`). Executes all 5 deterministic mechanical compliance gates in a single pass while strictly separating hard ERRORs (exit 1) from evolutionary ADVISORIES (exit 0): 1. Code Compliance (`validate-compliance`): Headers, ports, hosts, schemas, manifests, toolbox bypass. 2. Dead-Code Audit (`audit-dead-code`): Go staticcheck U1000 + Rust cargo dead_code + Python ruff F401/F811/F841. 3. Debloat Audit (`debloat-audit`): Differential AST anti-defensive / concurrency-bloat checks. 4. Architecture Audit (`audit-architecture`): SoC ring DAG, Tier 0-4 DAG, Config/secret parity, 0-removed-tests. 5. Toolbox Governance (`audit-toolbox`): Bypass enforcement, polyglot SDK parity & Rule-of-Three promotion radar.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|_print_gate_errors]] (function: belongs_to) — *Prints detailed error diagnostics for any failing audit gate.*
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|_run_compliance_gate]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|_run_debloat_gate]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|_run_secret_leak_gate]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|main]] (function: belongs_to)
- [[obsidian-brain/08-Squad-Agent/src/auditing/fleet_audit.py.md|run_fleet_audit]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
