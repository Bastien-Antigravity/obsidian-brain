---
source: microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp
workspace: microservice-toolbox
type: code-mirror
status: auto-generated
last_sync: 2026-09-18 19:06:08.611471
microservice: microservice-toolbox
tags:
- '#service/microservice-toolbox'
- '#type/code-mirror'
- '#state/auto-generated'
- '#zone/3-fleet'
---

# Mirror: Logger.hpp

## 📝 Description
Automatically generated mirror for `microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp`.

> **Essential Process**:
> Top-level C++17 logger facade re-exporting the 11-level non-owning Logger interface, automatic SourceLocation capture, and header-only UniLogAdapter. Failure Policy: Returns shared NoOpLogger singleton on nullptr; UniLogAdapter safely forwards call-site metadata to any UniLog-compatible backend.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Critical]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Debug]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Error]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Info]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Logon]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Logout]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Report]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Schedule]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Stream]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Trade]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.UniLogAdapter]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Warning]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.dispatch]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|Logger.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|SourceLocation]] (struct: calls)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/conn_manager/NetworkManager.hpp.md|NetworkManager.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/lifecycle/LifecycleManager.hpp.md|LifecycleManager.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|EnsureSafeLogger]] (function: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|MICROSERVICE_TOOLBOX_LOGGER_LOGGER_HPP]] (macro: belongs_to) — *ifndef MICROSERVICE_TOOLBOX_LOGGER_LOGGER_HPP*
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Critical]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Debug]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Error]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Info]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Logon]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Logout]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Report]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Schedule]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Stream]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Trade]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.UniLogAdapter]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.Warning]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter.dispatch]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|UniLogAdapter]] (class: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/spec/spec.hpp.md|spec.hpp]] (imports)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
