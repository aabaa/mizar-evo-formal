# Exact finite map removal for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison Kernel checked [PlanRemoveExistsUnique](map_remove.miz#L654-L726)
at row 114 of 115. The statement matches [the open declaration](collection_lemmas.miz#L388-L392)
byte for byte after removing the leading `open ` and the final semicolon
to attach the proof. This is one mathematical result in a separate module.
The original declaration stays open at the official pin.

## Proof

**Existence.** [LibMapDef](collections.miz#L87-L91) supplies finiteness of A
and the graph of R on A. Take the [two separations](map_remove.miz#L639-L652)

- B = `lib_without(A, k)`
- T = `lib_prefix_rows(R, lib_without(A, k))`

For every object p, p ∈ B iff p ∈ A and p ≠ k. This gives
[fol_subset(B, A)](../fol/syntax.miz#L179-L183). The [finite subset proof](map_remove.miz#L318-L379)
gives finiteness of this B. Its auxiliary sequence lists B and may
repeat values. T is the restriction of the original map to B.

[The construction](map_remove.miz#L662-L700) gives set members of B and
a pair with key in B for every member of T. At a retained key the old
row supplies both coordinates for the separation. Conversely every
retained row belongs to R. Inclusion in A supplies totality from R,
and functionality follows from R as well. Combining that graph and
the retained-value equivalence with [finiteness](map_remove.miz#L701-L719)
gives both map facts and both quantified clauses of the unchanged
[LibRemoveDef](collections.miz#L111-L118) at those same witnesses.

**Uniqueness.** [PlanRemoveDomain](map_remove.miz#L381-L408) takes B
as a representative and proves it has the same members as C by applying
both domain laws to each object. [PlanRemoveUnique](map_remove.miz#L597-L636)
uses B = C to put the entire second removal on B. This supplies two
[exact graphs](../fol/syntax.miz#L219-L230) on one domain.
[PlanRemoveTransfer](map_remove.miz#L564-L595) sends a T row at x ∈ B
back to R and then to U, taking exactly the same y.

[PlanGraphEquality](map_remove.miz#L531-L562) now applies with the named
transfer premise. Shape converts forward row transfer to inclusion of
all objects. For the reverse direction, totality of T supplies a row
at each U key and functionality of U identifies its value after
transfer. U's shape then gives reverse inclusion. Extensionality gives
T = U. The last proof joins this uniqueness clause with existence.

Hand checks only. Removing the sole key forces both outputs empty.
An absent key preserves every row. A listing [k,k,a] with a ≠ k can
redirect both k positions to a. Cutting one occurrence would leave k.
Adding junk to an output can preserve all pair lookups while violating
graph shape. Dropping totality would permit an empty source graph on
a nonempty domain and vacuous forward transfer. No processor mutations
or example proofs were run.

## Source assembly

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1. Formal parent
`33903ba4d8d6bad8ea13ecf586cf420ce8e8602e`, tree
`4f805c6abb27e6918a6a686ea4cad3ae3650470f`.
The unchanged collection lemma file has SHA-256
`a6807e58a0733ca45cc9a323ceb3a2433af2bda8eae78c49cf6c80fc99d11d90`.
The complete new module has SHA-256
`09e5b4919b8d20d00a7e35648750ebd2f4bd4e896890e4b7d8c67582b1eb0235`.

The proofs precede their uses in one entry to avoid imported theorem
citations. The table gives exact source slices in bytes, starting at zero
and excluding the upper bound. Line ranges include both ends.

| Accepted input | Source lines | Bytes | Lines in map_remove.miz |
| --- | ---: | ---: | ---: |
| [Finite subset](finite_subset.miz#L5-L378), closure | 5–378 | [196,12664) | 6–379 |
| [#206](https://github.com/aabaa/mizar-evo-formal/pull/206), named | 5–156 | [174,5072) | 411–562 |
| [#205](map_remove_graph.miz#L5-L19), cut | 5–19 | [197,711) | 639–653 |
| [#205](map_remove_graph.miz#L27-L68), cut | 27–68 | [1037,2519) | 659–700 |
| #205, cut | 69 | [2519,2584) | 717 with two extra spaces |

The closure capture matches the parent prefix through PlanFiniteSubset
(SHA-256 `24b10e748af639721a7fac091a929742276ba7cdd388f9ad477c4c711bcb6dfb`).
The cut capture matches the parent file
(`109098cb3d701a20c98a3b0460777a6fb5d59b8ede49bb4f2e0651f87df8e034`).
The named capture through PlanGraphEquality
(`93acb09c63816fdcdef5e1af9e0a9c36297d351beb0060c3289435d959a66e26`)
matches the prefix of [the separate #206 source](https://github.com/aabaa/mizar-evo-formal/blob/c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69/formal/foundation/graph_extensional.miz)
at `c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69`, tree
`4640f58b85cd289c1023afab8dd9bbcb30cf99dc`. Its full bytes match the
forms capture. That module is absent from the Formal parent.

The combined proof includes the existence construction once. The old
existential in PlanRemoveGraph hides the concrete identifiers. The new
proof keeps them in scope through the finite subset step. No old
existential theorem, intersection/difference corollary, graph forms
corollary or open theorem enters the proof. No definitions changed.
Final rows 91–103 supply finite subset closure, 104 domain equality,
105–109 graph equality, 110 transfer, 111 uniqueness and 112–113 the
two separations. Row 114 cites 103 and 111. Only the new removal result
is counted.

## Linked comparison and limits

[Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13, 14
and 16. The [predicate notation limitation](README.md#authority-and-reuse)
remains. Comparison revision `6a41df21970ca98c7549e5c134069dd03f91e567`
used the prebuilt [import probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
with SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

Each distinct entry ran once from its own [formal package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
with Mizar edition 2026, v4 lock, empty src/lib.rs, complete unchanged
fol/syntax.miz, foundation/integers.miz and foundation/collections.miz
under src, and src/foundation/map_remove.miz. The command in each
package was

```sh
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.map_remove indexed
```

Offline, inherited CPU 2, no GPU, 60 s each for CPU and wall time.
All five runs on 2026-12-25 UTC reported Kernel schema 1, zero release
registration views, empty stderr and exit 0. Indices start at zero.

| Case | New last theorem | Items | Index | Start → end UTC |
| --- | --- | ---: | ---: | --- |
| existence | PlanRemoveExists | 107 | 106 | 22:38:04.963352 → 22:38:05.889421 |
| domain | PlanRemoveDomain | 92 | 91 | 22:38:17.286176 → 22:38:17.975678 |
| transfer | PlanRemoveTransfer | 93 | 92 | 22:38:30.946221 → 22:38:31.673071 |
| unique | PlanRemoveUnique | 99 | 98 | 22:38:59.136162 → 22:38:59.963402 |
| combined | PlanRemoveExistsUnique | 115 | 114 | 22:39:30.584190 → 22:39:31.681791 |

The [earlier #205 failures](map_updates.md#linked-comparison) and #206's
standalone unwrapped failure remain separate. No historical input was
rerun or awarded new credit. The new uniqueness proof uses the named
transfer and the two proved inclusions. The earlier failed draft with
the same label did not supply a premise.

Unsigned author evidence for [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
preserves the five packages, commands, streams and before/after hashes.
Independent audit of this result and the finite subset parent remains
pending. No official-pin or local-only check, reusable proof receipt,
pilot execution, R generation or P ⇒ R validation. No change to the
Kernel, axioms, TCB, qualification, #188, signatures or HOLD.
