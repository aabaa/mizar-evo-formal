# Architecture and research boundary

This document records the design boundary (#1), refined by [TR-01/v1](../tracer/architecture.md) (#10). The [pure host contract](../host/boundary.md) and [parser-free boundary examples](../tests/tracer-boundary.md) give the detailed interfaces and deferred checks. See the [project progress record](../README.md#current-status) for implementation, evidence and open work by unit.

## Authority and independence

The [reviewed, revision-pinned Mizar-evo language specification](upstream-spec.md) (#2) is the starting authority. An independent mathematical definition is developed in Mizar-evo; discrepancies with upstream prose or grammar are reported and resolved explicitly. The production Rust processor is a comparison target, not a semantic oracle. Track specification and toolchain revisions separately.

The [INIT-02/v1 inventory](supported-fragments.md) selects the initial fragment.
Report unsupported constructs explicitly. The mathematical layers below
specify what an implementation must preserve. Their [foundation](../README.md#foundations-and-logic)
and [source](../README.md#source-judgments) entries track acceptance separately.

- [FOL syntax](../formal/fol/README.md) uses finite signatures, locally nameless terms and finite derivation witnesses. [Binding and substitution](../formal/fol/binding.md) preserve scope. [Model theory](../formal/fol/semantics.md) gives set-coded interpretations, evaluation, satisfaction and local consequence. Source guards and foundation assumptions require separate justification.
- [SRC-01](../formal/source/README.md) retains exact byte provenance, explicit binder occurrences, raw notation, alternatives and unsupported carriers. Structural validity alone establishes neither faithful parsing nor resolution.
- [SRC-02](../formal/source/environments.md) resolves unique declaration identities under explicit environments, lexical scope, exact dependency closure/order and public re-export visibility. Under E1, variables and proposition labels may share spelling. Lookup stays role-directed and same-role rules still apply. A resolution graph supplies no core interpretation, typing, accepted premise or theorem status.
- [SRC-03](../formal/source/types-registration.md) restricts closure to frozen existing terms. Object/set guards and signed unary attributes require declared-base applicability. Unparameterized existential/conditional and closed ground-functorial registrations have separate existence/coherence obligations. Activation requires external correctness evidence, visibility and strict source order. Generated goals cannot activate themselves or authenticate declaration meanings.
- [SRC-04](../formal/source/definitions.md) uses normalized SRC-03 types for fresh unary predicates and functors and unparameterized modes. Existence, typed uniqueness and optional RHS coherence use only the old signature/background. Pending defining equations cannot prove themselves. Require exact mode inhabitation at the declaration site. Keep candidate formulas, semantic admissibility, authenticated source-typing/definedness/proof receipts and release/visibility distinct.
- [SRC-05](../formal/source/elaboration.md) separates ordinary-root overload over conflict-free closure, implicit and same-radix `qua` widening of the same term, explicit value-template instances with capture-safe simultaneous substitution, and guarded unary-chain reductions with fixed innermost/pattern/guard/FQN priorities. Complete alternatives and pending guards cannot authenticate source lookup, schema validity or active equality receipts. Structure views, redefinitions, type/schema-parameter templates and general reductions are excluded.

The resolved extensions do not enlarge S0. [SRC-06](../formal/source/translation.md)
keeps guarded S0 translation separate from source interpretation. Complete
pending bundles carry exact local proof sequents and source-ordered transitive
prerequisite IDs. Conditional registration, definition and theorem use cannot
supply accepted activation, release or unconditional background. A finite
origin derivation binds every premise and support to its context, event and
stage. Freeze type and static inputs at declaration. For fresh definitions,
old-signature introduction goals, exact inhabitation and static gates precede
the model-extension edge. Later use cannot repair missing declaration evidence.

## Tracer and host

The [owner-directed route](https://github.com/aabaa/mizar-evo-formal/pull/35#issuecomment-7253762379) specifies the intended flow. See [generation and comparison](../README.md#reference-generation-and-comparison) and [transport and parsing](../README.md#transport-parsing-and-tests) for availability.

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

The host reads/writes bytes, transports execution inputs/outputs, invokes the external parser, runtime or ATP and captures results. The separate syntax-only adapter maps pre-elaboration output into the independent AST contract, preserving unresolved notation and alternatives when needed; it must not perform semantic analysis. Host and adapter must not resolve names or types, elaborate, rewrite logical premises, generate obligations, compare semantics, or accept proofs. The external parser/adapter is initially trusted for faithful source-to-AST correspondence. Structural AST validation does not establish that correspondence. Hand-authored ASTs bypass the parser. No semantic fallback in Rust or another host language.

[TR-02/P0](../formal/source/parsing.md) selects certificate checking over
independent parse construction for a [bounded reserved-only profile](parsing-route.md).
Check the independent unresolved AST and complete ordered terminal yields
against caller-frozen original bytes and identity. Lexical boundaries, grammar,
intended grouping, spans and occurrence completeness are distinct obligations.
The [source-to-export and export-to-AST contract](../formal/source/parsing.md#host-01-source-correspondence-b1n1)
accounts for punctuation, omitted/duplicated children, unresolved alternatives,
coordinates, diagnostics and legitimate bookkeeping/sharing. This assurance
track adds no dependency to AST-first semantic work.

TR-01/v1 specifies explicit pinned reference requests and disjoint invalid/unsupported/resolution-error/typing-error/blocked/generated results. `Generated` contains complete FOL obligations, exact premises/guards, contexts, prerequisites and provenance, with acceptance unset. A separate comparison request contains complete R and actual P, source/request/dependency/processor/exporter revisions, signatures/identity maps and justified alignment/background. Production export is an untrusted comparison input, never a source semantic oracle. #19 owns that comparison interface and all semantic adaptation; #18 owns transport/export integration only. Missing actual export is a blocker, not permission to reconstruct production semantics in the host.

[TR-03](../tracer/resolution-typing.md) specifies the input checks for [TR-04](../tracer/reference-translation.md).
Reuse a completed typing snapshot only for matching inputs. Production
obligations cannot select reference goals. [TR-05](../tracer/validation.md)
requires exact common-signature, event and context identity, complete
independent input/output replay for S0 and resolved records, per-side staged
origin and prerequisite admission, then a checked basis covering every row.
Its initial rules are structural/alpha identity, premise weakening and
immediate conjunction projection. Refuse nonidentity mappings, regroupings
and other transformations in this profile.

Normal semantic results are distinct from unavailable/failed/incomplete runtime or transport observations. Checker unknown/timeout/error never validates, and a failed check is not a proved counterexample. MVM is the first execution route to re-evaluate once authentic producers exist; extraction and an independent interpreter have separate gates. #18 must demonstrate a runtime and lossless payload codec under the small transport envelope and integrate independently specified export schemas. Unavailable execution does not block mathematical drafts.

## Algorithm obligations

[SRC-07](../formal/source/algorithms.md) uses a separate initialized
scalar-block fragment of Chapter 20. Assignment uses old-state values.
Assertions, branching, value return/failure, every choice of nonempty Pick
and annotated while loops with break/continue require independent reference VCs.
Universally close loop cutpoints. Distinguish partial correctness and safety
from total normal return. This defines neither S0 nodes nor source lowering.

[TR-06](../tracer/algorithm-obligations.md) preserves tree occurrences,
state, path, child and continuation edges, immutable loop heads and selected
premise/direct/transitive origins separately from formula-set equality.
Complete earlier ledgers retain their original stages. Later introductions
cannot justify an earlier row. The separate Algorithm comparison entry reuses
#19 only under authentic exact identity, partition, state and path correspondence.
Mismatched partitions return `Unsupported` with concrete missing and extra
inventories. See [Algorithm progress](../README.md#algorithm-obligations).

## Assurance

For each complete bundle, represent sequents by correctly closed implications of exact premises to goals, with shared local assignment/binder scope and all guards, prerequisites and admissible external assumptions. Under a justified common background B, signature/identity interpretation and variable/context alignment, the required sufficient-condition direction is **`B |= (AND production obligations) -> (AND reference obligations)`**, not its converse. [TR-01's relation](../tracer/architecture.md#sufficient-condition-relation) specifies closure and the more general model/interpretation correspondence when signatures differ. Production-only axioms, extra premises, symbol identifications, Skolemization and definitional extensions require justification; a production theorem proved under unvalidated assumptions is insufficient. Complete coverage and an acyclic prerequisite ledger are mandatory; split/merged obligations need checked group implication, never positional matching.

[The reference sufficiency argument](../formal/soundness.md) (#23) uses a simultaneous
prefix/model/claim derivation, a whole-sequent S0 argument, Algorithm safety
and all-choice termination, concrete [STG1 instantiation](../formal/soundness-stg1.md)
and stage-local composition. [Refinement](../tracer/refinement.md) separates
raw traversal shape from checked semantic wrappers and specifies exact
normal-return success and error payloads. Independent judgments, implementation
refinement, runtime/codec and source fidelity are separate obligations.
See the [roadmap](roadmap.md#assurance-and-composition) for proof ownership.
General FOL entailment is undecidable. There is no complete implication
procedure or guaranteed lower cost promised. No second theorem prover is planned.

Validation is conditional: validity of actual P under the justified background, the sound P-to-R relation, reference sufficiency, complete correspondence and faithful inputs are needed for the supported AST guarantee. Validation alone implies no production Kernel acceptance, source validity or proof of the original theorem. #7/#25 establish separate evidence/Kernel assurance; #26 composes it with conditional translation validation. Strict source-text assurance additionally requires #15 source-to-AST correspondence. Independent evidence-checker existence, ATP success and differential agreement alone establish none of these results.

Self-hosting does not remove bootstrap trust: distinguish logic/foundation, the toolchain that checks formal proofs, execution runtime, host byte transport, and external proof search. Record which assumptions are discharged and which remain.

[FOL-04](../formal/fol/evidence.md) requires explicit premises, whole-sequent
substitution, eigenvariable conditions and equality for FOL replay.
Ordered-hint RUP refers to the exact initial CNF. FOL validity additionally
requires checked instances, equality, negated-goal polarity and a model-to-CNF
preservation argument. [Independent checking](../checker/README.md) binds
the complete expected request and rechecks every F derivation, encoding entry
and RUP witness. Immutable association binds the whole request, payload and
actual result invocation. Logical rules, bundle admission and integrated
validation stay separate. A failed bridge attempt supplies no bridge credit.
A different checked #19 rule may still validate the complete admitted comparison.
This adds no structural validation dependency. See [proofs and evidence](../README.md#proofs-and-evidence).

## Status vocabulary

- Drafted: artifact exists; no mechanical acceptance implied.
- Mechanically checked: named tool/revision accepted the stated artifact; record what was checked.
- Executed: named runtime/revision produced observed output; no proof implied.
- Proved: stated theorem has a mechanically checked proof, with assumptions and scope identified. Informal arguments are labeled separately.

These are independent dimensions, not automatic promotions. Unsupported, blocked and failed are explicit outcomes. Do not label an obligation accepted merely because it was generated.

## Open questions

- Which authenticated core, foundation and syntax exports can support the selected fragment? See the [owner findings and parser/runtime limitations](parser-boundary.md) and [LIB-01 capability probes](../tests/capabilities/README.md).
- Which authoring forms, imports and library refinements can the pinned tools check? See [foundation and syntax blockers](../README.md#foundations-and-logic) and [proof dependencies](../README.md#proofs-and-evidence).
- Which runtime, payload codec and authenticated production export can support the [comparison interface](../README.md#reference-generation-and-comparison)? The design selects no host language, crate framework or runtime. See [transport limits](../README.md#transport-parsing-and-tests).
