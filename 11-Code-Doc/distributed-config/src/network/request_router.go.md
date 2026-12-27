---
source: distributed-config/src/network/request_router.go
workspace: distributed-config
type: code-mirror
status: auto-generated
last_sync: 2026-12-14T00:39:48.700117+00:00
---

# Mirror: request_router.go

## 📝 Description
Automatically generated mirror for `distributed-config/src/network/request_router.go`.

> **Essential Process**:
> Correlates multiplexed RPC requests and responses by request_id across a single per-connection reader loop, managing active connection lifecycles and immediate caller wakeup on disconnect or shutdown. Boundary Failure Policy: Fails all pending requests tied to a closed connection immediately and ignores unmatched/late responses.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/src/network/client.go.md|Client.Close]] (method: calls) — *Close cancels pending requests, closes the active socket, and awaits reader/supervisor exit.*
- [[distributed-config/src/network/client.go.md|client.go]] (same_package)
- [[distributed-config/src/network/request_router.go.md|clientConn.close]] (method: defines_method)
- [[distributed-config/src/network/request_router.go.md|requestRouter.deliver]] (method: defines_method)
- [[distributed-config/src/network/request_router.go.md|requestRouter.failAll]] (method: defines_method)
- [[distributed-config/src/network/request_router.go.md|requestRouter.failForConn]] (method: defines_method)
- [[distributed-config/src/network/request_router.go.md|requestRouter.nextID]] (method: defines_method)
- [[distributed-config/src/network/request_router.go.md|requestRouter.register]] (method: defines_method)
- [[distributed-config/src/network/request_router.go.md|requestRouter.remove]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[distributed-config/distconf/python/distconf/client.py.md|client.py]] (calls)
- [[distributed-config/src/facade/config_facade.go.md|config_facade.go]] (imports)
- [[distributed-config/src/network/client.go.md|client.go]] (calls)
- [[distributed-config/src/network/client.go.md|client.go]] (same_package)
- [[distributed-config/src/network/request_router.go.md|clientConn.close]] (method: belongs_to)
- [[distributed-config/src/network/request_router.go.md|clientConn]] (struct: belongs_to)
- [[distributed-config/src/network/request_router.go.md|clientConn]] (struct: defines_method)
- [[distributed-config/src/network/request_router.go.md|generateClientPrefix]] (function: belongs_to) — *on every RPC without invoking crypto/rand syscalls on the hot path.*
- [[distributed-config/src/network/request_router.go.md|pendingRequest]] (struct: belongs_to)
- [[distributed-config/src/network/request_router.go.md|requestResult]] (struct: belongs_to)
- [[distributed-config/src/network/request_router.go.md|requestRouter.deliver]] (method: belongs_to)
- [[distributed-config/src/network/request_router.go.md|requestRouter.failAll]] (method: belongs_to)
- [[distributed-config/src/network/request_router.go.md|requestRouter.failForConn]] (method: belongs_to)
- [[distributed-config/src/network/request_router.go.md|requestRouter.nextID]] (method: belongs_to)
- [[distributed-config/src/network/request_router.go.md|requestRouter.register]] (method: belongs_to)
- [[distributed-config/src/network/request_router.go.md|requestRouter.remove]] (method: belongs_to)
- [[distributed-config/src/network/request_router.go.md|requestRouter]] (struct: belongs_to) — *requestRouter correlates in-flight RPC callers by request_id across the single reader loop.*
- [[distributed-config/src/network/request_router.go.md|requestRouter]] (struct: defines_method) — *requestRouter correlates in-flight RPC callers by request_id across the single reader loop.*
- [[distributed-config/src/network/request_router.go.md|responseMatchesLegacyCmd]] (function: belongs_to)
- [[distributed-config/src/strategies/cloud.go.md|cloud.go]] (imports)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
