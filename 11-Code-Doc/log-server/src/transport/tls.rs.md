---
source: log-server/src/transport/tls.rs
workspace: log-server
type: code-mirror
status: auto-generated
last_sync: 2026-12-26T05:51:11.170979+00:00
---

# Mirror: tls.rs

## 📝 Description
Automatically generated mirror for `log-server/src/transport/tls.rs`.

> **Essential Process**:
> ! Cold-path X.509 TLS/mTLS acceptor builder and zero-dependency ASN.1 DER ! peer identity extractor (CommonName + SPIFFE URI SAN service account) for ! dual-mode auto-hello SafeSocket TCP connections in log-server. ! Failure Policy: Fail-fast at server startup when strict/remote_only TLS ! credentials are missing or unreadable; reject spoofed HelloMsg identities. ! ! DATA FLOW: ! 1. LocalTLSConfig + BASTIEN_TLS_* -> build_tls_acceptor() -> Option<Arc<TlsAcceptor>> ! 2. Accepted TlsStream peer cert DER -> extract_verified_peer_identities() -> Vec<String> ! ! KEY PARAMETERS: ! - local_tls: Service-private X.509 cert_file, key_file, ca_file, verify_client. ! - tls_mode: Active TLS policy ("auto", "remote_only", "strict", "disabled"). use std::fs::File; use std::io::BufReader; use std::net::IpAddr; use std::path::Path; use std::sync::Arc; use crate::line_str; use crate::utils::terminal_ui::print_internal_log; use microservice_toolbox::config::LocalTLSConfig; use rustls::server::WebPkiClientVerifier; use rustls::{RootCertStore, ServerConfig}; use rustls_pki_types::CertificateDer; use tokio_rustls::TlsAcceptor; const DEFAULT_SYSTEM_TLS_DIR: &str = "/etc/bastien/tls";

## 🏗️ Architectural Context
<!-- SYNC:START -->
### 📦 Dependencies (Outbound)
- [[log-server/src/transport/tls.rs.md|TempTlsDir.drop]] (method: defines_method)
- [[log-server/src/transport/tls.rs.md|TempTlsDir.new]] (method: defines_method)
- [[log-server/src/transport/tls.rs.md|TempTlsDir.path]] (method: defines_method)

### 🔌 Consumers (Inbound)
- [[log-server/src/transport/tls.rs.md|CN_OID]] (constant: belongs_to) — *1. Extract CommonName attributes strictly from TBSCertificate.subject (never Issuer)*
- [[log-server/src/transport/tls.rs.md|DEFAULT_SYSTEM_TLS_DIR]] (constant: belongs_to)
- [[log-server/src/transport/tls.rs.md|TempTlsDir.drop]] (method: belongs_to)
- [[log-server/src/transport/tls.rs.md|TempTlsDir.new]] (method: belongs_to)
- [[log-server/src/transport/tls.rs.md|TempTlsDir.path]] (method: belongs_to)
- [[log-server/src/transport/tls.rs.md|TempTlsDir]] (struct: belongs_to)
- [[log-server/src/transport/tls.rs.md|TempTlsDir]] (struct: defines_method)
- [[log-server/src/transport/tls.rs.md|build_hello_frame]] (function: belongs_to)
- [[log-server/src/transport/tls.rs.md|build_packed_log_frame]] (function: belongs_to)
- [[log-server/src/transport/tls.rs.md|build_tls_acceptor]] (function: belongs_to) — *Builds an optional mTLS/TLS TlsAcceptor once on the cold path before binding TcpListener.*
- [[log-server/src/transport/tls.rs.md|extract_spiffe_service_account]] (function: belongs_to)
- [[log-server/src/transport/tls.rs.md|extract_verified_peer_identities]] (function: belongs_to) — *- SPIFFE URI SAN service accounts (`[6] IMPLICIT IA5String`, tag `0x86`, `spiffe://.../sa/<svc>`)*
- [[log-server/src/transport/tls.rs.md|extract_x509_subject_slice]] (function: belongs_to) — *so Issuer CommonName attributes can never be mistaken for the leaf Subject CommonName.*
- [[log-server/src/transport/tls.rs.md|generate_openssl_mtls_bundle]] (function: belongs_to)
- [[log-server/src/transport/tls.rs.md|is_local_peer_ip]] (function: belongs_to) — *Reports whether a peer IP address is local to this host (loopback or matches explicit local bind IP).*
- [[log-server/src/transport/tls.rs.md|matches_verified_identity]] (function: belongs_to) — *matches any verified X.509 certificate identity (CN or SPIFFE URI SAN service account).*
- [[log-server/src/transport/tls.rs.md|normalize_service_slug]] (function: belongs_to) — *Normalizes a service identifier to lowercase hyphenated slug form ('_' -> '-').*
- [[log-server/src/transport/tls.rs.md|normalize_tls_mode]] (function: belongs_to) — *Canonicalizes a TLS mode string, defaulting empty values to BASTIEN_TLS_MODE or "auto".*
- [[log-server/src/transport/tls.rs.md|parse_der_length]] (function: belongs_to) — *Parses DER length field starting at `data[pos]`, returning `(length, next_pos)`.*
- [[log-server/src/transport/tls.rs.md|read_der_tlv]] (function: belongs_to) — *Steps over a single DER TLV starting at `pos`, returning `(tag, content_slice, next_pos)`.*
- [[log-server/src/transport/tls.rs.md|resolve_default_tls_files]] (function: belongs_to) — *$BASTIEN_TLS_DIR, or /etc/bastien/tls (never implicitly reading ~/.bastien/tls).*
- [[log-server/src/transport/tls.rs.md|test_auto_mode_ignores_unprovisioned_prepopulated_cert_paths_and_fails_on_partial]] (function: belongs_to)
- [[log-server/src/transport/tls.rs.md|test_der_extract_cn_and_spiffe_identities]] (function: belongs_to)
- [[log-server/src/transport/tls.rs.md|test_dual_mode_tcp_server_local_plaintext_mtls_and_spoof_rejection]] (function: belongs_to)
- [[log-server/src/transport/tls.rs.md|test_log_server_run_returns_clean_err_without_joinhandle_panic_on_strict_tls_failure]] (function: belongs_to)
- [[log-server/src/transport/tls.rs.md|test_strict_mode_without_certs_fails_fast]] (function: belongs_to)
<!-- SYNC:END -->

## 🔍 Implementation Details
(Add manual notes here)
