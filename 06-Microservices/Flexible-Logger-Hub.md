---
microservice: flexible-logger
type: service-hub
status: active
tags:
- '#service/flexible-logger'
- '#type/service-hub'
- '#state/active'
- '#zone/3-fleet'
---
# 🌐 Service Hub: Flexible-Logger

*Tier-2 pure-Go, lock-free structured logging engine with `sync.Pool` recycling, single-alloc 8-column text & SSoT Cap'n Proto serialization, and `AppConfig` mTLS / live endpoint failover.*

## 🔗 Knowledge Map
- **Code Repository**: [📂 flexible-logger](https://github.com/Bastien-Antigravity/flexible-logger)
- **Architecture & Testing**: [ARCHITECTURE.md](https://github.com/Bastien-Antigravity/flexible-logger/blob/develop/ARCHITECTURE.md) | [TESTING.md](https://github.com/Bastien-Antigravity/flexible-logger/blob/develop/TESTING.md)
- **Architecture Decision Record**: [[03-Tech-Stack/02-Project-Architecture/ADRs/ADR-007-Flexible-Logger-Lock-Free-Hot-Paths-AppConfig-mTLS-And-Foundation-SoC|ADR-007]]
- **Behavior Specs**: [📜 BDD Specifications](02-Business-BDD/02-Behavior-Specs/flexible-logger/)
- **Action Plan**: [📅 Local TODO](https://github.com/Bastien-Antigravity/flexible-logger/blob/develop/TODO.md)

## 🛠️ Squad Assignment
- **Lead Developer**: [[07-Core-KMS/Role-Prompts/03-Developer/Prompt-Lead-Developer|Lead-Dev]]
- **Primary Specialist**: [[07-Core-KMS/Role-Prompts/03-Developer/Squad/Go-Systems-Specialist|Go-Systems]]

## 📊 Live Governance Dashboard
> [!info] Open Specifications
> ```dataview
> TABLE status, feature_id as "ID"
> FROM "02-Business-BDD/02-Behavior-Specs/flexible-logger"
> WHERE type = "behavior-spec"
> SORT feature_id ASC
> ```

---
*Last Audit: [[00-AI-Orchestration/AI-Session-State|Restore Session State]]*
