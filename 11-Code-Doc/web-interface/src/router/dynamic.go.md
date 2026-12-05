---
microservice: web-interface
type: note
status: active
tags:
- '#service/web-interface'
- '#type/note'
- '#state/active'
- '#zone/3-fleet'
---

## 📝 Description
Automatically generated mirror for `web-interface/src/router/dynamic.go`.

> **Essential Process**:
> Coordinates dynamic REST API, OpenMFE inspector, system telemetry, FastMCP, Obsidian knowledge graph, and reverse-proxy route registration for web-interface.

## 🏗️ Architectural Context

<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[web-interface/src/graph/vault_parser.go.md|GetVaultGraphForBrain]] (function: calls) — *GetVaultGraphForBrain returns the parsed knowledge graph for the specified brain ID.*
- [[web-interface/src/graph/vault_parser.go.md|GetVaultGraph]] (function: calls) — *GetVaultGraph returns the parsed knowledge graph, serving from cache if valid.*
- [[web-interface/src/graph/vault_parser.go.md|ListAvailableVaults]] (function: calls) — *and optional workspaces.yaml.*
- [[web-interface/src/graph/vault_parser.go.md|LoadPersistedWorkspaces]] (function: calls) — *or <primaryVault>/09-RAG-Engine/workspaces.yaml using yaml.v3.*
- [[web-interface/src/graph/vault_parser.go.md|ResolveVaultPath]] (function: calls) — *ResolveVaultPath discovers the active obsidian-brain vault directory on the host filesystem.*
- [[web-interface/src/graph/vault_parser.go.md|SplitExtraWorkspaces]] (function: calls) — *'brain_id=' prefixes and returning cleaned filesystem paths.*
- [[web-interface/src/graph/vault_parser_test.go.md|vault_parser_test.go]] (imports)
- [[web-interface/src/logclient/log_service.pb.go.md|ContractsResponse.GetVersion]] (method: calls)
- [[web-interface/src/logclient/log_service_grpc.pb.go.md|logBridgeClient.GetTailLogs]] (method: calls)
- [[web-interface/src/logclient/log_service_grpc.pb.go.md|log_service_grpc.pb.go]] (imports)
- [[web-interface/src/mfe/registry.go.md|Registry.Get]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|Registry.List]] (method: calls)
- [[web-interface/src/mfe/registry.go.md|registry.go]] (imports)
- [[web-interface/src/renderer/renderer.go.md|RenderPageWithMetadata]] (function: calls) — *RenderPageWithMetadata renders a page with category, title, subtitle, icon, and navigation categories.*
- [[web-interface/src/renderer/renderer.go.md|RenderPage]] (function: calls) — *RenderPage parses templates and executes them using context-resolved configuration parameters.*
- [[web-interface/src/renderer/renderer_test.go.md|renderer_test.go]] (imports)
- [[web-interface/src/router/autodiscovery.go.md|autodiscovery.go]] (same_package)
- [[web-interface/src/router/autodiscovery.go.md|slugify]] (function: calls)
- [[web-interface/src/router/contracts_bridges.go.md|contracts_bridges.go]] (same_package)
- [[web-interface/src/router/contracts_bridges.go.md|handleGetNatsContracts]] (function: calls)
- [[web-interface/src/router/contracts_bridges.go.md|handleGetTeleRemoteContracts]] (function: calls)
- [[web-interface/src/router/log_bridge.go.md|getLogBridgeClient]] (function: calls) — *getLogBridgeClient resolves or reuses the singleton gRPC connection to log-server.*
- [[web-interface/src/router/log_bridge.go.md|handleGetLogContracts]] (function: calls) — *falling back only to log-server's own published ServiceSpec in the MFE registry if gRPC is unavailable.*
- [[web-interface/src/router/log_bridge.go.md|handleGetTailLogs]] (function: calls) — *handleGetTailLogs queries recent buffered logs from log-server ring buffer via gRPC*
- [[web-interface/src/router/log_bridge.go.md|handleStreamLogsSSE]] (function: calls) — *handleStreamLogsSSE streams incoming fleet logs in real-time over HTTP Server-Sent Events (SSE).*
- [[web-interface/src/router/log_bridge.go.md|log_bridge.go]] (same_package)
- [[web-interface/src/router/mesh_topology.go.md|BuildMeshTopology]] (function: calls) — *BuildMeshTopology generates the authoritative, dynamic interservice topology graph.*
- [[web-interface/src/router/mesh_topology.go.md|mesh_topology.go]] (same_package)
- [[web-interface/src/router/mesh_topology.go.md|normalizeTopologyNodeID]] (function: calls)
- [[web-interface/src/router/mfe_proxy.go.md|mfe_proxy.go]] (same_package)
- [[web-interface/src/router/mfe_proxy.go.md|registerReverseProxyRoutes]] (function: calls) — *microservices through web-interface without cross-origin CORS preflights or exposed ports.*
- [[web-interface/src/router/router.go.md|requireAuth]] (function: calls) — *If the user_id session property is missing (0), the request is redirected to the /login endpoint.*
- [[web-interface/src/router/router.go.md|router.go]] (same_package)
- [[web-interface/src/router/router_test.go.md|router_test.go]] (same_package)
- [[web-interface/src/router/router_test.go.md|testLogger.Close]] (method: calls)
- [[web-interface/src/router/router_test.go.md|testLogger.Critical]] (method: calls)
- [[web-interface/src/router/router_test.go.md|testLogger.Debug]] (method: calls)
- [[web-interface/src/router/router_test.go.md|testLogger.Error]] (method: calls)
- [[web-interface/src/router/router_test.go.md|testLogger.Info]] (method: calls)
- [[web-interface/src/router/router_test.go.md|testLogger.Warning]] (method: calls)

### 🔌 Consumers (Inbound)
- [[web-interface/cmd/web-interface/fleet_health_scenario_test.go.md|fleet_health_scenario_test.go]] (calls)
- [[web-interface/cmd/web-interface/home_dynamic_test.go.md|home_dynamic_test.go]] (calls)
- [[web-interface/cmd/web-interface/main.go.md|main.go]] (calls)
- [[web-interface/cmd/web-interface/main_test.go.md|main_test.go]] (calls)
- [[web-interface/src/router/contracts_bridges.go.md|contracts_bridges.go]] (calls)
- [[web-interface/src/router/contracts_bridges.go.md|contracts_bridges.go]] (same_package)
- [[web-interface/src/router/contracts_bridges_test.go.md|contracts_bridges_test.go]] (calls)
- [[web-interface/src/router/contracts_bridges_test.go.md|contracts_bridges_test.go]] (same_package)
<<<<<<< HEAD
- [[web-interface/src/router/dynamic.go.md|BuildServiceAIContext]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|BuildServiceRegistry]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|FleetHealthResponse]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|MCPCallRecord]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|RecordServiceHeartbeat]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|RegisterDynamicRoutes]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|ServiceAIContextResponse]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|ServiceHealthStatus]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|ServiceProtocolSpec]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|ServiceRegistryEntry]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|ServiceRegistryResponse]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|SetMFERegistry]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|checkFleetServicesHealth]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|clientInfo]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|computeConfigEndpointFingerprint]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|computeFleetServicesHealth]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|dockerProbeCandidates]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|extractMandatoryPrompt]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|extractSectionFromMarkdown]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|findRepoPath]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|findWorkspaceRoot]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|fleetHealthCacheTTL]] (constant: belongs_to)
- [[web-interface/src/router/dynamic.go.md|formatCapabilityTitle]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|getSubCapabilityAddr]] (function: belongs_to)
=======
- [[web-interface/src/router/dynamic.go.md|BuildServiceAIContext]] (function: belongs_to) — *live runtime config, AI-Init.md, and AGENTS.md.*
- [[web-interface/src/router/dynamic.go.md|BuildServiceRegistry]] (function: belongs_to) — *Adheres strictly to the principle that microservices own and return their own information.*
- [[web-interface/src/router/dynamic.go.md|FleetHealthResponse]] (struct: belongs_to) — *FleetHealthResponse summarizes overall fleet health for UI alerting.*
- [[web-interface/src/router/dynamic.go.md|GetMFERegistry]] (function: belongs_to) — *GetMFERegistry returns the active MFE registry instance, if set.*
- [[web-interface/src/router/dynamic.go.md|MCPCallRecord]] (struct: belongs_to) — *MCPCallRecord captures request and response metadata for the live FastMCP inspector.*
- [[web-interface/src/router/dynamic.go.md|RecordServiceHeartbeat]] (function: belongs_to) — *RecordServiceHeartbeat marks a microservice capability as recently active from push telemetry.*
- [[web-interface/src/router/dynamic.go.md|RegisterDynamicRoutes]] (function: belongs_to) — *RegisterDynamicRoutes binds all API, Stock query, and OpenMFE dynamic routes.*
- [[web-interface/src/router/dynamic.go.md|ServiceAIContextResponse]] (struct: belongs_to) — *ServiceAIContextResponse standardizes authoritative AI initialization context.*
- [[web-interface/src/router/dynamic.go.md|ServiceHealthStatus]] (struct: belongs_to) — *ServiceHealthStatus holds individual service reachability state.*
- [[web-interface/src/router/dynamic.go.md|ServiceProtocolSpec]] (struct: belongs_to) — *ServiceProtocolSpec describes an individual network port/protocol of a service.*
- [[web-interface/src/router/dynamic.go.md|ServiceRegistryEntry]] (struct: belongs_to) — *ServiceRegistryEntry represents the complete dynamic and mechanical metadata for a microservice.*
- [[web-interface/src/router/dynamic.go.md|ServiceRegistryResponse]] (struct: belongs_to) — *ServiceRegistryResponse holds the fleet map and metadata summary.*
- [[web-interface/src/router/dynamic.go.md|SetMFERegistry]] (function: belongs_to) — *SetMFERegistry associates the active MFE registry instance with the router.*
- [[web-interface/src/router/dynamic.go.md|checkFleetServicesHealth]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|clientInfo]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|computeConfigEndpointFingerprint]] (function: belongs_to) — *Discovers targets dynamically from appConfig capabilities and OpenMFE registrations without hardcoded slices.*
- [[web-interface/src/router/dynamic.go.md|computeFleetServicesHealth]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|dockerProbeCandidates]] (function: belongs_to) — *it prefers the sibling container DNS name and host.docker.internal so container loopback is avoided.*
- [[web-interface/src/router/dynamic.go.md|extractMandatoryPrompt]] (function: belongs_to) — *extractMandatoryPrompt parses the mandatory prompt block from AI-Init.md.*
- [[web-interface/src/router/dynamic.go.md|extractSectionFromMarkdown]] (function: belongs_to) — *extractSectionFromMarkdown extracts a named markdown section (e.g. ## Service Mission...).*
- [[web-interface/src/router/dynamic.go.md|findRepoPath]] (function: belongs_to) — *workspace and any mounted multi-brain extra workspace directories.*
- [[web-interface/src/router/dynamic.go.md|findWorkspaceRoot]] (function: belongs_to) — *findWorkspaceRoot searches upwards from current directory for AI-CONTEXT.md or obsidian-brain.*
- [[web-interface/src/router/dynamic.go.md|fleetHealthCacheTTL]] (constant: belongs_to)
- [[web-interface/src/router/dynamic.go.md|formatCapabilityTitle]] (function: belongs_to) — *formatCapabilityTitle converts capability keys like "config_server" to "Config Server".*
- [[web-interface/src/router/dynamic.go.md|getSubCapabilityAddr]] (function: belongs_to) — *getSubCapabilityAddr extracts host:port for a nested capability block (e.g. capabilities.rag_engine.mcp).*
>>>>>>> e1ad5672a7391f79d3de3882470085aab46e376e
- [[web-interface/src/router/dynamic.go.md|hasFreshHeartbeat]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|menuItem]] (struct: belongs_to)
- [[web-interface/src/router/dynamic.go.md|normalizeCapKey]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|probeServiceTCP]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|recordMCPCall]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|resolveAuthoritativeEndpoint]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|resolveFastMCPBaseURL]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|resolveMCPURL]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|resolveMFEHeaderMetadata]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|searchExtraWorkspacesRepo]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|searchWorkspaceRootRepo]] (function: belongs_to)
- [[web-interface/src/router/dynamic.go.md|targetSvc]] (struct: belongs_to)
- [[web-interface/src/router/mesh_topology.go.md|mesh_topology.go]] (calls)
- [[web-interface/src/router/mesh_topology.go.md|mesh_topology.go]] (same_package)
- [[web-interface/src/router/mfe_proxy.go.md|mfe_proxy.go]] (calls)
- [[web-interface/src/router/mfe_proxy.go.md|mfe_proxy.go]] (same_package)
- [[web-interface/src/router/router.go.md|router.go]] (calls)
- [[web-interface/src/router/router.go.md|router.go]] (same_package)
- [[web-interface/src/router/router_test.go.md|router_test.go]] (calls)
- [[web-interface/src/router/router_test.go.md|router_test.go]] (same_package)
- [[web-interface/src/router/spec_exchange_test.go.md|spec_exchange_test.go]] (calls)
- [[web-interface/src/router/spec_exchange_test.go.md|spec_exchange_test.go]] (same_package)
<!-- SYNC:END -->
