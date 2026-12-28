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

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/DistConf.hpp.md|DistConf.hpp]] (imports)
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_ABI_VERSION]] (macro: belongs_to) — *ifndef DISTCONF_ABI_VERSION*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_ERR_DECRYPTION_FAILED]] (macro: belongs_to) — *define DISTCONF_ERR_NETWORK_FAILURE     5*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_ERR_GENERIC]] (macro: belongs_to) — *define DISTCONF_SUCCESS                0*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_ERR_INVALID_HANDLE]] (macro: belongs_to) — *define DISTCONF_ERR_GENERIC            1*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_ERR_INVALID_INPUT]] (macro: belongs_to) — *define DISTCONF_ERR_DECRYPTION_FAILED   6*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_ERR_KEY_NOT_FOUND]] (macro: belongs_to) — *define DISTCONF_ERR_INVALID_HANDLE      2*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_ERR_NETWORK_FAILURE]] (macro: belongs_to) — *define DISTCONF_ERR_VALIDATION_FAILED   4*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_ERR_VALIDATION_FAILED]] (macro: belongs_to) — *define DISTCONF_ERR_KEY_NOT_FOUND       3*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|DISTCONF_SUCCESS]] (macro: belongs_to) — *Standardized Error Codes*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|GO_CGO_EXPORT_PROLOGUE_H]] (macro: belongs_to) — *ifndef GO_CGO_EXPORT_PROLOGUE_H*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|GO_CGO_PROLOGUE_H]] (macro: belongs_to) — *ifndef GO_CGO_PROLOGUE_H*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|HELPERS_H]] (macro: belongs_to) — *ifndef HELPERS_H*
- [[microservice-toolbox/cpp/include/microservice_toolbox/config/libdistconf.h.md|call_config_update_cb]] (function: belongs_to) — *Helper to safely execute a C callback from Go*
<!-- SYNC:END -->
