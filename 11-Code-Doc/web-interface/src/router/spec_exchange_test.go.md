---
source: web-interface/src/router/spec_exchange_test.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-11-07 12:21:44.820555
microservice: 08-Squad-Agent
tags:
- '#service/08-Squad-Agent'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: spec_exchange_test.go

## 📝 Description
Automatically generated mirror for `web-interface/src/router/spec_exchange_test.go`.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/mfe/registry.go.md|NewRegistry]] (function: calls) — *NewRegistry instantiates a new Registry, loading existing services from disk.*
- [[web-interface/src/mfe/registry.go.md|Registry.EnsureFoundationalServices]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.RegisterHandlers]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|registry.go]] (imports)
- [[web-interface/src/router/dynamic.go.md|BuildServiceRegistry]] (function: calls)
- [[web-interface/src/router/dynamic.go.md|dynamic.go]] (same_package)
- [[web-interface/src/router/mesh_topology.go.md|BuildMeshTopology]] (function: calls) — *BuildMeshTopology generates the authoritative, dynamic interservice topology graph.*
- [[web-interface/src/router/mesh_topology.go.md|mesh_topology.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/src/router/spec_exchange_test.go.md|TestSpecExchangeDynamicConfigOverride_BaseEcosystemServices]] (function: belongs_to) — *with ZERO hardcoded static literals.*
- [[web-interface/src/router/spec_exchange_test.go.md|TestSpecExchangeEndToEnd_RegistrationAvailabilityAndUsage]] (function: belongs_to) — *and authoritative exchange links) with ZERO hardcoded fallbacks or overrides.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
