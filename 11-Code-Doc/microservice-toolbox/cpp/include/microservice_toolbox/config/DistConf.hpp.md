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
Automatically generated mirror for `microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp`.

> **Essential Process**:
> C++17 RAII facade and header-only wrapper for the distributed-config library, binding the libdistconf CGO shared library (C ABI v1). Failure Policy: Fail-fast std::runtime_error on initialization, ABI mismatch, decryption, or non-not-found Lookup errors; deterministic Close() cleanup.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.ApplyFileOverride]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Close]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Decrypt]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.FreeString]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetABIVersion]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetAddress]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetCapability]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetFullConfig]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetGRPCAddress]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetLastErrorCode]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetLastError]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetRESTAddress]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Get]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.IsValid]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.New]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.OnLiveConfUpdate]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.OnRegistryUpdate]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Set]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.ShareConfig]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Sync]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.ValidateMandatoryServices]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.ApplyFileOverride]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Close]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Decrypt]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.DistConfig]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetABIVersion]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetAddress]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetCapability]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetFullConfig]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetGRPCAddress]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetLastErrorCode]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetLastError]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetRESTAddress]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetRegistryMutex]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetRegistry]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Get]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.IsValid]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Lookup]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.OnLiveConfUpdate]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.OnRegistryUpdate]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Set]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.ShareConfig]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.StaticCallbackBridge]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.StaticRegistryBridge]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Sync]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.ValidateMandatoryServices]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Win32Bridge.Instance]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Win32Bridge.LoadSymbol]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Win32Bridge.Win32Bridge]] (method: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|libdistconf.h]] (imports)

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.hpp]] (calls)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/AppConfig.hpp.md|AppConfig.hpp]] (same_package)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.ApplyFileOverride]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Close]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Decrypt]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.FreeString]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetABIVersion]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetAddress]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetCapability]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetFullConfig]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetGRPCAddress]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetLastErrorCode]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetLastError]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.GetRESTAddress]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Get]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.IsValid]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.New]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.OnLiveConfUpdate]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.OnRegistryUpdate]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Set]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.ShareConfig]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.Sync]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api.ValidateMandatoryServices]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api]] (struct: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Api]] (struct: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DISTCONF_HPP]] (macro: belongs_to) — *ifndef DISTCONF_HPP*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.ApplyFileOverride]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Close]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Decrypt]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.DistConfig]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetABIVersion]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetAddress]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetCapability]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetFullConfig]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetGRPCAddress]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetLastErrorCode]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetLastError]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetRESTAddress]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetRegistryMutex]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.GetRegistry]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Get]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.IsValid]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Lookup]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.OnLiveConfUpdate]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.OnRegistryUpdate]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Set]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.ShareConfig]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.StaticCallbackBridge]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.StaticRegistryBridge]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.Sync]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig.ValidateMandatoryServices]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig]] (class: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConfig]] (class: defines_method)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|NOMINMAX]] (macro: belongs_to) — *ifndef NOMINMAX*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|TakeCString]] (function: belongs_to) — *endif*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|WIN32_LEAN_AND_MEAN]] (macro: belongs_to) — *ifndef WIN32_LEAN_AND_MEAN*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Win32Bridge.Instance]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Win32Bridge.LoadSymbol]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Win32Bridge.Win32Bridge]] (method: belongs_to)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Win32Bridge]] (class: belongs_to) — *if defined(_WIN32)*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|Win32Bridge]] (class: defines_method) — *if defined(_WIN32)*
- [[microservice-toolbox/go/pkg/config/loader.go.md|loader.go]] (calls)
- [[microservice-toolbox/go/pkg/teleremote/client.go.md|client.go]] (calls)
- [[microservice-toolbox/go/pkg/trace/mission_test.go.md|mission_test.go]] (calls)
- [[microservice-toolbox/go/pkg/wiretap/grpc_wrapper.go.md|grpc_wrapper.go]] (calls)
- [[microservice-toolbox/go/pkg/wiretap/wiretap.go.md|wiretap.go]] (calls)
- [[microservice-toolbox/python/microservice_toolbox/utils/process_lock.py.md|process_lock.py]] (calls)
<!-- SYNC:END -->
