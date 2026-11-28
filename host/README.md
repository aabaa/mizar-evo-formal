# Host Wrapper

Byte I/O and execution transport only. Runtime and host language are open decisions (#10, #18). May invoke a pinned external parser and transport its unresolved AST via a separately identified syntax-only adapter. No semantic transformation or proof acceptance. Source-to-AST correspondence is initially trusted. No implementation exists yet.
