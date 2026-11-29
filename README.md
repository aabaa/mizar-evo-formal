# Mizar Evolution Formal

An independent formal specification and reference translation of Mizar-evo, written in Mizar-evo itself. The research goal is to establish source-to-FOL correspondence and verification-condition soundness, and to verify the reference Tracer algorithms against those definitions.

The upstream language specification is the starting authority; the production Rust implementation is a comparison target, not a semantic oracle. Tracer semantic algorithms are implemented in Mizar-evo Algorithm over independent unresolved ASTs. Initially, a pinned external lexer/parser and a separate syntax-only adapter supply ASTs; the Host Wrapper handles I/O, execution transport and parser invocation, never semantic analysis. Source-to-AST correctness remains a trust assumption until #15.

## Layout

- [formal/](formal/README.md): mathematical definitions and proofs
- [tracer/](tracer/README.md): independent reference algorithms
- [host/](host/README.md): byte I/O and runtime adapter
- [tests/](tests/README.md): conformance and differential fixtures
- [Architecture](docs/architecture.md): research boundaries and status vocabulary
- [Roadmap](docs/roadmap.md): dependency-aware execution guide
- [Upstream specification pin](docs/upstream-spec.md), [fragment inventory](docs/supported-fragments.md) and [parser boundary](docs/parser-boundary.md)

## Current status

Issue #2 pins upstream specification `22d63fd0673b9b00e589ef4c363f67ca350277ec` and records the INIT-02/v1 fragment inventory. This selects a research scope. [FOL-01/v1](formal/fol/README.md) (#4) adds drafted independent FOL signatures and syntax with scoped well-formedness and malformed examples; its Mizar-evo files have not been mechanically accepted. [FOL-02/v1](formal/fol/binding.md) (#5) extends that interface with drafted binding identity, FV/freshness, renaming and capture-avoiding simultaneous substitution; its 47 examples and 19 lemmas remain open, and its authored sources reject at the unchanged parser pin. [FOL-03/v1](formal/fol/semantics.md) (#6) adds drafted model theory, local semantic consequence and substitution targets, with 54 open examples and 12 open lemmas; its three authored files also reject at the unchanged parser pin. Source guards and foundation-model existence remain explicit conditional obligations. [LIB-01/v1](formal/foundation/README.md) (#3) drafts foundation values, operations and pure Algorithm constructors, with [syntax/checker/runtime capability probes](tests/capabilities/README.md). PR #30 round 1 aligns integer values and division with pinned MML sources and uses the owner-approved, pending predicate-parentheses extension. Four revised files are syntax-blocked at the unchanged tool pin; the constructor wrapper is syntax-clean with unchecked imports. Dependency checking, verification and runtime execution remain blocked or deferred. No formal proof, executable Tracer, runtime or language verification result is claimed. Drafting, mechanical checking, execution and proof status are recorded separately.

[SRC-01/v1](formal/source/README.md) (#8) drafts exact-byte tokens/spans and an independent unresolved S0 AST contract, with parser-free hand-authored fixtures and 66 open structural expectations. Its authored files reject at the unchanged syntax pin; temporary prefix variants are syntax-clean with unchecked imports. Structural validity does not establish source-to-AST correspondence, resolution or proof acceptance. See the [self-review](formal/source/review.md).

[SRC-02/v1](formal/source/environments.md) (#9) drafts explicit environments, declaration identity, lexical scope/shadowing, dependency order, public re-export visibility and unique resolution over S0. Its 48 expectations and concrete missing/ambiguous-reference traces remain open. Both authored files reject at the unchanged syntax pin; temporary prefix variants are syntax-clean with unchecked imports. Resolution supplies identities only; typing, acceptance, core authentication and proof remain deferred. See the [self-review](formal/source/environment-review.md).

[TR-01/v1](tracer/architecture.md) (#10) drafts the AST-first Tracer architecture, pure input/result and diagnostic contract, exact premise/provenance boundary, and runtime capability plan. The [host contract](host/boundary.md) defines byte transport and process outcomes; [parser-free examples](tests/tracer-boundary.md) remain design expectations. No Tracer, adapter, runtime or payload codec is implemented/selected, and no Algorithm execution or proof is claimed. See the [self-review](tracer/review.md); independent audit is pending.

Use [GitHub Issues](https://github.com/aabaa/mizar-evo-formal/issues) and PRs for task management. See [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md).

## License

[MIT](LICENSE) for original project material; third-party material retains its own license and attribution.
