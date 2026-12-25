# Adjoining a left coordinate

Unsigned author result for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1. The linked comparison Kernel
checked [PlanProductAdjoinLeft](finite_product_adjoin.miz#L41-L135).
For arbitrary sets A, a, B and **every object p**,

    p ∈ grid(adjoin(A,a), B) ⇔ p ∈ grid(A,B) ∨ p ∈ grid({a},B).

The [private definitions](finite_product_adjoin.miz#L27-L39) bound adjoin
by A and the singleton and name grid membership with `prod_in`.
The import, pair constructor, ordered code and grid are byte-identical to
[PR #207, lines 3–24](https://github.com/aabaa/mizar-evo-formal/blob/8fc6d77bdc4c3652d97cfaa3acd7d4b25f241d05/formal/foundation/finite_product.miz#L3-L24).
That file and its checked package match the saved SHA-256
`810ade8994759805ab52292ee8420d8fff6d94f686ff0517609f11efc36aed50`.
The proof uses LibGridDef directly. No prior theorem was replayed or assumed.

`Place` takes x and y as the two witnesses. Opening the enlarged grid
gives p = lib_code(x,y) with y ∈ B. `Split` sends the same code to the
old grid when x ∈ A and to the singleton grid when x = a. `Keep` and
`Extend` give the two converse inclusions. The cases may overlap.
An empty B supplies no witnesses. An object outside the pair codes
cannot enter any of the grids.

## One linked check

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, entry SHA-256
`3cd540b0d4ba358d328754df2559e448c6caf27365fb26eae3793fe99c4754ba`.
The [comparison probe](../../tests/parsing/subsettrans/offsets.md#reproduction-and-scope)
used processor `6a41df21970ca98c7549e5c134069dd03f91e567`, prebuilt
`imported` SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The isolated formal 0.1.0 package used Cargo 2021, Mizar 2026, a version 4
lock containing only formal and empty src/lib.rs. Copy the entry and the
parent's fol/syntax.miz, foundation/integers.miz and foundation/collections.miz
from formal/ under src/ with paths preserved. Only fol.syntax is imported.
With Cargo on PATH, offline and GPU visibility disabled, the command was

```sh
/usr/bin/taskset -c 23 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.finite_product_adjoin indexed
```

2026-12-25 22:35:12.079502–22:35:12.645463 UTC, exit 0, empty stderr.
66 items collected, including 60 from fol.syntax, private definitions
60–64 and the proof at 65. Kernel schema 1, release registration views 0.
The seven package files and tool hashes matched before and after.

[PlanFiniteProduct](collection_lemmas.miz#L412-L414) remains open.
Finite union and induction remain separate obligations. Parent audit
pending. The [pin](../../docs/upstream-spec.md) at `22d63fd0673b9b00e589ef4c363f67ca350277ec`
(Chapters 9, 10, 13, 14 and 16) was unchanged and unrun.
The [predicate notation limitation](README.md#authority-and-reuse) remains.
No local-only check, reusable receipt, pilot execution, R generation or
P ⇒ R validation. No change to axioms, Kernel, TCB, qualification,
approval, the #188 signature or HOLD.
