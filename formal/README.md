# Formal specification

[ASSURE-05/v1](proof-plan.md) (#37) inventories 146 existing correctness
targets and 542 open example statements, with theorem-level dependencies,
informal sketches and 28 new open helpers. It strengthens old-formula
preservation with new-signature formation, retains registration closure as
the first proof slice, and covers the registered staged/Algorithm/evidence
follow-ups. No new proof body or mechanically checked proof is supplied;
see the [self-review](proof-plan-review.md).

[ASSURE-01/v1](soundness.md) (#23) connects the existing SRC-06/SRC-07 open
targets through explicit staged/model/assignment induction and conditional
comparison composition. [Concrete STG1 semantic targets](soundness_stg1.miz)
retain two fresh definitions; the [instantiation](soundness-stg1.md) retains
the exact U={0,1,3,5} and full support. New helper statements and four draft
derivation bodies remain open. No checked proof, semantic execution or source
fidelity is supplied; see the [self-review](soundness-review.md).

Independent mathematical definitions and proofs written in Mizar-evo. [FOL-01/v1](fol/README.md) (#4) drafts finite first-order signatures, set-coded terms/formulas and scoped well-formedness, with valid and malformed examples. The `.miz` files are drafted only; no language acceptance or proof is claimed. See the [self-review and checks](fol/review.md).

[LIB-01/v1](foundation/README.md) (#3) reuses that substrate for finite collections, Option/Result, tagged trees, bytes, scalar strings, identities and exact integer contracts, with four pure Algorithm constructor drafts. Round 1 aligns integer values/division with pinned MML references and preserves the pending parenthesized predicate direction. Four revised files reject at the unchanged parser pin; the constructor wrapper is syntax-clean with unchecked imports; no dependency closure, typing, execution or proof acceptance is claimed. See the [capability matrix](../tests/capabilities/README.md) and [self-review](foundation/review.md).

[FOL-02/v1](fol/binding.md) (#5) drafts binding identity, free variables, freshness, renaming, lifting, simultaneous capture-avoiding substitution and opening/closing, with 47 open examples and 19 open lemmas. Its three authored files reject at the unchanged syntax pin; mechanical acceptance and proofs remain blocked/deferred as recorded in its [self-review](fol/binding-review.md). Source judgments and Algorithm semantics remain later work. Cite the pinned specification for source-language rules.

[FOL-03/v1](fol/semantics.md) (#6) drafts nonempty domains, interpretations, assignments/stacks, term evaluation, classical satisfaction with identity equality, local/sentence consequence and satisfiability. It adds substitution targets, 54 open examples and 12 open lemmas, and states the intended source guard relationship without assuming a foundation model or consistency. Its three authored files reject at the unchanged pin; temporary prefix variants are syntax-clean with unchecked imports. See the [self-review](fol/semantics-review.md).

[FOL-04/v1](fol/evidence.md) (#7) specifies a candidate finite FOL replay
calculus with explicit premises, simultaneous sequent substitution,
eigenvariables and equality, plus ordered-hint RUP with exact initial CNF,
active IDs, additions/deletions and final empty-clause success. FOL-to-CNF
composition and immutable request/result association are explicit separate
gates. Nine targets and all hand examples remain open; independent checker
implementation is deferred to #25. See the [self-review](fol/evidence-review.md).

[SRC-01/v1](source/README.md) (#8) drafts raw byte chunks, original source spans, an independent unresolved S0 occurrence tree, explicit unsupported/notation/alternative carriers and structural input predicates. Its [hand-authored fixtures](source/fixtures.md) require no parser; 66 mathematical expectations remain open. Authored-source syntax rejects at the unchanged pin; temporary prefix variants are syntax-clean with unchecked imports. Structural validation and source-byte correspondence remain separate. See the [self-review](source/review.md).

[SRC-02/v1](source/environments.md) (#9) drafts explicit artifact environments, scope/identity, dependency order, public visibility and unique resolution for the S0 AST. Its 48 expectations remain open, including invalid inputs; both authored files reject at the unchanged syntax pin. Temporary prefix copies are syntax-clean with unchecked imports. No executable resolver, core authentication, typing or proof acceptance is supplied; see the [self-review](source/environment-review.md).

[SRC-03/v1](source/types-registration.md) (#11) drafts types as explicit FOL guards, signed unary attributes, registration obligations/applicability and finite closure with conditional correctness and termination targets. The supported resolved fragment and exclusions do not extend S0 parsing or invent declaration meanings. Its 55 examples and 19 targets remain open; all four authored files are syntax-blocked at the unchanged pin. See the [self-review](source/type-registration-review.md) for actual syntax/text checks and unresolved obligations.

[SRC-04/v1](source/definitions.md) (#12) drafts selected predicate/functor/mode definitions with explicit FOL admissibility goals, guarded defining formulas and a separate authenticated-receipt release premise. Fresh unary definitions and unparameterized SRC-03 RHS modes do not extend S0. All 49 examples and 15 soundness targets remain open; all three authored sources are syntax-blocked at the unchanged pin. See the [self-review](source/definition-review.md) for actual checks, exact evidence boundaries and exclusions.

[SRC-05/v1](source/elaboration.md) (#13) separately drafts ordinary-root
overload resolution, non-structure widening, explicit value-template
instantiation and guarded unary-chain reduction strategy. Complete candidate
sets, capture controls and specified pattern/guard/FQN priorities accompany
45 hand cases, 44 open expectations and 18 open targets. Six authored files
remain syntax-blocked; prefix copies are syntax-clean with unchecked imports.
No semantic execution, proof or S0 expansion is claimed; see the
[self-review](source/elaboration-review.md).

[SRC-06/v1](source/translation.md) (#14) drafts independent S0 term/formula translation and source interpretation, declarative skeleton matching, exact closed reference sequents and complete pending prerequisite bundles. Separate conditional registration/definition/claim interfaces preserve all introduction/type/static supports without accepted-environment mutation. Its 47 examples and 18 theorem targets remain open, including the mathematical finite staged-origin derivation and declaration-stage gates. All seven authored sources are syntax-blocked at the unchanged pin; temporary prefix copies are syntax-clean with unchecked imports. See the [self-review](source/translation-review.md) and [end-to-end traces](source/translation-fixtures.md).

[TR-05/v1 comparison judgments](validation.miz) (#19) draft exact revision/input bundles, independent identity/context/stage alignment, admissibility, local sufficient-condition rules and complete checked bases. [Nine open soundness/embedding/closure targets](validation_lemmas.miz) connect them to FOL-03/SRC-06; none is proved. Algorithm refinements and external authentication/runtime/export blockers are in the [Checker contract](../tracer/validation.md) and [self-review](../tracer/validation-review.md).

[SRC-07/v1](source/algorithms.md) (#21) drafts initialized scalar-block
operational semantics and independent reference VCs for assignment, assertions,
branching, value return/failure, nonempty Pick and annotated while loops with
break/continue. Partial/safety and total normal return are distinct; complete
prerequisite packages, 37 hand case groups, 17 open expectations and 11 open
theorem targets retain explicit source/stage/model assumptions. All six authored
sources reject at the unchanged predicate-parentheses pin; temporary prefix
copies are syntax-clean with unchecked imports. No semantic execution or proof
is claimed. See the [self-review](source/algorithm-review.md).

[ASSURE-03/v1](../checker/README.md) (#25) adds [exact SAT encoding definitions](fol/encoding.miz) and [five open composition targets](fol/sat_evidence_lemmas.miz), with a separate logical-result target and unproved Algorithm contracts. No proof or runtime result is claimed.

[ASSURE-02/v1](../tracer/refinement.md) (#24) now exposes exact normal-success
payload/refinement contracts across TR-03–06 and develops staged Checker
transfer with open helpers and two draft derivations. Independent judgments,
implementation refinement, runtime/codec and faithful source-to-AST (#15)
remain separate. All contracts/proofs remain unaccepted; quantified-header
and predicate syntax, library/proof and runtime/export blockers are recorded
in the [self-review](../tracer/refinement-review.md). This draft handoff
completes no proof milestone and introduces no new dispatch dependency.
