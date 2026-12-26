# Finite premise coverage in a validation basis

[Formal #56](https://github.com/aabaa/mizar-evo-formal/issues/56) · TR-05/v1 · FOL-01/v1 · unsigned author comparison

**Two new comparison proofs passed together.** They characterize the
premise clause of [TvLocalRuleDef](validation.miz#L118-L124) used in
[TvBasisDef](validation.miz#L172-L186). All eleven [original typed
targets](validation_lemmas.miz) remain open and unchanged.

## What the proofs construct

Write A for the production premises, H for the reference premises and
B for the common background. The sole new private definition
[tv_cover(A,B,H)](validation_residual.miz#L1-L6) names the exact clause
`for a being set st a in A holds a in H or a in B`. Both theorems
assume only `fol_finite(A)`. Neither B nor H needs to be finite.

* [TvLeastCover](validation_residual.miz#L8-L120) constructs C = A ∖ B,
  proves C finite and contained in A, and proves that C covers A with B.
  For **every** H, coverage holds iff C ⊆ H. Thus every reference
  selection must contain all of C.
* [TvCoverPartition](validation_residual.miz#L122-L259) fixes H and
  constructs D = A ∖ (H ∪ B) and C = A ∖ D. Both are finite. The
  object membership laws identify C with A ∩ (H ∪ B) and D with the
  uncovered premises. C is covered. For every K, K ⊆ C iff K ⊆ A
  and H covers K with B. This makes C the greatest covered part of A.

The proofs use [trc_difference and trc_union](../tracer/values.miz#L8-L18)
and the #39 proof of finite subsets. In the inclusion arguments,
[fol_subset](fol/syntax.miz#L171-L183) tests objects whereas the row
clause tests sets. Finiteness supplies a set representative for each
object in A. The proofs transfer membership along that equality before
applying the row clause. Empty sets and overlaps need no exceptions.
For example, with A = {a,b,c}, B = {a,b}, H = {b} and distinct entries,
the least required selection is {c}, the covered part is {a,b}, and
the omitted c blocks the row. The partition gives no license to discard c.

## Use in the original basis argument

For any actual production row of a basis, [bundle admission](validation.miz#L129-L147)
includes [staged reference](source/conditional_obligations.miz#L211-L223).
The [origin ledger](source/staged_origins.miz#L142-L145) supplies a sequent
with that very A. [TrSequentDef and TrConjunctionDef](source/translation.miz#L118-L155)
therefore give `fol_finite(A)`. A theory alone would not give it.

By hand, at the same row in [TvBasisStageLocalRules](validation_lemmas.miz#L61-L71),
terminal coverage gives A ∖ B ⊆ H. If B ⊆ Bᵢ, every a in A outside Bᵢ
is outside B and hence belongs to H. Thus the premise clause holds
at i. This uses no terminal validity inference. The extraction, typed
rule connection and stage application are **informal**. The comparison
does not supply the two origin ledgers, shared assignment, formation,
initial-background inclusion, goal rule, semantic implication or coverage
of all IDs. Checker refinement and the dependencies in #17, #19, #22,
#23 and the #24 handoff remain separate.

[#266](https://github.com/aabaa/mizar-evo-formal/pull/266) decoded rows
and projections. [#279](https://github.com/aabaa/mizar-evo-formal/pull/279)
studied supported stage backgrounds and the equal-selection case.
[#281](https://github.com/aabaa/mizar-evo-formal/pull/281) paired the row
graphs. The fixed-listing proof at `199656fa` builds conjunction histories.
Here A and H can differ, B is left fixed and no listing of H is needed.

## Linked comparison and reproduction

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification pin](../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the pinned
[functor](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [proof rules](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Predicate notation remains pending. Only the prebuilt [#254 comparison](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
ran, imported SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
The shared probe, binary and fixture snapshot remain trust assumptions.

For 10-partition use the saved #281 22-exact Cargo files, empty src/lib.rs,
fol/syntax, fol/semantics and validation providers. These contain
[syntax 1–351](fol/syntax.miz), `import .syntax;` then [semantics 214–220](fol/semantics.miz#L214-L220),
and `import .fol.syntax, .fol.semantics;` then [validation 110–124](validation.miz#L110-L124).
Use [values 8–18](../tracer/values.miz#L8-L18) for src/values.miz.
For src/validation_residual.miz concatenate, with inclusive LF lines,

1. `import .fol.syntax, .fol.semantics, .validation, .values;` and one blank line,
2. lines 5–379 of #39 formal/foundation/finite_subset.miz at
   `33903ba4d8d6bad8ea13ecf586cf420ce8e8602e` (archive prior/finite_subset.miz,
   whole source SHA-256 `652b6a9a75133f9b21100abaef830f0c374b88bf1dcb862c151146203665a363`),
3. the full [new fragment](validation_residual.miz).

Entry SHA-256 `5fe5cabb7130a87edbfafbbf37277893ed680eb1405eaa0ab7e726f239f31a2a`.
No open theorem is used. From each fresh package, with ENTRY as below,

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" "$ENTRY" indexed </dev/null
```

15 distinct inputs. Both passes returned exit 0, Kernel schema 1, zero
release registration views and empty stderr. All others exited 1.
U denotes `kernel.theorem.unproved` without a failing leaf. Counts
include dependencies. Only 10 counts toward the two results.

| Inputs | Entry and result |
| --- | --- |
| 01–03 | validation_prefix, visited ID restriction. U 64, intake `subset.source.unsupported_or_inconsistent`, U 64. Stopped. |
| 04–05 | validation_faults, mismatched graph reads. U 62, U 59. Stopped. |
| 06, 09 | validation_residual from here on. Direct typed theory and rule package U 62. Typed clause factoring U 76. Stopped. |
| 07–08 | Least cover U 75. Explicit object and set witnesses passed 75. |
| 10 | Both constructions passed 76, rows 74–75. UTC 2026-12-26 23:02:54.404459267 to 23:02:55.237647894. |
| 11–12 | Separate empty-set equivalence for D and the literal clause, U 77 twice. Stopped. |
| 13–15 | Three statement mutations of 10, each U 76. |

For 13 forcing the minimum to be A fails for A = B = {0} with empty H.
For 14 requiring both H and B for membership of the covered part fails
for A = H = K = {0} and empty B. For 15 dropping K ⊆ A fails for
empty A and K = H = {0}. These are hand counterexamples.

The separate author archive retains the exact packages, commands, UTC
times, exit statuses, raw streams and manifests. Independent root audit
is pending. No standalone local or pin check, build, execution of the
pilot or Checker, R generation, P ⇒ R validation, reusable receipt,
qualification, Kernel, TCB, axiom, HOLD or release change.
