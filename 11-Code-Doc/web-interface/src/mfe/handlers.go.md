---
source: web-interface/src/mfe/handlers.go
workspace: web-interface
type: code-mirror
status: auto-generated
last_sync: 2026-12-04T06:57:18.324593
---

# Mirror: handlers.go

## 📝 Description
Automatically generated mirror for `web-interface/src/mfe/handlers.go`.

> **Essential Process**:
> Exposes HTTP REST handlers for OpenMFE registry operations (/api/v1/services, /api/v1/contracts, and /api/v1/register) with ETag caching, brain filtering, and SSRF/XSS-safe script URL validation. Failure Policy: Reject invalid methods (405) or unsafe/malformed payloads (400).

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/mfe/handlers.go.md|Registry.HandleGetContracts]] (method: defines_method) — *HandleGetContracts serves the ContractsEnvelope JSON published for a registered microservice.*
- [[web-interface/src/mfe/handlers.go.md|Registry.HandleList]] (method: defines_method) — *HandleList serves the ETag-negotiated, optionally IAM-filtered OpenMFE service list.*
- [[web-interface/src/mfe/handlers.go.md|Registry.RegisterHandlers]] (method: defines_method) — *RegisterHandlers binds the MFE endpoints to the HTTP ServeMux.*
- [[web-interface/src/mfe/handlers.go.md|Registry.handleList]] (method: defines_method)
- [[web-interface/src/mfe/handlers.go.md|Registry.handleRegister]] (method: defines_method)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls) — *Get looks up a registered service by name or tag (case-insensitive, flexible with hyphens/underscores/spaces).*
- [[web-interface/src/mfe/registry.go.md|Registry.List]] (method: calls) — *Sorted deterministically by Layer, Priority, Category, NavTitle, Name, and RegisteredAt.*
- [[web-interface/src/mfe/registry.go.md|Registry.RegisterExtended]] (method: calls) — *RegisterExtended registers a microservice with full extended metadata fields.*
- [[web-interface/src/mfe/registry.go.md|Registry.Unregister]] (method: calls) — *Unregister removes a service from the registry by name or tag, persisting changes immediately.*
- [[web-interface/src/mfe/registry.go.md|Registry.getAccessHooks]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.getAllowedPublicHosts]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.isStrictAllowlist]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|extractAllowedHost]] (function: calls)
- [[web-interface/src/mfe/registry.go.md|registry.go]] (same_package)

### 🔌 Consumers (Inbound)
- [[web-interface/src/mfe/handlers.go.md|Registry.HandleGetContracts]] (method: belongs_to) — *HandleGetContracts serves the ContractsEnvelope JSON published for a registered microservice.*
- [[web-interface/src/mfe/handlers.go.md|Registry.HandleList]] (method: belongs_to) — *HandleList serves the ETag-negotiated, optionally IAM-filtered OpenMFE service list.*
- [[web-interface/src/mfe/handlers.go.md|Registry.RegisterHandlers]] (method: belongs_to) — *RegisterHandlers binds the MFE endpoints to the HTTP ServeMux.*
- [[web-interface/src/mfe/handlers.go.md|Registry.handleList]] (method: belongs_to)
- [[web-interface/src/mfe/handlers.go.md|Registry.handleRegister]] (method: belongs_to)
- [[web-interface/src/mfe/handlers.go.md|Registry]] (struct: defines_method) — *RegisterHandlers binds the MFE endpoints to the HTTP ServeMux.*
- [[web-interface/src/mfe/handlers.go.md|isCGNATIP]] (function: belongs_to)
- [[web-interface/src/mfe/handlers.go.md|isValidDNSLabel]] (function: belongs_to)
- [[web-interface/src/mfe/handlers.go.md|isValidScriptURLWithPolicy]] (function: belongs_to)
- [[web-interface/src/mfe/handlers.go.md|isValidScriptURL]] (function: belongs_to)
- [[web-interface/src/mfe/handlers.go.md|parsePriority]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
