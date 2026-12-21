---
source: sandbox-testing/02-Scenarios/python/test_scenario_orchestrator.py
workspace: sandbox-testing
type: code-mirror
status: auto-generated
last_sync: 2026-12-21T17:46:17.570496+00:00
---

# Mirror: test_scenario_orchestrator.py

## 📝 Description
Automatically generated mirror for `sandbox-testing/02-Scenarios/python/test_scenario_orchestrator.py`.

> **Essential Process**:
> Unit and adversarial tests for the hardened sandbox-testing ScenarioRunner orchestrator.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|ScenarioRunner]] (class: calls) — *Manages deterministic execution and guaranteed teardown of multi-service sandbox scenarios.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|run_docker]] (function: calls) — *Starts sandbox Docker Compose infrastructure, failing fast if compose file is missing.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|run_implementation]] (function: calls) — *Executes Go or Python technical validation logic, failing fast if missing or unsupported.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|run_native]] (function: calls) — *Spawns a native service process strictly with shell=False and tracks it for teardown.*
- [[sandbox-testing/03-Orchestration/scenario_orchestrator.py.md|stop_all]] (function: calls) — *Terminates all spawned native processes and stops Docker Compose containers cleanly.*

### 🔌 Consumers (Inbound)
- [[sandbox-testing/02-Scenarios/python/test_scenario_orchestrator.py.md|ORCH_PATH]] (constant: belongs_to)
- [[sandbox-testing/02-Scenarios/python/test_scenario_orchestrator.py.md|_MOD]] (constant: belongs_to)
- [[sandbox-testing/02-Scenarios/python/test_scenario_orchestrator.py.md|_SPEC]] (constant: belongs_to)
- [[sandbox-testing/02-Scenarios/python/test_scenario_orchestrator.py.md|test_scenario_runner_executes_without_shell_and_stops_processes]] (function: belongs_to) — *run_native runs without shell interpolation and stop_all terminates all spawned child processes.*
- [[sandbox-testing/02-Scenarios/python/test_scenario_orchestrator.py.md|test_scenario_runner_fails_fast_on_missing_implementation_and_compose]] (function: belongs_to) — *Missing implementation files or Docker Compose configs raise FileNotFoundError instead of false-green.*
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
