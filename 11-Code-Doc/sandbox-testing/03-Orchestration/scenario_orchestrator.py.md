---
microservice: sandbox-testing
type: note
status: active
tags:
- '#service/sandbox-testing'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `sandbox-testing/03-Orchestration/scenario_orchestrator.py`.

> **Essential Process**:
> Orchestrates multi-service YAML test scenarios across the Bastien-Antigravity fleet in 'native' (local child processes) or 'docker' (Docker Compose) modes. Boundary failure policy: Fail-Fast + Guaranteed Teardown (raises on missing specs, implementation files, or compose files; executes without shell=True; tears down all spawned processes and containers in finally unless --keep-alive is explicitly requested).

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- None detected

### 🔌 Consumers (Inbound)
- [[sandbox-testing/02-Scenarios/python/test_scenario_orchestrator.py.md|test_scenario_orchestrator.py]] (calls)
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|ScenarioRunner]] (class: belongs_to) — *Manages deterministic execution and guaranteed teardown of multi-service sandbox scenarios.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|__init__]] (function: belongs_to)
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|execute]] (function: belongs_to) — *Loads and executes a YAML scenario specification end-to-end.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|log]] (function: belongs_to) — *Emits structured CLI telemetry for scenario orchestration steps.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|main]] (function: belongs_to) — *CLI entrypoint for Bastien-Antigravity Scenario Orchestrator.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|run_docker]] (function: belongs_to) — *Starts sandbox Docker Compose infrastructure, failing fast if compose file is missing.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|run_implementation]] (function: belongs_to) — *Executes Go or Python technical validation logic, failing fast if missing or unsupported.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|run_native]] (function: belongs_to) — *Spawns a native service process strictly with shell=False and tracks it for teardown.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|stop_all]] (function: belongs_to) — *Terminates all spawned native processes and stops Docker Compose containers cleanly.*
<!-- SYNC:END -->
