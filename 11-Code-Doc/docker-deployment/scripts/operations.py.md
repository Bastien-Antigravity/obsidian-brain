---
microservice: docker-deployment
type: note
status: active
tags:
- '#service/docker-deployment'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `docker-deployment/scripts/operations.py`.

> **Essential Process**:
> Operational and Lifecycle Utilities for Bastien-Antigravity Fleet Orchestrator. Includes: compile, rebuild, status, stop, doctor, guide, and secrets management.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[docker-deployment/scripts/common.py.md|DEPLOY_DIR]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|EXE_EXT]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|IS_LINUX]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|IS_MAC]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|IS_WINDOWS]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|WORKSPACE_ROOT]] (constant: calls)
- [[docker-deployment/scripts/common.py.md|audit_go_toolchain]] (function: calls)
- [[docker-deployment/scripts/common.py.md|common.py]] (imports)
- [[docker-deployment/scripts/common.py.md|ensure_keys_exist]] (function: calls) — *Ensure RSA 2048-bit keys exist, respecting BASTIEN_PRIVATE_KEY_PATH, /etc/bastien/, or ~/.bastien/keys/.*
- [[docker-deployment/scripts/common.py.md|ensure_pyyaml]] (function: calls)
- [[docker-deployment/scripts/common.py.md|get_docker_compose_cmd]] (function: calls)
- [[docker-deployment/scripts/common.py.md|get_docker_env]] (function: calls)
- [[docker-deployment/scripts/common.py.md|get_public_key_path]] (function: calls) — *Resolve RSA 2048-bit public key path from env, /etc/bastien/, or ~/.bastien/keys/.*
- [[docker-deployment/scripts/common.py.md|get_service_ip]] (function: calls) — *Dynamically resolve host/IP for a service respecting env and native.yaml.*
- [[docker-deployment/scripts/common.py.md|get_service_port]] (function: calls) — *Dynamically get listening port for a service, respecting env overrides and native.yaml.*
- [[docker-deployment/scripts/common.py.md|is_docker_active]] (function: calls)
- [[docker-deployment/scripts/common.py.md|is_git_tracked_or_unsafe]] (function: calls)
- [[docker-deployment/scripts/common.py.md|is_port_listening]] (function: calls) — *Check if a TCP port is actively listening and accepting connections.*
- [[docker-deployment/scripts/common.py.md|resolve_host_toolchain_path]] (function: calls)

### 🔌 Consumers (Inbound)
- [[docker-deployment/modes/docker/run.py.md|run.py]] (calls)
- [[docker-deployment/modes/docker/run.py.md|run.py]] (imports)
- [[docker-deployment/scripts/operations.py.md|CANONICAL_GO_VERSION]] (constant: belongs_to)
- [[docker-deployment/scripts/operations.py.md|WORKSPACE_REPOSITORIES]] (constant: belongs_to)
- [[docker-deployment/scripts/operations.py.md|_add_if_dir]] (function: belongs_to)
- [[docker-deployment/scripts/operations.py.md|_build_ffi_target]] (function: belongs_to)
- [[docker-deployment/scripts/operations.py.md|_compile_service_target]] (function: belongs_to) — *Compile a single native Go or Rust service binary; returns (name, status, detail).*
- [[docker-deployment/scripts/operations.py.md|_compute_venv_stamp]] (function: belongs_to) — *Compute a deterministic SHA-256 stamp of requirements and interpreter metadata to avoid slow import probes.*
- [[docker-deployment/scripts/operations.py.md|_detect_go_version]] (function: belongs_to) — *Resolve the canonical ecosystem Go subversion for go.work without drifting to a newer host binary.*
- [[docker-deployment/scripts/operations.py.md|_discover_workspace_python_sdks]] (function: belongs_to) — *Dynamically discover all local Python SDK directories present inside workspace_root.*
- [[docker-deployment/scripts/operations.py.md|_ffi_needs_rebuild]] (function: belongs_to) — *Return True if a CGO shared library is missing, forced, or older than its Go sources.*
- [[docker-deployment/scripts/operations.py.md|_find_go_tool]] (function: belongs_to) — *Locate a Go CLI tool across PATH, $(go env GOPATH)/bin, and ~/go/bin.*
- [[docker-deployment/scripts/operations.py.md|_is_posix_pid_alive]] (function: belongs_to) — *Return True if a POSIX PID is still running (reaping exited direct children cleanly).*
- [[docker-deployment/scripts/operations.py.md|_is_posix_pid_signallable]] (function: belongs_to) — *Return True if signal 0 confirms a POSIX PID still exists.*
- [[docker-deployment/scripts/operations.py.md|_is_rust_library_crate]] (function: belongs_to) — *Return True if crate_dir contains a Cargo.toml defining a Rust library crate.*
- [[docker-deployment/scripts/operations.py.md|_print_watchdog_stale_warnings]] (function: belongs_to) — *Print a concise warning when running watchdog-supervised daemons lag behind on-disk code.*
- [[docker-deployment/scripts/operations.py.md|_query_local_watchdog_stale_services]] (function: belongs_to) — *Query local watchdog-agent REST status for running services with stale binary or Git HEAD drift.*
- [[docker-deployment/scripts/operations.py.md|_sync_cargo_config]] (function: belongs_to) — *Discover local Rust library crates on disk and synchronize .cargo/config.toml paths.*
- [[docker-deployment/scripts/operations.py.md|_sync_go_work]] (function: belongs_to) — *Discover local Go modules on disk and synchronize root go.work (missing modules fall back to GitHub).*
- [[docker-deployment/scripts/operations.py.md|_terminate_pids_gracefully]] (function: belongs_to)
- [[docker-deployment/scripts/operations.py.md|_write_venv_workspace_pth]] (function: belongs_to) — *Write _bastien_workspace.pth inside site-packages of venv_dir for local-first SDK resolution.*
- [[docker-deployment/scripts/operations.py.md|check_compilation_prerequisites]] (function: belongs_to) — *Check if toolchains required for compilation exist on host and display actionable guidance.*
- [[docker-deployment/scripts/operations.py.md|check_debloat_prerequisites]] (function: belongs_to)
- [[docker-deployment/scripts/operations.py.md|compile_docker]] (function: belongs_to) — *Build Docker container images from local sources across all compose modes [DD-01].*
- [[docker-deployment/scripts/operations.py.md|compile_native]] (function: belongs_to) — *Compile native binaries incrementally (or clean rebuild when force=True), build FFI libraries, and setup Python venvs.*
- [[docker-deployment/scripts/operations.py.md|ensure_fleet_cloned]] (function: belongs_to) — *Check and clone missing ecosystem repositories into WORKSPACE_ROOT.*
- [[docker-deployment/scripts/operations.py.md|install_debloat_tools]] (function: belongs_to) — *Install missing Debloat Sentinel, dead-code, and static analysis tools across Go, Rust, and Python.*
- [[docker-deployment/scripts/operations.py.md|load_fleet_inventory]] (function: belongs_to) — *Load ecosystem repositories strictly scoped to the active workspace and execution mode.*
- [[docker-deployment/scripts/operations.py.md|run_doctor]] (function: belongs_to) — *Verify prerequisites across the toolchain.*
- [[docker-deployment/scripts/operations.py.md|run_guide]] (function: belongs_to) — *Display native infrastructure setup guide.*
- [[docker-deployment/scripts/operations.py.md|run_secrets]] (function: belongs_to) — *Sovereign secret encryption, per-service keypair generation, key security audit, and database credentials management.*
- [[docker-deployment/scripts/operations.py.md|run_status]] (function: belongs_to) — *Inspect and report ecosystem status.*
- [[docker-deployment/scripts/operations.py.md|stop_all]] (function: belongs_to) — *Terminate all services across Docker and Native.*
- [[docker-deployment/scripts/operations.py.md|stop_docker]] (function: belongs_to)
- [[docker-deployment/scripts/operations.py.md|stop_native]] (function: belongs_to) — *Stop all native processes cleanly with graceful SIGTERM drain before SIGKILL escalation.*
- [[docker-deployment/scripts/operations.py.md|sync_workspace_local_resolvers]] (function: belongs_to) — *Synchronize workspace-local Go (go.work), Rust (.cargo/config.toml), and Python (.pth) resolvers.*
- [[docker-deployment/scripts/operations.py.md|update_native_yaml_secret]] (function: belongs_to) — *Update a secret field in docker-deployment/modes/local/config/native.yaml directly.*
- [[docker-deployment/scripts/operations.py.md|verify_native_artifacts]] (function: belongs_to)
<!-- SYNC:END -->
