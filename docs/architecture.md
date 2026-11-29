# Architecture and research boundary

This document records the design boundary (#1), refined by [TR-01/v1](../tracer/architecture.md) (#10), not a completed formal specification or executable Tracer. The [pure host contract](../host/boundary.md) and [parser-free boundary examples](../tests/tracer-boundary.md) give the detailed interfaces and deferred checks.

## Authority and independence

The [reviewed, revision-pinned Mizar-evo language specification](upstream-spec.md) (#2) is the starting authority. An independent mathematical definition is developed in Mizar-evo; discrepancies with upstream prose or grammar are reported and resolved explicitly. The production Rust processor is a comparison target, not a semantic oracle. Track specification and toolchain revisions separately.

[SRC-02/v1](../formal/source/environments.md) (#9) drafts the next independent boundary: explicit environment inputs, declaration identity, lexical scope, exact dependency closure/order, public re-export visibility and unique binding resolution. A resolution graph identifies declarations; it supplies no accepted premise or theorem status. Core authentication/interpretation, typing and executable Tracer remain separate obligations.

The initial mathematical layers are FOL signatures, syntax, binding and substitution, model semantics and consequence; then source syntax, environments, types, registration, definitions and proof obligations. [SRC-01/v1](../formal/source/README.md) (#8) drafts the independent unresolved source contract: exact byte provenance, explicit binder occurrences, raw notation/alternatives and unsupported carriers; its structural predicates do not assert parsing fidelity or resolution. Algorithm state and VC semantics follow. The [INIT-02/v1 inventory](supported-fragments.md) selects the initial fragment; [FOL-01/v1](../formal/fol/README.md) (#4) drafts locally nameless binding with finite derivation witnesses; [FOL-02/v1](../formal/fol/binding.md) (#5) adds drafted binding/substitution relations and open obligations on that interface; [FOL-03/v1](../formal/fol/semantics.md) (#6) drafts set-coded interpretations, evaluation/satisfaction and local consequence, retaining source guards and foundation assumptions as conditional obligations; mechanical acceptance remains separate. Unsupported constructs must be reported, never approximated silently.

## Tracer and host

Target pipeline (design, not implemented):

    exact source bytes + explicit syntax environment (if required)
        -> pinned external lexer/parser + syntax-only adapter (initially trusted)
        -> independent unresolved AST (or hand-authored AST fixture)
        -> Tracer (Mizar-evo Algorithm) + explicit dependency inputs
        -> structural validation
        -> resolution and typing
        -> FOL obligations + exact premise IDs + provenance + diagnostics
        -> optional evidence search / independent evidence checking

The host reads/writes bytes, transports execution inputs/outputs, invokes the external parser, runtime or ATP and captures results. The separate syntax-only adapter maps pre-elaboration output into the independent AST contract, preserving unresolved notation and alternatives when needed; it must not perform semantic analysis. Host and adapter must not resolve names or types, elaborate, rewrite logical premises, generate obligations, or accept proofs. The external parser/adapter is initially trusted for faithful source-to-AST correspondence. Structural AST validation does not establish that correspondence. Hand-authored ASTs bypass the parser. #15 later investigates certificate checking or independent verified parsing, including lexing and ambiguity rules. No semantic fallback in Rust or another host language.

TR-01/v1 specifies explicit pinned request/dependency inputs and disjoint invalid/unsupported/resolution-error/typing-error/blocked/generated results. `Generated` contains complete FOL obligations, exact premise IDs, prerequisites and provenance, with acceptance unset. Normal semantic error returns are distinct from unavailable/failed/incomplete runtime or transport observations. MVM is the first execution route to re-evaluate once authentic producers exist; extraction and an independent interpreter have separate gates. No runtime is selected at this pin. #18 must demonstrate a runtime and lossless payload codec under the small transport envelope, and freeze the concrete external export/snapshot schema. Unavailable execution does not block mathematical drafts.

## Assurance

The formal semantics and reference algorithms are separate deliverables. State theorems relating independent AST interpretation to FOL obligations, then prove refinement of Tracer algorithms. A strict source-text guarantee additionally requires faithful source-to-AST correspondence (#15). An independent FOL evidence checker is a separate component; ATP success alone is not checked evidence. Differential tests compare resolved identities, exact premises and obligations, not only verdicts. Agreement is not soundness.

Self-hosting does not remove bootstrap trust: distinguish logic/foundation, the toolchain that checks formal proofs, execution runtime, host byte transport, and external proof search. Record which assumptions are discharged and which remain.

## Status vocabulary

- Drafted: artifact exists; no mechanical acceptance implied.
- Mechanically checked: named tool/revision accepted the stated artifact; record what was checked.
- Executed: named runtime/revision produced observed output; no proof implied.
- Proved: stated theorem has a mechanically checked proof, with assumptions and scope identified. Informal arguments are labeled separately.

These are independent dimensions, not automatic promotions. Unsupported, blocked and failed are explicit outcomes. Do not label an obligation accepted merely because it was generated.

## Open questions

The initial pin and fragment are recorded in #2's inventory; [owner findings and parser/runtime limitations](parser-boundary.md) remain explicit. [LIB-01 capability probes](../tests/capabilities/README.md) (#3) record syntax and bounded upstream checker/VC observations alongside dependency and runtime blockers. Mechanical acceptance and proofs for the drafted FOL syntax (#4), executable library refinements, the demonstrated runtime/payload codec/adapter (#18), and evidence calculus (#7) remain open. [TR-01's self-review and owner handoff](../tracer/review.md) record the architecture checks and unchanged blockers. PR #30 round 1 follows the owner-approved predicate-parentheses direction, with upstream grammar/compatibility review pending and the language/tool pin unchanged. Revised source rejection remains explicit; no extension implementation, host language or crate framework is selected here.
