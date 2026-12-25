# Map update constructions for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison Kernel accepted two new proofs. Each starts with
only [lib_map(R, A)](collections.miz#L87-L91) and constructs a graph T
and its exact domain B. For those witnesses the proof gives the **original
operation predicate iff fol_finite(B)**. Both [PlanRemoveExistsUnique and
PlanPutExistsUnique](collection_lemmas.miz#L382-L392) remain open.

| Proof | Domain, for every object p | Values, for set keys and payloads |
| --- | --- | --- |
| [PlanRemoveGraph](map_remove_graph.miz#L20-L71) | p ∈ B iff p ∈ A and p ≠ k | At each i ∈ B, T stores x iff R stores x at i. |
| [PlanPutGraph](map_put_graph.miz#L52-L249) | p ∈ B iff p ∈ A or p = k | T stores x at i iff either i ∈ A, i ≠ k and R stores x at i, or i = k and x = v. |

## Proofs and remaining obligations

Both results include [fol_graph(T, B)](../fol/syntax.miz#L219-L230).
Every member of T has set coordinates and a key in B. Every key in B
has exactly one value. The [operation contracts](collections.miz#L101-L118)
and their definitions are unchanged.

- **Remove** separates B inside A, then uses the [prefix separation](collection_lemmas.miz#L78-L84)
  inside R with B as the key set. No ordering of B is required. Each
  old row supplies both witnesses for membership in T. Conversely every
  row of T belongs to R, which gives functionality. Inclusion of B in A
  gives totality.
- **Put** adjoins k to A and separates old rows at other keys inside R.
  It adjoins just the code of (k,v) to that separation. The proof reuses
  the [private Kuratowski code](collection_lemmas.miz#L118-L128) and
  [FolPairDef](../fol/syntax.miz#L24-L27) to recover both coordinates.
  [The lookup equivalence](map_put_graph.miz#L117-L144) covers every i,
  including keys outside B. The [totality and functionality proofs](map_put_graph.miz#L145-L246)
  adapt the [pilot construction](../../tests/parsing/subsettrans/singleton.miz#L532-L714)
  to cover both a fresh key and an overwrite.

**Finiteness remains unproved.** [FolFiniteDef](../fol/syntax.miz#L237-L244)
allows repeated values. For example, a witness listing k, k, a with a ≠ k
still lists k after a one-position cut. [The #197 prefix](enumeration_cut.md)
requires an injective enumeration and proves no removal closure. One
possible further proof would redirect every occurrence of k to a fixed
retained value, using a length-zero witness if B is empty. Put still needs
a finite witness for adjoining k. Neither proof calls an open append,
drop-one or graph extensionality theorem.

**Uniqueness remains unproved.** Informally, two results for the same
inputs have identical domain membership at every object. On that common
domain the retained values agree through R. At the written key both
graphs store v. Shape, totality and functionality then give the same
member objects in both graphs. Neither attempted uniqueness entry passed.
The diagnostics identify no failing step, so even domain equality has
no separate mechanical result here.

Hand checks cover [the four example shapes](examples.miz#L392-L405).
Removing an absent key preserves every row. Removing the only key leaves
no row. Writing into the empty graph gives one row. Keeping an old row
at k with a different payload would violate functionality. A junk object
would violate shape even if every lookup agreed. No example was closed
and no negative processor control was run.

## Linked comparison

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1, Formal base
`bd4d4103d0c4f0f3ced82ec2760ca1592e350555` (#197).
The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, with the existing
[notation boundary and Chapters 10 and 16 references](README.md#authority-and-reuse).
Comparison processor `6a41df21970ca98c7549e5c134069dd03f91e567`,
prebuilt [import probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

Each entry ran once in its own seven-file [formal package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
with the edition 2026 manifest, v4 lock, empty src/lib.rs and the complete
base files fol/syntax.miz, foundation/integers.miz and foundation/collections.miz
under src. The seventh file is the named entry under src/foundation.
All four runs were offline on CPU with 60-second wall and CPU limits.
Each command below ran from its own package root. The first two packages
are retained only in the author evidence.

```sh
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.map_remove_unique indexed
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.map_update_unique indexed
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.map_remove_graph indexed
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.map_put_graph indexed
```

All times are UTC on 2026-12-25. Counts include 91 shared items.
The two passes each returned Kernel schema 1 and zero release registration views.

| Case and theorem | Start → end | Items | Exit and outcome |
| --- | --- | ---: | --- |
| remove · PlanRemoveUnique | 21:52:41.270536 → 21:52:41.891003 | 92 | 1, `kernel.theorem.unproved` |
| uniqueness · PlanMapUpdateUnique | 21:53:42.797919 → 21:53:43.466803 | 93 | 1, `kernel.theorem.unproved` |
| cut · PlanRemoveGraph | 21:54:21.933454 → 21:54:22.691954 | 94 | 0, private definitions 91–92, proof 93 |
| write · PlanPutGraph | 21:56:08.785564 → 21:56:09.647952 | 99 | 0, private definitions 91–97, proof 98 |

| Delivered source | SHA-256 |
| --- | --- |
| map_remove_graph.miz | `109098cb3d701a20c98a3b0460777a6fb5d59b8ede49bb4f2e0651f87df8e034` |
| map_put_graph.miz | `9d763be94a4f2e2dd144060125a981fd75f773870b6416f76150ad1bbb600285` |

Unsigned author evidence for [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
retains separate input manifests, packages, commands, before and after
hashes and streams for all four cases. Only the accepted entries are
included here. No local-only or pin check, independent audit, reusable
receipt, pilot execution, R generation or P ⇒ R validation. No change
to the Kernel, TCB, axioms, qualification, registration, #188 or HOLD.
