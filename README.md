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

## Current status

Bootstrap only. No formal proof, executable Tracer, runtime or verification result is claimed. The reviewed upstream revision and supported fragment are selected in issue #2. Drafting, mechanical checking, execution and proof status are recorded separately.

Use [GitHub Issues](https://github.com/aabaa/mizar-evo-formal/issues) and PRs for task management. See [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md).

## License

[MIT](LICENSE) for original project material; third-party material retains its own license and attribution.
