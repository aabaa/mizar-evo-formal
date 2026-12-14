# Formal specification

The mathematical definitions and proofs here are written in Mizar-evo.
Use the [project progress record](../README.md#current-status) for interface
revisions, checks, open examples and proof obligations. Cite the [pinned
specification](../docs/upstream-spec.md) for source-language rules.

## Mathematical interfaces

- [Foundation](foundation/README.md) covers finite collections, Option/Result, tagged trees, bytes, scalar strings, identities and integer contracts. See the [capability matrix](../tests/capabilities/README.md) and [foundation and logic status](../README.md#foundations-and-logic).
- [FOL syntax](fol/README.md), [binding and substitution](fol/binding.md) and [model theory](fol/semantics.md) provide the independent logical vocabulary.
- [Source syntax](source/README.md) and [hand-authored fixtures](source/fixtures.md) precede [resolution](source/environments.md). [Types and registration](source/types-registration.md), [definitions](source/definitions.md) and [elaboration](source/elaboration.md) have distinct resolved interfaces. See [source judgments](../README.md#source-judgments).
- [Translation](source/translation.md) and [end-to-end traces](source/translation-fixtures.md) cover S0 and conditional staged obligations. [Scalar-block semantics](source/algorithms.md) has separate [Algorithm obligations](../README.md#algorithm-obligations).
- [Comparison judgments](validation.miz) and [rule and closure targets](validation_lemmas.miz) connect FOL semantics and translation to the [Checker contract](../tracer/validation.md). See [comparison status](../README.md#reference-generation-and-comparison).
- [Evidence replay](fol/evidence.md), [SAT encoding](fol/encoding.miz) and [composition targets](fol/sat_evidence_lemmas.miz) underpin the [independent evidence checker](../checker/README.md).

## Proof dependencies

The [proof plan](proof-plan.md) maps prerequisite lemmas. [Soundness](soundness.md)
includes the [STG1 semantic targets](soundness_stg1.miz) and [instantiation](soundness-stg1.md)
with two fresh definitions, exact U={0,1,3,5} and full support.
[Tracer and Checker refinement](../tracer/refinement.md) relates Algorithms
to the independent judgments. See [proofs and evidence](../README.md#proofs-and-evidence)
for the corresponding reviews and blockers.
