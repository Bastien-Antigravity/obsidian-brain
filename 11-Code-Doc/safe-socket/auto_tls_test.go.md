---
source: safe-socket/auto_tls_test.go
workspace: safe-socket
type: code-mirror
status: auto-generated
last_sync: 2026-12-13T17:08:46.345005+00:00
---

# Mirror: auto_tls_test.go

## 📝 Description
Automatically generated mirror for `safe-socket/auto_tls_test.go`.

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[safe-socket/auto_tls_test.go.md|remoteAddrOverrideConn.RemoteAddr]] (method: defines_method)
- [[safe-socket/auto_tls_test.go.md|remoteAddrOverrideListener.Accept]] (method: defines_method)
- [[safe-socket/safe_socket.go.md|CreateClientWithConfig]] (function: calls) — *CreateClientWithConfig creates a role-segregated ClientSocket with explicit configuration.*
- [[safe-socket/safe_socket.go.md|CreateClient]] (function: calls) — *CreateClient creates a role-segregated ClientSocket using hybrid defaults.*
- [[safe-socket/safe_socket.go.md|CreateServerWithConfig]] (function: calls) — *CreateServerWithConfig creates a role-segregated ServerSocket with explicit configuration.*
- [[safe-socket/safe_socket.go.md|GetPeerVerification]] (function: calls) — *from a potentially wrapped connection. UDP envelopes are always reported as PeerAuthClaimed.*
- [[safe-socket/safe_socket.go.md|safe_socket.go]] (same_package)
- [[safe-socket/src/facade/socket_server.go.md|SocketServer.GetAddr]] (method: calls) — *GetAddr returns the listener's network address, if the server is listening.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Accept]] (method: calls) — *and upgrades remote or TLS peers to mTLS while permitting local plaintext peers.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.Addr]] (method: calls) — *Addr returns the listener's bound network address.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|AutoTLSListener.IsPlaintextDegraded]] (method: calls) — *plaintext degradation because TLS credentials were not provisioned in auto mode.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|ListenAutoTLS]] (function: calls) — *ListenAutoTLS binds a dual-mode SafeSocket TCP listener with cold-path TLS validation.*
- [[safe-socket/src/transports/auto_tls_listener.go.md|auto_tls_listener.go]] (imports)
- [[safe-socket/src/transports/forever_test.go.md|forever_test.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_client.go.md|Connect]] (function: calls) — *Connect dialer helper for FramedTCPSocket.*
- [[safe-socket/src/transports/framed_tcp_client.go.md|framed_tcp_client.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Close]] (method: calls)
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.ReadMessage]] (method: calls) — *Automatically skips 0-length heartbeat frames and fails closed on truncated bodies.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|FramedTCPSocket.Write]] (method: calls) — *can never desynchronize the stream.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Error]] (method: calls) — *Error returns a formatted diagnostic message including the partial wire byte count.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|WriteDeliveryUnknownError.Is]] (method: calls) — *Is allows matching against ErrDeliveryUnknown via errors.Is.*
- [[safe-socket/src/transports/framed_tcp_connection.go.md|framed_tcp_connection.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_connection_test.go.md|framed_tcp_connection_test.go]] (imports)
- [[safe-socket/src/transports/framed_tcp_server.go.md|Listen]] (function: calls) — *Listen creates a new FramedTCPListener.*
- [[safe-socket/src/transports/framed_tcp_server.go.md|framed_tcp_server.go]] (imports)
- [[safe-socket/src/transports/shm_connection.go.md|shm_connection.go]] (imports)
- [[safe-socket/src/transports/shm_ring.go.md|ShmAddr.String]] (method: calls)
- [[safe-socket/src/transports/shm_ring.go.md|shm_ring.go]] (imports)
- [[safe-socket/src/transports/udp_connection.go.md|udp_connection.go]] (imports)

### 🔌 Consumers (Inbound)
- [[safe-socket/auto_tls_test.go.md|TestAutoHelloDualMode_LocalPlaintextRemoteMTLSAndIdentityBinding]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|TestAutoHelloMTLS_PartialCorruptProvisioningFailsFastAndRollingPlaintextPolicy]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|TestAutoHelloMTLS_RejectsExpiredAndNotYetValidCertificates]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|TestAutoHelloMTLS_WrongServerNameMissingClientCertAndEmptySANRejected]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|TestAutoHelloServer_BootsCleanlyWhenPrepopulatedTLSPathsMissingInAutoMode]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|TestAutoHelloStrictMode_RejectsLocalPlaintext]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|TestAutoHello_RejectsRemotePlaintextAndUnknownTLSModes]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|TestAutoTLSListener_LocalPlaintextPreservesDirectTCPConnForWritev]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|remoteAddrOverrideConn.RemoteAddr]] (method: belongs_to)
- [[safe-socket/auto_tls_test.go.md|remoteAddrOverrideConn]] (struct: belongs_to)
- [[safe-socket/auto_tls_test.go.md|remoteAddrOverrideConn]] (struct: defines_method)
- [[safe-socket/auto_tls_test.go.md|remoteAddrOverrideListener.Accept]] (method: belongs_to)
- [[safe-socket/auto_tls_test.go.md|remoteAddrOverrideListener]] (struct: belongs_to)
- [[safe-socket/auto_tls_test.go.md|remoteAddrOverrideListener]] (struct: defines_method)
- [[safe-socket/auto_tls_test.go.md|writeCustomWindowLeaf]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|writeSelfSignedFleetCertsTB]] (function: belongs_to)
- [[safe-socket/auto_tls_test.go.md|writeSelfSignedFleetCerts]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
