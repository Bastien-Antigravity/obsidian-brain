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
- [[docker-deployment/scripts/fleet_guard/crypto_validator.py.md|crypto_validator.py]] (imports)
- [[docker-deployment/scripts/fleet_guard/crypto_validator.py.md|crypto_validator.py]] (same_package)
- [[docker-deployment/scripts/fleet_guard/crypto_validator.py.md|decrypt_rsa]] (function: calls) — *Decrypt an ENC(...) ciphertext string using the RSA private key.*
- [[docker-deployment/scripts/fleet_guard/models.py.md|ParamAudit]] (class: calls)
- [[docker-deployment/scripts/fleet_guard/models.py.md|models.py]] (imports)
- [[docker-deployment/scripts/fleet_guard/models.py.md|models.py]] (same_package)

### 🔌 Consumers (Inbound)
- [[docker-deployment/scripts/fleet_guard/__init__.py.md|__init__.py]] (imports)
- [[docker-deployment/scripts/fleet_guard/engine.py.md|engine.py]] (calls)
- [[docker-deployment/scripts/fleet_guard/engine.py.md|engine.py]] (imports)
- [[docker-deployment/scripts/fleet_guard/engine.py.md|engine.py]] (same_package)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|PARAM_SPECS]] (constant: belongs_to)
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|audit_parameters]] (function: belongs_to) — *Audits all sensitive and required ecosystem parameters.*
- [[docker-deployment/scripts/fleet_guard/param_inspector.py.md|extract_yaml_value]] (function: belongs_to) — *Extracts a scalar value at a dotted nested key path from raw YAML text.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
