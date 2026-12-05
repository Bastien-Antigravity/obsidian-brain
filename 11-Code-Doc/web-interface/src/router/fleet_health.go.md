---
source: web-interface/src/router/fleet_health.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:20.246592
---

# Mirror: fleet_health.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/fleet_health.go`.

> **Essential Process**:
> Probes ecosystem service health concurrently via WireTap heartbeats and fast 350ms TCP dials, resolving split-horizon Docker/native endpoints from AppConfig and OpenMFE ServiceSpecs with a 2-second coalescing cache. Failure Policy: Fail closed per unreachable node (Online=false) without blocking fleet probe.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- None detected
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
