---
microservice: universal-logger
type: note
status: active
tags:
- '#service/universal-logger'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `universal-logger/unilog/cpp/test_unilog.cpp`.

> **Essential Process**:
> Unit test runner verifying C++ UniLog instantiation, configuration roundtrips, dynamic metadata, caller metadata propagation, and logging macros.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_CRITICAL]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_DEBUG]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_ERROR]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_INFO]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_LOGON]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_LOGOUT]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_REPORT]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_SCHEDULE]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_STREAM]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_TRADE]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UNILOG_WARNING]] (macro: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniLog.add_metadata]] (method: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniLog.get_config]] (method: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniLog.get_level]] (method: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniLog.log_with_metadata]] (method: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniLog.set_config]] (method: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniLog.set_level]] (method: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniLog.set_metadata]] (method: calls)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniversalLogger.hpp]] (imports)
- [[universal-logger/unilog/cpp/UniversalLogger.hpp.md|UniversalLogger.hpp]] (same_package)

### 🔌 Consumers (Inbound)
- [[universal-logger/unilog/cpp/test_unilog.cpp.md|main]] (function: belongs_to) — *include <unistd.h>*
<!-- SYNC:END -->
