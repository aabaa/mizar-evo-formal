# Host Wrapper

Byte I/O and execution transport only. [TR-01/v1 host boundary](boundary.md) (#10) drafts allowed operations, a small wire envelope, process failure states and the separation from semantic results. [Tracer architecture](../tracer/architecture.md) compares MVM, extraction and an independent interpreter; runtime, payload codec and host language remain unselected pending actual capabilities in #18. No implementation exists yet.

May invoke a pinned external parser and transport its unresolved AST via a separately revisioned syntax-only adapter. No semantic transformation or proof acceptance. Source-to-AST correspondence is initially trusted. Hand-authored AST inputs bypass parser invocation. No new language I/O/FFI features or host semantic fallback are introduced.
