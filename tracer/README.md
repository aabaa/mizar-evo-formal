# Tracer and Translation Checker

Independent reference source-to-FOL translation and a separate Translation Checker in Mizar-evo Algorithm. The Tracer owns AST validation, resolution, typing, reference obligation generation and provenance (#14/#16/#17). The Checker (#19) consumes complete reference R and actual production P as untrusted comparison input, with justified signature/background/context alignment, and checks `B |= All(P) -> All(R)` over correctly closed sequents and complete prerequisites/coverage.

Use the [project progress record](../README.md#reference-generation-and-comparison)
for revisions, implementation and test status, blockers and review records.

| Contract | Inputs and limits |
| --- | --- |
| [TR-01 architecture](architecture.md) and [boundary examples](../tests/tracer-boundary.md) | Use hand ASTs or pre-elaboration syntax from the pinned external parser via a syntax-only adapter. #18 owns transport and export integration. #19 owns semantic adaptation. |
| [TR-02 parsing certificates](../formal/source/parsing.md), [routines](parsing.miz) and [fixtures](../tests/parsing/README.md) | Check original bytes, lexical boundaries, ordered yields and grouping under caller-bound inputs. Source fidelity is separate from AST-first generation. See [parsing status](../README.md#transport-parsing-and-tests). |
| [TR-03 resolution and typing](resolution-typing.md) | Preserve SRC-01 slice bounds and the separate term and citation identities required by E1. |
| [TR-04 translation](reference-translation.md) and [fixtures](../tests/tracer/translation.md) | S0 and resolved records preserve exact origin, context, stage and support for every row. Production FOL cannot select goals. Earlier pending goals need no routine re-proving and helpers assign no proof status. |
| [TR-05 validation](validation.md), [mathematical rules](../formal/validation.miz), [pure Algorithms](validation.miz) and [three-layer tests](../tests/tracer/validation.md) | Keep complete reference association and bundle admission separate from logical sufficiency. See the [soundness targets](../formal/validation_lemmas.miz). |
| [TR-06 Algorithm VCs](algorithm-obligations.md) and [tests](../tests/tracer/algorithm-obligations.md) | Preserve occurrence, state, path, loop and child coverage separately from closed-formula sets. Reuse #19 only for matching partitions. See [Algorithm status](../README.md#algorithm-obligations). |

[Refinement contracts](refinement.md) relate TR-03–06 to independent judgments.
Ordinary validation requires neither a second proof of R nor production
certificate replay. Optional ATP bridges require checked justification.
Full reference ATP is for research and debugging. Validation alone implies
no production validity, Kernel acceptance, source validity or original
theorem proof. See [proofs and evidence](../README.md#proofs-and-evidence)
for the separate refinement and Kernel assurance tracks.
