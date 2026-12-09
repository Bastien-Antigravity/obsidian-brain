---
source: obsidian-brain/08-Squad-Agent/src/auditing/audit_dead_code.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-09T14:16:22.933603
---

# Mirror: audit_dead_code.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/08-Squad-Agent/src/auditing/audit_dead_code.py`.

> **Essential Process**:
> Polyglot Dead-Code Auditor for the Bastien-Antigravity ecosystem. Combines compiler-accurate dead-code detectors across Go, Rust, and Python while strictly avoiding noisy false positives on polymorphic signatures, cross-OS helpers, and SDK exports: - Go: staticcheck -checks=U1000 (unexported dead code) + optional deadcode RTA on Tier 3 binaries. - Rust: cargo check --all-targets with dead_code / unused_imports / unused_variables warnings. - Python: ruff F401/F811/F841 (with pure-AST fallback) + cross-file AST reachability advisories.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
