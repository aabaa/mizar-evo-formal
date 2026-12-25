# Sequence append for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison Kernel checked **[PlanAppendExistsUnique](sequence_append.miz#L700-L812)**
at row 112 of 113 (zero based). The declaration matches the
[original](collection_lemmas.miz#L247-L250) byte for byte after removing
`open `. For any sets R, n, x, the sole premise is `fol_sequence(R, n)`.
The result gives existence and equality of any two outputs under the
unchanged [LibAppendDef](collections.miz#L47-L55). The original open
module and proof draft remain unchanged.

## Argument and reuse

- **Uniqueness** passed separately at row 98 of 99. Its [proof block](sequence_append.miz#L761-L810)
  is identical in the full proof. Each append supplies its own successor
  length. [PlanSuccessorUnique](sequence_append.miz#L229-L255) identifies
  them by object membership. [PlanAppendAtLength](sequence_append.miz#L159-L227)
  transfers old rows through R. At n, functionality forces the value x.
  [Graph equality](sequence_append.miz#L5-L157) then covers every object.
  This argument uses no successor construction. The graph proofs through
  PlanGraphEquality and the successor uniqueness proof are included in
  source order. No open theorem is cited.
- **Existence** takes the [graph obtained by adjoining (n,x)](sequence_append.miz#L707-L759).
  The [two existing constructions](../../tests/parsing/subsettrans/offsets.md#L70-L78)
  prove naturalness of the successor, graph shape, totality, functionality
  and the last row. Their [source](../../tests/parsing/subsettrans/singleton.miz#L290-L715)
  and pair code are included with only the two public constructor copies
  made private. At i ∈ n, irreflexivity gives i ≠ n. Inverting the pair code
  excludes the new row there and proves both directions of preservation.
  No Adjoin or Intersect premise, map, lookup, concatenation or finiteness
  theorem is needed.

At length zero only the new row remains. Repeating a payload at a different
key is allowed. A conflicting last value violates functionality and a junk
object violates shape. These are hand checks. Static text checks rejected
an added payload guard and a vacuous equality. No negative processor run.

## Linked comparison

Unsigned ASSURE-06/v1 author evidence over LIB-01/v1 and FOL-01/v1 at Formal
`94a252c69d40df8a67623819ed0169b890e5fdd4`. The [pin and notation limits](README.md#authority-and-reuse)
remain at `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The [import probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
used processor `6a41df21970ca98c7549e5c134069dd03f91e567` and prebuilt
binary SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

Each fresh [formal package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
used Mizar edition 2026, v4 lock, empty src/lib.rs, complete fol/syntax,
foundation/integers and foundation/collections under src, and the new
foundation/sequence_append entry. Offline, GPU visibility disabled, one
Rayon and OpenMP thread each. From each package root the command was

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$imported" foundation.sequence_append indexed
```

| UTC on 2026-12-25 | Entry | Collected | Exit and observation |
| --- | --- | ---: | --- |
| 22:35:07.364598–22:35:08.010250 | Common length | — | 1, `subset.source.unsupported_or_inconsistent` |
| 22:35:27.947520–22:35:28.769976 | Explicit common witness | 97 | 0, PlanAppendAtLength |
| 22:36:01.550757–22:36:02.267014 | Both lengths together | 99 | 1, `kernel.theorem.unproved` |
| 22:36:32.744312–22:36:33.608649 | Separate lengths | 99 | 0, PlanAppendUnique |
| 22:37:17.125391–22:37:18.284970 | Full theorem | 113 | 0, PlanAppendExistsUnique |

The first repair supplies T for the common graph, meeting the
[collector's explicit witness requirement](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3570-L3576).
The second isolates each length elimination. The diagnostic identified
no failed proof step. Every pass returned Kernel schema 1, zero release
registration views and empty stderr. All input hashes agreed before and
after. Final source SHA-256 `b492cc3c7af87791b6c63d9cc4ef27b03bd330d9d40e8ab9b3cf556263cb0078`.
Raw stdout SHA-256 `a752aa777219b9a21022469c87eaf0d5bba10d77b4e6c433e84bdda9da49f03b`.

This covers one original mathematical target. Independent audit and
official-pin checking remain outstanding. No flattened local run, build,
reusable receipt, pilot execution, R generation or P ⇒ R validation.
No change to the Kernel, axioms, TCB, qualification, approvals or holds.
