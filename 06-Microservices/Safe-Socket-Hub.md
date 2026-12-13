---
microservice: safe-socket
type: service-hub
status: active
tags:
- '#service/safe-socket'
- '#type/service-hub'
- '#state/active'
- '#zone/3-fleet'
---
# 🌐 Service Hub: Safe-Socket

*Foundational Networking Layer: Framed TCP, TLS / Dual-Mode `auto-hello`, UDP / Ordered RUDP, and Shared Memory (Go core + C ABI v1 for Python, Rust, C++17, and VBA).*

## 🔗 Knowledge Map
- **Code Repository**: [📂 safe-socket](https://github.com/Bastien-Antigravity/safe-socket)
- **ADRs**:
  - [[ADR-001-Safe-Socket-Protocol|ADR-001: Custom TCP Protocol]]
  - [[ADR-003-Safe-Socket-Handshake-Isolation-And-Hybrid-Timeouts|ADR-003: Handshake Isolation & Hybrid Timeouts]]
- **Behavior Specs**:
  - [[FEAT-000-Connection-Lifecycle]]
  - [[FEAT-001-Connection-Establishment]]
  - [[FEAT-002-Framing-Protocol]]
  - [[FEAT-003-Deadline-Management]]
  - [[FEAT-004-Identity-Handshake]]
  - [[FEAT-005-Shared-Memory-Transport]]
  - [[FEAT-006-Graceful-Shutdown]]
  - [[FEAT-007-Reconnection-Strategy]]
  - [[FEAT-008-Resource-Boundaries]]
  - [[FEAT-009-Auto-Hello-And-WireTap-Telemetry]]

## 🛠️ Squad Assignment
- **Lead Developer**: [[07-Core-KMS/Role-Prompts/03-Developer/Prompt-Lead-Developer|Lead-Dev]]
- **Primary Specialist**: [[07-Core-KMS/Role-Prompts/03-Developer/Squad/Go-Systems-Specialist|Go-Systems]]
- **Performance Specialist**: [[CPP-Low-Latency-Specialist|CPP-Low-Latency]]

## 📊 Live Governance Dashboard
> [!info] Open Specifications
> ```dataview
> TABLE status, feature_id as "ID"
> FROM "02-Business-BDD/02-Behavior-Specs/safe-socket"
> WHERE type = "behavior-spec"
> SORT feature_id ASC
> ```
