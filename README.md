# Mizar Evolution Formal

An independent formal specification and reference translation of Mizar-evo, written in Mizar-evo itself. The primary route is translation validation: the independent Tracer constructs reference FOL obligations, and a separate Translation Checker checks that actual production obligations suffice for them under a justified common background/signature/context alignment. Source-to-FOL correspondence, verification-condition soundness and Tracer/Checker refinement remain research proof goals.

[ASSURE-01/v1](formal/soundness.md) (#23) develops conditional derivations for
S0 correspondence, staged reference sufficiency and Algorithm VC soundness,
with concrete [STG1 targets](formal/soundness-stg1.md) and explicit stage-local
P-to-R composition. Four authored derivation bodies and all main soundness
targets remain open; the fixed parser rejects the authored predicate syntax.
No mechanically checked proof or completed soundness claim is made. See the
[self-review and blockers](formal/soundness-review.md).

The upstream language specification is the starting authority; the production Rust implementation is a comparison target, not a semantic oracle. Tracer and Checker semantic algorithms are to be written in Mizar-evo Algorithm; reference generation consumes independent unresolved ASTs. Initially, a pinned external lexer/parser and a separate syntax-only adapter supply ASTs; the Host Wrapper handles I/O, execution transport and parser invocation, never semantic analysis. Source-to-AST correctness remains a trust assumption until #15’s correspondence and refinement obligations are proved.

## Shared library boundary

The approved [Phase 4 Batch 19A design](https://github.com/aabaa/mizar-evo/blob/34ce7334ca03d3fa4f9d90aced431e5952d76b77/doc/design/spec_phase4_19a_decisions.md#q6--delivery-and-quality) places the shared mathematical Foundation and executable Stdlib in [mizar-evo-base](https://github.com/aabaa/mizar-evo-base), independently obtainable from the large MML repository. Formal may consume the necessary Base packages at reviewed compatible revision pins. Base must not depend on Formal or MML. Existing LIB-01 drafts, conditional obligations, foundation-model and representation correspondence, and independent source/AST/FOL/evidence assurance remain explicit. Reconcile shared mathematical definition ownership against Base before changing imports; independent reference semantics must not use the production implementation as an oracle. Base currently contains bootstrap documentation only, so no dependency or proof status changes here. G3 continues to cover the applicable imported prerequisites and entire G2 release corpus; no new release gate is introduced.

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

[SRC-01/v1.1](formal/source/README.md) (#8) drafts exact-byte tokens/spans and an independent unresolved S0 AST contract, with parser-free hand-authored fixtures and 70 open structural expectations (four added by #16). Its authored files reject at the unchanged syntax pin; temporary prefix variants are syntax-clean with unchecked imports. Structural validity does not establish source-to-AST correspondence, resolution or proof acceptance. See the [self-review](formal/source/review.md).

[SRC-02/v2](formal/source/environments.md) (#9) drafts explicit environments, declaration identity, lexical scope/shadowing, dependency order, public re-export visibility and unique resolution over S0. Its 50 expectations and concrete missing/ambiguous-reference traces remain open. Both authored files reject at the unchanged syntax pin; temporary prefix variants are syntax-clean with unchecked imports. Resolution supplies identities only; typing, acceptance, core authentication and proof remain deferred. See the [self-review](formal/source/environment-review.md).

[SRC-03/v1](formal/source/types-registration.md) (#11) drafts explicit object/set guards, signed unary attributes with declared-base applicability, existence/coherence obligations, item-ordered activation and finite registration closure on existing terms. The selected mathematical fragment includes unparameterized existential/conditional and closed ground-functorial registrations; S0 source syntax remains unchanged. Its 55 examples and 19 correctness targets are open. All four authored files reject at the unchanged syntax pin; temporary prefix variants are syntax-clean with unchecked imports. No typing execution, accepted registration, foundation model or proof is claimed. See the [self-review and owner findings](formal/source/type-registration-review.md).

[SRC-04/v1](formal/source/definitions.md) (#12) drafts fresh unary predicate/functor definitions and unparameterized modes over SRC-03 types, with explicit guarded FOL formulas, existence/typed uniqueness, optional RHS coherence, exact mode inhabitation and separate receipt/release conditions. Its 49 examples and 15 correctness targets remain open. All three authored files reject at the unchanged syntax pin; temporary prefix copies are syntax-clean with unchecked imports. Source declaration integration, static typing/definedness, evidence authentication and proofs remain deferred. See the [self-review and owner findings](formal/source/definition-review.md).

[SRC-05/v1](formal/source/elaboration.md) (#13) drafts separate ordinary-root
overload, identity-term widening, explicit value-template and guarded unary-chain
reduction families. Complete alternatives, equivalent-root ambiguity,
capture-safe simultaneous substitution and pattern/guard/FQN priorities have
[45 hand cases](formal/source/elaboration-fixtures.md), 44 open expectations
and 18 open theorem targets. All six authored files reject at the unchanged
syntax pin; temporary prefix copies are syntax-clean with unchecked imports.
Structure views, redefinitions, type/schema-parameter templates and general
reductions are excluded. No semantic execution or proof is claimed; see the
[self-review](formal/source/elaboration-review.md).

[SRC-06/v1](formal/source/translation.md) (#14) drafts independent S0 translation and source meaning, exact guarded proof sequents, complete pending bundles, source-ordered prerequisite ledgers and separate conditional registration/definition/claim use. Its 47 examples and 18 Mizar-evo theorem targets remain open, including the finite staged-origin sufficiency target and declaration/introduction/use ordering. All seven authored sources reject at the unchanged pin; temporary prefix copies are syntax-clean with unchecked imports. No typing, translation execution, evidence acceptance or proof is claimed. See the [self-review](formal/source/translation-review.md) and [complete parser-free traces](formal/source/translation-fixtures.md). D2 is owner-decided (explicit fallback required); conditional definitions remain unsupported and the specification pin is unchanged.

[TR-01/v1](tracer/architecture.md) (#10, PR #35 round 1) drafts AST-first reference generation and the separate pure Algorithm Translation Checker (#19). The target is `B |= (AND production obligations) -> (AND reference obligations)`, using correctly closed complete sequents and justified background/signature/context alignment. The [host contract](host/boundary.md) transports both inputs/results; #18 owns export/transport integration only. [Parser-free paired examples](tests/tracer-boundary.md) remain design expectations. Production export is untrusted; validation alone establishes no production validity, Kernel acceptance, source validity or original theorem proof. Ordinary validation does not re-prove the reference bundle or replay production certificates; #7/#25 are separate assurance, composed in #26. No Tracer, Checker, adapter, runtime or codec is implemented/selected, and no Algorithm execution or proof is claimed. See the revised [self-review](tracer/review.md); independent audit of the revised head is pending.

[TR-03/v1](tracer/resolution-typing.md) (#16) adds draft Mizar-evo Algorithm routines for structural preflight, explicit environments/scope resolution, finite type/attribute closure, conditional prerequisite support and frozen declaration validation. SRC-01/v1.1 fixes empty-slice bounds; SRC-02/v2 applies the explicit owner E1 overlay with separate term/citation lookup. Authored routines remain syntax-blocked; executable predicate/library bindings, runtime, authentication and proofs remain unavailable or deferred. No accepted environment or proof is produced. See the [self-review](tracer/resolution-typing-review.md).

[TR-04/v1](tracer/reference-translation.md) (#17) adds draft Mizar-evo Algorithms for independent S0 FOL translation, complete pending obligations, staged resolved registration/definition goals and reusable conditional typing snapshots. [Concrete hand-authored ASTs and 43 draft checks](tests/tracer/translation.md) remain unexecuted. All seven new authored implementation/test files reject at the unchanged syntax pin; temporary prefix copies are syntax-clean with unchecked imports. Authentication, executable bindings, runtime/codec, public request/diagnostic integration and proofs remain blocked/deferred. No accepted status, source-fidelity, translation execution or proof is claimed. See the [self-review and audit handoff](tracer/reference-translation-review.md).

[HOST-01/v1](host/README.md) (#18) implements exact byte/process transport and a separately identified syntax-only adapter using the pinned external parser. Twenty-five transport/syntax tests execute, including invalid inputs, complete code-token consumption controls and the independent SRC-01 fixture tables. Runtime/codec, actual complete production export and semantic Tracer/Checker execution remain unavailable; no accepted status or proof is produced. See the [self-review and capability findings](host/review.md).

Use [GitHub Issues](https://github.com/aabaa/mizar-evo-formal/issues) and PRs for task management. See [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md).

[TEST-01/v1](tests/corpus/README.md) (#20) adds a reproducible corpus runner, version-bound source/hand-AST fixtures, 35 independent paired-bundle designs and resolved release/model-expansion regressions. Available syntax/transport checks execute; semantic Tracer/Checker and actual production export comparisons are explicitly deferred or blocked. Agreement does not establish correctness; no new formal proof is claimed. See the [self-review](tests/corpus/review.md).

[FOL-04/v1](formal/fol/evidence.md) (#7) adds a draft evidence format and
reference FOL replay rules, with whole-sequent substitution, eigenvariable
conditions and equality. Its independent SAT route specifies ordered-hint RUP
over an exact initial CNF and the separate FOL instance/polarity/encoding
composition. Nine soundness targets and all hand examples remain open;
checker implementation is deferred to #25. This adds no dependency or evidence
route to structural #19 validation. See the [self-review](formal/fol/evidence-review.md).

[ASSURE-03/v1](checker/README.md) (#25) adds draft independent ordered-hint
RUP/FOL replay Algorithms, exact FullTruthTableTseitin/v1 reconstruction and
explicit mathematical FOL-to-SAT composition. Five regression entry Algorithms
remain unexecuted; six additional targets and the nine FOL-04 targets remain
open. Seven authored implementation/specification files reject at the unchanged
syntax pin; five fixture/test files are syntax-clean with unchecked imports.
Runtime/codec, executable bindings, authentication and production correspondence
remain blocked. No evidence acceptance, soundness proof or production Kernel
verification is claimed. See the [self-review](checker/review.md).

## License

[MIT](LICENSE) for original project material; third-party material retains its own license and attribution.

[TR-05/v1](tracer/validation.md) (#19) adds a separate draft pure Mizar-evo Translation Checker for exact common-signature/event/context identity alignment, structural/alpha identity, premise weakening and immediate conjunction projection. Complete independent reference-input/output replay, per-side origin/prerequisite admission and every-row coverage precede its finite checked basis. [Six draft test Algorithms / 54 comparisons](tests/tracer/validation.md) preserve the corrected three-layer corpus boundary; all remain unexecuted. Nine soundness/embedding/closure targets are open. Runtime/library/codec, authentication and genuine complete production export remain blocked; no validation execution, production validity or proof is claimed. See the [self-review](tracer/validation-review.md).

[SRC-07/v1](formal/source/algorithms.md) (#21) drafts initialized scalar-block
operational semantics and independent reference VCs for assignment, assertions,
branching, value return/failure, nonempty Pick and annotated while loops with
break/continue. Partial/safety and total normal return are distinct; complete
prerequisite packages, 37 hand case groups, 17 open expectations and 11 open
theorem targets retain explicit source/stage/model assumptions. All six authored
sources reject at the unchanged predicate-parentheses pin; temporary prefix
copies are syntax-clean with unchecked imports. No semantic execution or proof
is claimed. See the [self-review](formal/source/algorithm-review.md).

[TR-06/v1](tracer/algorithm-obligations.md) (#22) adds draft pure Algorithm
VC generation against SRC-07, exact occurrence/state/path/loop metadata and
complete earlier staged prerequisites. Its conservative separate comparison
entry reuses #19 for genuinely matching identity partitions and refuses
split/merge gaps. Five test Algorithms / 34 draft groups retain the 37 earlier
case groups and 17 open expectations unchanged. Five new authored files reject
at the unchanged syntax pin; the fixture file is syntax-clean with unchecked
imports. All six separate prefix copies are syntax-clean. No semantic
execution, mechanical acceptance or proof is claimed; source/static bindings,
runtime/codec and genuine complete export remain blocked. See the
[self-review](tracer/algorithm-obligations-review.md).

[ASSURE-02/v1](tracer/refinement.md) (#24) adds draft normal-return contracts
for TR-03–06, exact success/error payload shapes, closure/coverage invariants,
missing support/composition targets and two stage-transfer derivation bodies.
All 55 Tracer/Checker Algorithms now expose postconditions, with raw traversal
shape deliberately separated from checked semantic wrappers. No contract or
proof is mechanically accepted; the pinned syntax probe reproduces predicate
parentheses and quantified-header blockers. Runtime/codec, executable bindings,
authentication and actual production export remain separate gates. See the
[self-review](tracer/refinement-review.md). The owner closed #24's draft-contract
milestone after PR #55; [Issue #56](https://github.com/aabaa/mizar-evo-formal/issues/56)
retains all proof acceptance criteria. The [continuation check](tracer/proof-continuation-review.md)
reproduces syntax rejection at both the pin and current upstream; no refinement
proof has been mechanically checked.

[TR-02/P0](formal/source/parsing.md) (#15) selects certificate checking over
independent parse construction for a bounded closed-formula fragment. Three
draft Algorithm routines check original lexical boundaries, exact ordered
terminal yields, grammar/grouping and AST spans against caller-frozen bytes
and identity. Nineteen draft comparisons remain unexecuted; four new real
parser/representation tests execute, including a token-preserving wrong-grouping
control. Five auxiliary targets and all soundness/completeness/refinement
obligations remain open. The [HOST-01 correspondence follow-up](formal/source/parsing.md#host-01-source-correspondence-b1n1)
retains separate parser/export/adapter/build hypotheses. The initial parser
remains trusted; no source-fidelity proof or runtime acceptance is claimed.
See the [self-review](formal/source/parsing-review.md).
