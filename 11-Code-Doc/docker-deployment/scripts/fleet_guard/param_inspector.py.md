---
source: docker-deployment/scripts/fleet_guard/param_inspector.py
workspace: docker-deployment
type: code-mirror
status: auto-generated
last_sync: 2026-10-01 01:10:01.865648
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: param_inspector.py

## 📝 Description
Automatically generated mirror for `docker-deployment/scripts/fleet_guard/param_inspector.py`.

> **Essential Process**:
> Bastien-Antigravity Fleet Guard — Parameter Inspector. Audits critical configuration parameters across `native.yaml` (`local.*` and `capabilities.*`) and OS environment variables, enforcing the zero-`.env`-files policy and verifying `ENC(...)` RSA decryption. External boundary failure policy: Report structured `CheckStatus.FAILED` / `WARNING` records.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|PARAM_SPECS]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|_ENC_EXACT_RE]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|_ENV_TEMPLATE_RE]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|_SENSITIVE_KEY_RE]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|_atomic_write_text]] (function: belongs_to) — *Atomically writes UTF-8 text to target_path via sibling .tmp + os.replace.*
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|_encrypt_json_node]] (function: belongs_to)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|_is_enc_token]] (function: belongs_to) — *Returns True when value is already wrapped in an exact ENC(...) ciphertext envelope.*
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|audit_parameters]] (function: belongs_to)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|auto_migrate_external_secret_stores]] (function: belongs_to)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|extract_yaml_value]] (function: belongs_to) — *Extracts a scalar value at a dotted nested key path respecting YAML section & indentation boundaries.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
