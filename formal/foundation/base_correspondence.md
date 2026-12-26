# Base and Formal row representations · [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**HOLD.** Four new theorems passed one linked source comparison under
the supplied Kernel and foundation. These are comparison results for
ASSURE-06/v1, LIB-01/v1 and FOL-01/v1. They add no original closures.

## What agrees

* [BaseRangeImage](base_correspondence.miz#L85-L102) proves
  `graph_range(R) = ec_image(R)` for every set R. Both membership laws
  project the second object of the same Kuratowski code. Keep the first
  object as witness in either direction. Junk outside those codes cannot
  contribute a value. Neither totality nor functionality is needed.
* [BaseProductGrid](base_correspondence.miz#L106-L125) proves
  `cartesian_product(A, B) = lib_grid(A, B)` given `fol_set_members`
  on **both** carriers. The Base witnesses are objects. The two guards
  supply equal set witnesses for the grid. In reverse the grid's sets
  already qualify as objects. Both codes use the same doubleton and
  singleton, including on the diagonal. No finiteness premise or claim
  about removing the guards.
* [BaseRestrictionRows](base_correspondence.miz#L130-L150) identifies
  `set_intersection(R, cartesian_product(B, graph_range(R)))` with
  `lib_rows(R, B)` for a graph R on A and **any** B. By
  [graph shape](../fol/syntax.miz#L219-L229), a member of the intersection
  has set coordinates. Its product representation puts the same key in B.
  Conversely a retained row belongs to R and its key witnesses its value
  in the Base range. The three equalities compare membership for every
  object before applying extensionality.
* [BaseRestrictionGraph](base_correspondence.miz#L154-L166) proves that
  for B ⊆ A this exact intersection is a graph on B. Each retained key
  inherits existence and uniqueness from R. For all set keys and values,
  the new row occurs iff the key belongs to B and the old row occurs.
  Taking B empty deletes every row, even from a nonempty graph.

The earlier [Restrict](../../tests/parsing/subsettrans/comparison/witnesses.miz#L147)
supplied an existential row description. Here both concrete sets occur
in the equality. The [graph](base_graph.miz) and [prefix](base_prefix.miz)
clients remain separate. No previously proved statement is counted again.

## Exact sources

The [comparison entry](base_correspondence.miz) imports only the complete
[syntax module](../fol/syntax.miz). Its other definitions are literal source
excerpts, including visibility and properties. No renaming. They have local
module identities in this comparison. No Base package or reusable proof
artifact is loaded.

| Source | Source lines | Entry lines | Comparison rows |
| --- | ---: | ---: | ---: |
| Base `foundation/src/relations.miz` | 1–31 | 6–36 | 60–64 |
| [AB](collection_lemmas.miz#L118) members and code | 118–128 | 39–49 | 65–66 |
| [AB](collection_lemmas.miz#L150) rows | 150–155 | 51–56 | 67 |
| [AB](collection_lemmas.miz#L1854) grid | 1854–1859 | 58–63 | 68 |
| [AB](collection_lemmas.miz#L7274) bits and literal | 7274–7284 | 65–75 | 69–70 |
| [AB](collection_lemmas.miz#L7783) image | 7783–7787 | 77–81 | 71 |

Base head `ca3074d17cee8fbc40600fc5a8e624cb906375c1` and its parent
`966bd357269e7e20ad62211fa444f634ef034749` both give blob
`e14586db5a9e0d86b2cb027e4375e1c38188bb7b`. The Base excerpt is
copyright (c) 2026 Kazuhisa Nakasho under the [MIT license](../../LICENSE).
Formal parent `d1f29c6f4587799c774905586107bf1d607dbdbd` matches the
supplied 461-item AB prefix through byte 392523 (exclusive). AB rows
100, 101, 103, 147, 318, 319 and 337 supply the seven private definitions.

## Comparison and limits

The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10 and 13–16,
with the existing predicate syntax limitation. The supplied indexed
[probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
is attributed to `8e2656332727cea9d1db689732bab06e8b6cd202`, SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Use the AB edition 2026 package shell, empty `src/lib.rs`, and only
`src/fol/syntax.miz` and `src/foundation/base_correspondence.miz` copied
from `formal/`. On dev-linux2 with offline Cargo 1.100.1 and one thread,
the command from each new package was

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$comparator" foundation.base_correspondence indexed
```

| Trial | Entry bytes | Collected | Result |
| --- | ---: | ---: | --- |
| Range | 3069 | 73 | Passed |
| Through product | 3975 | 74 | Passed |
| Through restriction | 5043 | 75 | Passed |
| Direct graph transfer | 6187 | — | Loaded, then `subset.source.unsupported_or_inconsistent` |
| Exact graph witness | 5813 | 76 | Passed, proofs 72–75 |
| Wrong domain | 5813 | 76 | `kernel.theorem.unproved` as expected |

The failed transfer tried rewriting the graph and value claims along
the rows equality. Intake gave no failing span. The sole repair names
the intersection by equality and takes it explicitly, preserving both
premises and conclusions. The negative changes only `fol_graph(T, B)`
to `fol_graph(T, A)`. A singleton domain cut to the empty set refutes it.
Successful runs returned Kernel schema 1, zero release registration views
and empty stderr. See the unsigned [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
author handoff for the individual packages, maps and raw output.

No AB replay or change to its eleven original results. The injection
bound remains open under STOP. No official-pin check, independent audit,
qualification, pilot execution, R generation or P ⇒ R validation. The
foundation, toolchain and source correspondence remain trust assumptions.
All holds and the rest of the [#37 plan](../proof-plan.md) remain in force.
