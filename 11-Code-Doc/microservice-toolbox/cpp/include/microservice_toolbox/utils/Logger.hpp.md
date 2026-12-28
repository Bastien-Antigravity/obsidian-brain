---
microservice: microservice-toolbox
type: note
status: active
tags:
- '#service/microservice-toolbox'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp`.

> **Essential Process**:
> Canonical 11-level non-owning Logger interface for C++17 with automatic call-site source-location capture (__builtin_FILE, __builtin_LINE, __builtin_FUNCTION) across std::shared_ptr<Logger> polymorphism. Failure Policy: Returns shared zero-alloc NoOpLogger singleton on nullptr.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Critical]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Debug]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Error]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Info]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Logon]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Logout]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Report]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Schedule]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Stream]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Trade]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Warning]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|SourceLocation.SourceLocation]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Critical]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Debug]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Error]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Info]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Logon]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Logout]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Report]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Schedule]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Stream]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Trade]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Warning]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.hpp]] (calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|Logger.hpp]] (calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/logger/Logger.hpp.md|Logger.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/notification/NotificationClient.hpp.md|NotificationClient.hpp]] (calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/notification/NotificationClient.hpp.md|NotificationClient.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/trace/MissionTrace.hpp.md|MissionTrace.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|DeriveCppModule]] (function: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|EnsureSafeLogger]] (function: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|Logger]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|MICROSERVICE_TOOLBOX_UTILS_LOGGER_HPP]] (macro: belongs_to) — *ifndef MICROSERVICE_TOOLBOX_UTILS_LOGGER_HPP*
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|MT_BUILTIN_FILE]] (macro: belongs_to) — *if defined(__clang__) || defined(__GNUC__) || (defined(_MSC_VER) && _MSC_VER >= 1927)*
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|MT_BUILTIN_FUNC]] (macro: belongs_to) — *define MT_BUILTIN_LINE __builtin_LINE()*
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|MT_BUILTIN_LINE]] (macro: belongs_to) — *define MT_BUILTIN_FILE __builtin_FILE()*
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Critical]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Debug]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Error]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Info]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Logon]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Logout]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Report]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Schedule]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Stream]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Trade]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger.Warning]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|NoOpLogger]] (class: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|SourceLocation.SourceLocation]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|SourceLocation]] (struct: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|SourceLocation]] (struct: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Critical]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Debug]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Error]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Info]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Logon]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Logout]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Report]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Schedule]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Stream]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Trade]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger.Warning]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|StdOutLogger]] (class: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/utils/Logger.hpp.md|kDefaultNoOp]] (constant: belongs_to)
<!-- SYNC:END -->
