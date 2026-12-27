---
microservice: distributed-config
type: note
status: active
tags:
- '#service/distributed-config'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `distributed-config/distconf/cpp/DistConf.hpp`.

> **Essential Process**:
> C++17 RAII facade and header-only wrapper for the distributed-config library, binding the libdistconf CGO shared library (C ABI v1).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.ApplyFileOverride]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Close]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Decrypt]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.DistConfig]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetABIVersion]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetAddress]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetCapability]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetFullConfig]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetGRPCAddress]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetLastErrorCode]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetLastError]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetRESTAddress]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetRegistryMutex]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetRegistry]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Get]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.IsValid]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Lookup]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.OnLiveConfUpdate]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.OnRegistryUpdate]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Set]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.ShareConfig]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.StaticCallbackBridge]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.StaticRegistryBridge]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Sync]] (method: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.ValidateMandatoryServices]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DISTCONF_HPP]] (macro: belongs_to) — *ifndef DISTCONF_HPP*
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.ApplyFileOverride]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Close]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Decrypt]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.DistConfig]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetABIVersion]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetAddress]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetCapability]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetFullConfig]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetGRPCAddress]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetLastErrorCode]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetLastError]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetRESTAddress]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetRegistryMutex]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.GetRegistry]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Get]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.IsValid]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Lookup]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.OnLiveConfUpdate]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.OnRegistryUpdate]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Set]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.ShareConfig]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.StaticCallbackBridge]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.StaticRegistryBridge]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.Sync]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig.ValidateMandatoryServices]] (method: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig]] (class: belongs_to)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|DistConfig]] (class: defines_method)
- [[distributed-config/distconf/cpp/DistConf.hpp.md|TakeCString]] (function: belongs_to)
- [[distributed-config/distconf/cpp/examples/basic_usage.cpp.md|basic_usage.cpp]] (calls)
- [[distributed-config/distconf/cpp/examples/basic_usage.cpp.md|basic_usage.cpp]] (imports)
- [[distributed-config/src/core/config_test.go.md|config_test.go]] (calls)
- [[distributed-config/src/strategies/strategies_test.go.md|strategies_test.go]] (calls)
<!-- SYNC:END -->
