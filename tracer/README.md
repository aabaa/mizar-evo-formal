# Tracer

Reference source-to-FOL translation in Mizar-evo Algorithm. Owns independent AST validation, resolution, typing, obligation generation and provenance. [TR-01/v1 architecture](architecture.md) (#10) drafts the pure request/result contract, phase gates, exact premise/provenance requirements, parser boundary and execution plan. [Boundary examples](../tests/tracer-boundary.md) use hand-authored inputs without a parser; [self-review](review.md) records checks and blockers. Independent audit is pending.

Initially consume hand-authored ASTs or pre-elaboration output via a separate syntax-only adapter from the pinned external parser. Source-to-AST fidelity remains trusted until #15. Implementation follows in #16/#17, transport/adapter in #18. No executable Tracer or selected runtime/codec exists; no translation, acceptance or proof is claimed.
