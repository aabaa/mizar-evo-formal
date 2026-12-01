# Architecture and research boundary

This document records the design boundary (#1), refined by [TR-01/v1](../tracer/architecture.md) (#10), not a completed formal specification or executable Tracer. The [pure host contract](../host/boundary.md) and [parser-free boundary examples](../tests/tracer-boundary.md) give the detailed interfaces and deferred checks.

## Authority and independence

The [reviewed, revision-pinned Mizar-evo language specification](upstream-spec.md) (#2) is the starting authority. An independent mathematical definition is developed in Mizar-evo; discrepancies with upstream prose or grammar are reported and resolved explicitly. The production Rust processor is a comparison target, not a semantic oracle. Track specification and toolchain revisions separately.

[SRC-02/v2](../formal/source/environments.md) (#9) drafts the next independent boundary: explicit environment inputs, declaration identity, lexical scope, exact dependency closure/order, public re-export visibility and unique binding resolution. A resolution graph identifies declarations; it supplies no accepted premise or theorem status. Core authentication/interpretation, typing and executable Tracer remain separate obligations.

[SRC-03/v1](../formal/source/types-registration.md) (#11) drafts object/set guards, signed unary attributes with declared-base applicability, separate existence/coherence obligations and finite closure on frozen existing terms. Activation is conditional on external correctness evidence, visibility and strict source order; generated goals do not activate themselves. Its restricted resolved registration interface does not extend S0 or authenticate declaration meanings. Guard/obligation/closure soundness and termination targets are open, and actual core/evidence/source integration remains a separate obligation.

[SRC-04/v1](../formal/source/definitions.md) (#12) drafts fresh unary predicate/functor definitions and unparameterized modes over SRC-03 normalized types. Admissibility goals use only the old signature/background; pending defining equations never prove themselves. Full mode inhabitation evidence is required at the declaration site. Candidate defining formulas, semantic admissibility, external authenticated source-typing/definedness/proof receipts and release/visibility are distinct. No receipt or accepted theorem is produced; source declaration integration and all soundness targets remain open, with no change to S0.

[SRC-05/v1](../formal/source/elaboration.md) (#13) drafts four separate resolved
families: ordinary-root overload over conflict-free type closure; implicit and
same-radix `qua` widening; explicit value-template formula instances; guarded
unary-chain reductions with fixed innermost/pattern/guard/FQN strategy.
Exact alternatives and pending guards do not authenticate complete source
lookup, schema validity or active equality receipts. Structure views,
redefinitions, type/schema-parameter templates and general reductions remain
unsupported. All semantic execution and 18 theorem targets are deferred;
S0, Tracer and Checker behavior are unchanged. See the
[per-family status and self-review](../formal/source/elaboration-review.md).

[SRC-06/v1](../formal/source/translation.md) (#14) drafts the independent S0 reference judgments: guarded translation, separate source interpretation, exact local proof sequents and complete pending bundles with source-ordered transitive prerequisite IDs. Conditional reference registration/definition/theorem use stays separate from accepted activation/release and unconditional background. Fresh definitions require staged model-extension edges after old-signature introduction conditions, exact inhabitation and static gates; a finite mathematical origin derivation binds every premise and support to its context/event/stage. Type/static inputs are frozen at declaration, introduction goals precede extension, and later use cannot repair missing declaration evidence. The S0 sufficiency targets and staged generalization remain open. No Tracer, typing/evidence producer or semantic execution is supplied.

The initial mathematical layers are FOL signatures, syntax, binding and substitution, model semantics and consequence; then source syntax, environments, types, registration, definitions and proof obligations. [SRC-01/v1](../formal/source/README.md) (#8) drafts the independent unresolved source contract: exact byte provenance, explicit binder occurrences, raw notation/alternatives and unsupported carriers; its structural predicates do not assert parsing fidelity or resolution. Algorithm state and VC semantics follow. The [INIT-02/v1 inventory](supported-fragments.md) selects the initial fragment; [FOL-01/v1](../formal/fol/README.md) (#4) drafts locally nameless binding with finite derivation witnesses; [FOL-02/v1](../formal/fol/binding.md) (#5) adds drafted binding/substitution relations and open obligations on that interface; [FOL-03/v1](../formal/fol/semantics.md) (#6) drafts set-coded interpretations, evaluation/satisfaction and local consequence, retaining source guards and foundation assumptions as conditional obligations; mechanical acceptance remains separate. Unsupported constructs must be reported, never approximated silently.

## Tracer and host

Primary route (design, not implemented; [owner direction](https://github.com/aabaa/mizar-evo-formal/pull/35#issuecomment-7253762379)):

    exact source bytes + explicit syntax environment (if required)
        -> pinned external lexer/parser + syntax-only adapter (initially trusted)
        -> independent unresolved AST (or hand-authored AST fixture)
        -> Tracer (Mizar-evo Algorithm) + explicit dependency inputs
        -> structural validation, independent resolution/typing
        -> complete reference FOL obligation bundle R

    actual production verification-boundary FOL export -> untrusted bundle P
    R + P + explicit justified background/identity/context alignment
        -> separate Translation Checker (pure Mizar-evo Algorithm, #19)
        -> Validated / NotValidated / Unsupported / Blocked

    production obligation validity / Kernel evidence assurance (#7/#25)
        -> separate assurance track, composed conditionally in #26

Ordinary translation validation checks sufficiency, not a second proof of R or replay of production certificates. The checker first uses structural/alpha identity and exact context matching; checked local rewrites/implication certificates may follow. ATP bridge-certificate search is optional, requires independently checked evidence or a proved checker rule, and is not an initial-path prerequisite. Full reference ATP is research/debug only.

The host reads/writes bytes, transports execution inputs/outputs, invokes the external parser, runtime or ATP and captures results. The separate syntax-only adapter maps pre-elaboration output into the independent AST contract, preserving unresolved notation and alternatives when needed; it must not perform semantic analysis. Host and adapter must not resolve names or types, elaborate, rewrite logical premises, generate obligations, compare semantics, or accept proofs. The external parser/adapter is initially trusted for faithful source-to-AST correspondence. Structural AST validation does not establish that correspondence. Hand-authored ASTs bypass the parser. #15 later investigates certificate checking or independent verified parsing, including lexing and ambiguity rules. No semantic fallback in Rust or another host language.

TR-01/v1 specifies explicit pinned reference requests and disjoint invalid/unsupported/resolution-error/typing-error/blocked/generated results. `Generated` contains complete FOL obligations, exact premises/guards, contexts, prerequisites and provenance, with acceptance unset. A separate comparison request contains complete R and actual P, source/request/dependency/processor/exporter revisions, signatures/identity maps and justified alignment/background. Production export is an untrusted comparison input, never a source semantic oracle. #19 owns that comparison interface and all semantic adaptation; #18 owns transport/export integration only. Missing actual export is a blocker, not permission to reconstruct production semantics in the host.

[TR-05/v1](../tracer/validation.md) (#19) drafts this separate Checker with identity-only alignment, per-side staged-origin admission, complete independent reference association and finite every-row rule bases. Structural/alpha identity, premise weakening and immediate conjunction projection are its initial rules. Nonidentity mappings/groupings and other transformations refuse. Its tests and soundness targets remain unexecuted/unproved; runtime/codec/authentication and genuine complete P remain blocked.

Normal semantic results are distinct from unavailable/failed/incomplete runtime or transport observations. Checker unknown/timeout/error never validates, and a failed check is not a proved counterexample. MVM is the first execution route to re-evaluate once authentic producers exist; extraction and an independent interpreter have separate gates. No runtime is selected at this pin. #18 must demonstrate a runtime and lossless payload codec under the small transport envelope and integrate independently specified export schemas. Unavailable execution does not block mathematical drafts.

E1 is owner-decided (PR #34): variables and proposition labels may share spelling while lookup remains separate. SRC-02/v2 now implements the owner-approved E1 overlay at upstream task-contract revision `f3cf0b613403c4643128dae491b25c4313d18b40`: spelling sharing is legal, lookup stays role-directed, and same-role rules remain. The normative specification/tool pin is unchanged; upstream acceptance is unclaimed. [TR-03](../tracer/resolution-typing.md) records the draft routines and operational blockers.

## Assurance

For each complete bundle, represent sequents by correctly closed implications of exact premises to goals, with shared local assignment/binder scope and all guards, prerequisites and admissible external assumptions. Under a justified common background B, signature/identity interpretation and variable/context alignment, the required sufficient-condition direction is **`B |= (AND production obligations) -> (AND reference obligations)`**, not its converse. [TR-01's relation](../tracer/architecture.md#sufficient-condition-relation) specifies closure and the more general model/interpretation correspondence when signatures differ. Production-only axioms, extra premises, symbol identifications, Skolemization and definitional extensions require justification; a production theorem proved under unvalidated assumptions is insufficient. Complete coverage and an acyclic prerequisite ledger are mandatory; split/merged obligations need checked group implication, never positional matching.

#14/#17 retain independent reference semantics/generation. #23 owns reference sufficiency; #56, the proof successor to #24, owns Tracer refinement and checker soundness, including accepted rules and coverage. Closing #24's draft-contract milestone discharges no proof obligation. #21/#22 supply the bounded Algorithm drafts described below; the S0 route retains its own fragment. General FOL entailment is undecidable; there is no complete implication procedure or guaranteed lower cost promised. No second theorem prover is planned.

Validation is conditional: validity of actual P under the justified background, the sound P-to-R relation, reference sufficiency, complete correspondence and faithful inputs are needed for the supported AST guarantee. Validation alone implies no production Kernel acceptance, source validity or proof of the original theorem. #7/#25 establish separate evidence/Kernel assurance; #26 composes it with conditional translation validation. Strict source-text assurance additionally requires #15 source-to-AST correspondence. Independent evidence-checker existence, ATP success and differential agreement alone establish none of these results.

Self-hosting does not remove bootstrap trust: distinguish logic/foundation, the toolchain that checks formal proofs, execution runtime, host byte transport, and external proof search. Record which assumptions are discharged and which remain.

[FOL-04/v1](../formal/fol/evidence.md) (#7) now drafts explicit-premise FOL
replay and an independent ordered-hint RUP calculus. RUP soundness refers to
the exact initial CNF; FOL validity additionally requires checked instances,
equality, negated-goal polarity and a model-to-CNF preservation argument.
Logical rules, bundle admission and integrated validation remain separate.
A failed bridge attempt supplies no bridge credit; a different checked #19
rule may still validate the complete admitted comparison. Immutable association
binds the whole evidence request, payload and actual result invocation.
The nine targets remain open; no evidence checker, encoder or bridge integration
is implemented, and structural #19 gains no new dependency. See the
[self-review](../formal/fol/evidence-review.md).

[ASSURE-01/v1](../formal/soundness.md) (#23) now records the simultaneous
prefix/model/claim derivation, whole-sequent S0 argument, Algorithm safety and
all-choice termination dependencies, concrete STG1 instantiation and explicit
stage-local composition. It reuses the existing main targets and adds open
helpers and draft corollary bodies. No main target is discharged: authored
syntax, foundation/FOL proofs, model expansion, authentication and #24's
transfer/refinement remain separate blockers. See the
[self-review](../formal/soundness-review.md).

## Status vocabulary

- Drafted: artifact exists; no mechanical acceptance implied.
- Mechanically checked: named tool/revision accepted the stated artifact; record what was checked.
- Executed: named runtime/revision produced observed output; no proof implied.
- Proved: stated theorem has a mechanically checked proof, with assumptions and scope identified. Informal arguments are labeled separately.

These are independent dimensions, not automatic promotions. Unsupported, blocked and failed are explicit outcomes. Do not label an obligation accepted merely because it was generated.

## Open questions

The initial pin and fragment are recorded in #2's inventory; [owner findings and parser/runtime limitations](parser-boundary.md) remain explicit. [LIB-01 capability probes](../tests/capabilities/README.md) (#3) record syntax and bounded upstream checker/VC observations alongside dependency and runtime blockers. Mechanical acceptance and proofs for the drafted FOL syntax (#4), executable library refinements, the demonstrated runtime/payload codec/adapter/export transport (#18), comparison interface/checker (#19), and separate evidence calculus (#7) remain open. [TR-01's self-review and owner handoff](../tracer/review.md) record the architecture checks and unchanged blockers. PR #30 round 1 follows the owner-approved predicate-parentheses direction, with upstream grammar/compatibility review pending and the language/tool pin unchanged. Revised source rejection remains explicit; no extension implementation, host language or crate framework is selected here.

[SRC-07/v1](../formal/source/algorithms.md) (#21) now drafts independent
initialized scalar-block transitions and reference VCs. Universally closed
loop cutpoints, old-state scalar updates, every-choice Pick and separate
normal-return assurance retain the Chapter 20 boundaries. It adds no S0 nodes,
source adapter or executable Algorithm Tracer. Eleven theorem targets and
source/stage/prerequisite composition remain open; #22/#23/#24 consume this
conditional draft interface. See the [self-review](../formal/source/algorithm-review.md).

[TR-06/v1](../tracer/algorithm-obligations.md) (#22) now drafts the independent
resolved scalar-block VC Algorithms. Tree occurrences, child/continuation
edges, immutable loop heads and selected premise/direct/transitive origins
remain separate from mathematical formula-set equality. Complete earlier
ledgers retain their original stages; later introductions cannot justify an
earlier row. The separate Algorithm comparison entry reuses #19 only under
authentic exact identity/partition/state/path correspondence. Mismatched
partitions return Unsupported with concrete missing/extra inventories; no
split/merge, new prover or source adapter is added. Source/static/direct
binding, semantic execution and refinement/sufficiency remain conditional,
blocked or open; see the [self-review](../tracer/algorithm-obligations-review.md).

[ASSURE-03/v1](../checker/README.md) (#25) now supplies draft independent evidence Algorithms and exact FOL-to-CNF composition definitions. Pure checking binds the complete expected request and rechecks every F derivation, encoding entry and RUP witness. Runtime/codec, executable library decisions, actual invocation authentication, proof and production correspondence remain separate blockers. Structural #19 gains no dependency; reference checker existence proves no Rust Kernel property. See the [self-review](../checker/review.md).

[ASSURE-02/v1](../tracer/refinement.md) (#24) now exposes exact normal-success
payload/refinement contracts across TR-03–06 and develops staged Checker
transfer with open helpers and two draft derivations. Independent judgments,
implementation refinement, runtime/codec and faithful source-to-AST (#15)
remain separate. All contracts/proofs remain unaccepted; quantified-header
and predicate syntax, library/proof and runtime/export blockers are recorded
in the [self-review](../tracer/refinement-review.md). This draft handoff
completes no proof milestone and introduces no new dispatch dependency.
The [#56 continuation check](../tracer/proof-continuation-review.md) retains
those obligations and records unchanged authored-source rejection on the
historical pin and current upstream, separately from runtime availability.

[TR-02/P0](../formal/source/parsing.md) (#15) now selects a bounded certifying
route: an independent unresolved AST plus ordered terminal yields is checked
against the exact original bytes and explicit reserved-only syntax profile.
The Algorithm implementation is drafted, with separate lexical/grammar,
intended-grouping, occurrence completeness and refinement targets. Its
[source-to-export and export-to-AST contract](../formal/source/parsing.md#host-01-source-correspondence-b1n1)
accounts for punctuation, omitted/duplicated children, unresolved alternatives,
coordinates, diagnostics and legitimate bookkeeping/sharing. No proof or
Algorithm execution is supplied; the initial external parser/export/adapter
trust remains, and AST-first semantics gains no new dependency.
