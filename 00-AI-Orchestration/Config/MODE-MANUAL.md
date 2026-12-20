---
microservice: ecosystem-core
type: configuration
status: active
active_mode: 4
active_client: antigravity
tags:
- '#zone/0-orchestration'
- '#service/ecosystem-core'
- '#type/configuration'
- '#state/active'
---
# 🕹️ AI Operating Manual: Multi-Mode Governance Protocols

This document defines the canonical operating modes for AI agents across `obsidian-brain` and external Zero-Mixing Domain Workspaces. Across all modes, `07-Core-KMS` remains write-protected from unapproved automated mutation (`access_matrix.yaml`).

## 🛡️ Mode 1: Spec-First (Default Production Engineering)
- **Purpose**: High-reliability microservice and SDK development driven by approved behavioral contracts.
- **Gatekeeping Rule**: Author or verify the Gherkin behavior specification (`02-Business-BDD/02-Behavior-Specs/<service>/FEAT-*.md`) and `ExchangeContract` definitions before modifying production source code.
- **Verification**: Requires passing Zone-1 standalone unit + adversarial tests and `validate-compliance --strict-imports --strict-lean`.

## 🧪 Mode 2: Free-Labs (Rapid Prototyping & Spikes)
- **Purpose**: Exploratory benchmarking, external reference comparison, and isolated proof-of-concept spikes inside `04-Rapid-Prototyping/EXP-XXX-*`.
- **Gatekeeping Rule**: Laboratory experiments never mutate base L1/L2 production repositories directly; validated designs graduate to Mode 1 via an `EXP-XXX` merge proposal.

## 🛰️ Mode 3: Fleet-Commander (Multi-Repository Sync & Release Ops)
- **Purpose**: Cross-repository version alignment (`VERSION.txt`), CI/CD workflow synchronization (`master-ci.yml` / `master-docker-publish.yml`), inventory updates, and coordinated branch checkpoints.
- **Gatekeeping Rule**: Atomic fleet operations halt immediately on the first repository build, test, or compliance failure.

## 🥷 Mode 4: Direct-Action (Everyday Default, Surgical Fixes & Auto-Repair)
- **Purpose**: Everyday solo-developer workflow for targeted bugfixes, single-service internal refactors, test/compliance maintenance, and incident remediation (`AutoRepairCoordinator`) with full cross-zone visibility (`00`–`09`), still enforcing `07-Core-KMS` write protection and full post-edit test/compliance verification.

---

## ⚖️ Proportional Risk & Verification Routing Matrix

| Task Scope | Active Mode | Required Ceremony & Verification |
| :--- | :--- | :--- |
| **Surgical bugfix, single-service internal refactor, test/audit hardening (`<= 4` coherent files, no wire/API contract change)** | **Mode 4 (`Direct-Action`)** *(Everyday Default)* | State an upfront **Explicit Verification Contract** (exact Zone-1 test command + `validate-compliance --staged` and pass criteria), implement directly, run tests & compliance. |
| **New capability, wire/API/Cap'n Proto/Protobuf `ExchangeContract` change, DB schema migration, or complex stateful business logic** | **Mode 1 (`Spec-First`)** | Author or verify frozen Gherkin `02-Business-BDD/02-Behavior-Specs/<service>/FEAT-*.md`, check architecture & blast radius, implement, verify tests & docs. |
| **Isolated prototype, benchmark, external repo/URL spike** | **Mode 2 (`Free-Labs`)** | Strictly inside `04-Rapid-Prototyping/EXP-XXX-*`; never mutate L1/L2 production repos directly (`02-Business-BDD` and `05-Fleet-Operation` firewalled). |
| **Cross-repository release, Tier 0–2 library rollout, CI/lockfile sync** | **Mode 3 (`Fleet-Commander`)** | Inspect cross-repo blast radius (`gopls` / RAG code graph), coordinate via `./fleet.sh sync-deps`, `./fleet.sh audit --fleet`, and `./fleet.sh push`. |
