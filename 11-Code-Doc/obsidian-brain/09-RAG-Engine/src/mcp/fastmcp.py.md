---
source: obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py
workspace: obsidian-brain
type: code-mirror
status: auto-generated
last_sync: 2026-12-07T01:56:03.285257
---

# Mirror: fastmcp.py

## 📝 Description
Automatically generated mirror for `obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py`.

> **Essential Process**:
> FastMCP (Model Context Protocol) Server implementation using SSE (Server-Sent Events) transport over HTTP. Exposes agent tools to IDEs, clients, and autonomous squad agents.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[microservice-toolbox/python/microservice_toolbox/logger/__init__.py.md|__init__.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/logger/logger.py.md|ensure_safe_logger]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/trace.py.md|trace.py]] (imports)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|is_enabled]] (function: calls) — *Returns whether real-time connection tracking is active.*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|record_event]] (function: calls)
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|reset]] (function: calls) — *Clears all recorded local edges and remote reporter snapshots (useful for unit tests).*
- [[microservice-toolbox/python/microservice_toolbox/wiretap.py.md|wiretap.py]] (imports)

### 🔌 Consumers (Inbound)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|FastMCP]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|UniLogHandler]] (class: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|__init__]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_add_addr]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_build_tool_schema]] (function: belongs_to) — *Derive a JSON Schema inputSchema from the function's type hints.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_error]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_handle]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_load_version]] (function: belongs_to) — *Loads version dynamically from AppConfig / VERSION.txt single source of truth.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_persist_http_error]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_prune_stale_sessions]] (function: belongs_to) — *Evicts expired non-streaming MCP sessions and enforces bounded session map size.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_record_mcp_tool_call]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_respond]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_send]] (function: belongs_to) — *Route a JSON-RPC message to the active SSE client stream.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_tools_list_result]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|_truncate_history_value]] (function: belongs_to) — *Caps stored history result previews to avoid unbounded memory retention.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|api_mcp_call]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|api_mcp_contracts]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|api_mcp_history]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|api_mcp_tools]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|decorator]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|delete_endpoint]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|emit]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|event_generator]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|fastmcp_security_middleware]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|get_caller_client]] (function: belongs_to) — *Resolve the client ID requesting the MCP tool (e.g. CursorIDE, VSCodeIDE, AntigravityIDE, SquadAgent).*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|log_http_errors_middleware]] (function: belongs_to) — *Custom ASGI Middleware to log HTTP client/server errors (status >= 400) to PostgreSQL*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|message_endpoint]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|mount_to_app]] (function: belongs_to) — *Mount the SSE transport endpoints on an existing FastAPI application.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|on_startup]] (function: belongs_to) — *Register an async function to be called after the MCP initialize handshake.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|register_tool]] (function: belongs_to) — *Programmatically register a tool function without using the decorator.*
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|resolve_allowed_origins]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|run]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|send_to_session]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|sse_endpoint]] (function: belongs_to)
- [[obsidian-brain/09-RAG-Engine/src/mcp/fastmcp.py.md|tool]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
