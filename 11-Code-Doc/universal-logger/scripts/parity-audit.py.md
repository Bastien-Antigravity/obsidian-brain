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
Automatically generated mirror for `universal-logger/scripts/parity-audit.py`.

> **Essential Process**:
> Strict polyglot ABI and behavioral contract verifier validating libunilog.h as the single C ABI source of truth across Python, Rust, C++, and VBA, and executing live runtime FFI assertions via ctypes.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_GetInto]] (function: calls) — *export UniLog_Config_GetInto*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_Config_SetEx]] (function: calls) — *export UniLog_Config_SetEx*
- [[universal-logger/src/cgo_bridge/config.go.md|UniLog_OnConfigUpdateEx]] (function: calls) — *export UniLog_OnConfigUpdateEx*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Close]] (function: calls) — *export UniLog_Close*
- [[universal-logger/src/cgo_bridge/initialize.go.md|UniLog_Init]] (function: calls) — *export UniLog_Init*
- [[universal-logger/src/cgo_bridge/logger.go.md|UniLog_FlushEx]] (function: calls) — *export UniLog_FlushEx*

### 🔌 Consumers (Inbound)
- [[universal-logger/scripts/parity-audit.py.md|CANONICAL_HEADER]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|CPP_HEADER]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|DUPLICATE_HEADER]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|PYTHON_FACADE]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|PYTHON_LOADER]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|PYTHON_MODELS]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|ROOT_DIR]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|RUST_FFI]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|RUST_LEVEL]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|RUST_LIB]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|VBA_MODULE]] (constant: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|_expected_python_type]] (function: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|_expected_rust_type]] (function: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|_expected_vba64_type]] (function: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|_find_shared_lib]] (function: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|_split_top_level_commas]] (function: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|main]] (function: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|normalize_c_type]] (function: belongs_to) — *Normalizes C parameter or return type strings by stripping names and extra whitespace.*
- [[universal-logger/scripts/parity-audit.py.md|on_update]] (function: belongs_to)
- [[universal-logger/scripts/parity-audit.py.md|parse_header_exports]] (function: belongs_to) — *Parses extern UniLog_* and DistConf_* C prototypes from libunilog.h.*
- [[universal-logger/scripts/parity-audit.py.md|strip_c_comments]] (function: belongs_to) — *Removes C/C++/Rust block and line comments from source text.*
- [[universal-logger/scripts/parity-audit.py.md|strip_vba_comments]] (function: belongs_to) — *Removes VBA apostrophe comments from non-string segments.*
- [[universal-logger/scripts/parity-audit.py.md|verify_cpp_abi]] (function: belongs_to) — *Verifies C++ UniversalLogger.hpp compiles against canonical header and uses UniLog_FreeString / *Ex APIs.*
- [[universal-logger/scripts/parity-audit.py.md|verify_numeric_levels]] (function: belongs_to) — *Parses and asserts exact integer level values 1..11 across Python, Rust, C++, and VBA.*
- [[universal-logger/scripts/parity-audit.py.md|verify_python_abi]] (function: belongs_to) — *Parses Python lib_loader.py AST and verifies exact argtypes and restype against libunilog.h.*
- [[universal-logger/scripts/parity-audit.py.md|verify_runtime_contracts]] (function: belongs_to) — *Loads libunilog via ctypes and verifies error codes, GetInto, multi-instance callbacks, and shared lease survival.*
- [[universal-logger/scripts/parity-audit.py.md|verify_rust_abi]] (function: belongs_to) — *Verifies Rust ffi.rs extern "C" signatures, per-handle callback map, and UniLog_FreeString ownership.*
- [[universal-logger/scripts/parity-audit.py.md|verify_vba_abi]] (function: belongs_to) — *Verifies 64-bit VBA Declare PtrSafe types, UniLog_FreeString, Flush, and StopConfigWatcher unregister.*
<!-- SYNC:END -->
