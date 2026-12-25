# Last value and smaller target for [#39 P0](https://github.com/aabaa/mizar-evo-formal/issues/39)

Two independent comparison proofs advance the successor case of
[PlanFiniteInjectionBound](collection_lemmas.miz#L406-L410). **The bound remains open.**
Both use [#199’s range clause](injection.miz#L5-L10). Only shrink needs
[all-row injectivity](injection.miz#L70-L74). Neither clause restricts keys.

## The same value and the same graph

[PlanInjectionLastExists](injection_last_exists.miz#L5-L38) uses
[successor and graph totality](../fol/syntax.miz#L206-L229) to obtain a row
at m ∈ k. Every set x belongs to {m,x}. For each such stored x, the range
clause gives x ∈ A. The proof takes x itself, retaining y = x in the
intermediate claim. Thus one y satisfies both conclusions. This needs
neither injectivity nor an enumeration.

[PlanInjectionShrink](injection_shrink.miz#L25-L141) fixes P, y and B.
It needs only the graph and subset conjuncts for P from
[PlanInjectionRestrict](injection.miz#L86-L92). It takes the row of R at m,
successor, range and injectivity on R, and the supplied membership law
for B. The new [LibWithoutValueDef](injection_shrink.miz#L18-L23) names
the [object-level deletion clause](collections.miz#L115) alone. It asserts
no enumeration or finiteness.

1. [Rows](injection_shrink.miz#L36-L59) starts with an arbitrary value row
   of P. It applies graph shape at that very pair. The private constructors
   are verbatim [collection definitions](collection_lemmas.miz#L118-L128),
   local because their originals are private. As in the
   [checked lookup proof](../../tests/parsing/subsettrans/offsets.md#what-moved),
   the code equals the [Kuratowski pair](../fol/syntax.miz#L24-L27).
   Equality with a pair whose first coordinate belongs to m identifies
   that coordinate with i, including on the diagonal. Inclusion P ⊆ R
   then transfers the row. Agreement on m alone permits extra keys.
2. [Range](injection_shrink.miz#L60-L117) obtains x ∈ A and derives
   [#200's exclusion](injection_exclusion.md) directly. If x = y, R stores
   y at both m and i. Injectivity gives m = i. Taking i would exhibit
   a member of m equal to m, impossible by naturalness of k and m ∈ k.
   Hence x ≠ y and x ∈ B. Neither lookup nor exclusion is an extra premise.
3. [Distinct](injection_shrink.miz#L118-L141) transfers two rows with the
   same value and applies injectivity on R. The conclusion retains
   `fol_graph(P,m)`, including totality, with both original universal
   clauses for P and target B.

Hand controls for m = 1 and k = 2 use R = {(0,0),(1,1)}, A = {0,1}
and y = 1. Keeping P = R preserves inclusion and all bounded equivalences
but violates graph shape on m and retains 1. With P = {(0,0)}, deleting
0 instead of 1 loses a required value. A constant graph with value 1
still supplies a last value but defeats shrink without injectivity.
For m = 0 an empty relation on k = 1 satisfies range and lacks totality.

## Remaining induction argument

Informally, induct on enumeration length n. At zero use
[PlanInjectionEmptyTarget](injection.miz#L13-L68). For positive n and
k = 0 one needs 0 ∈ n. For positive k and n take
[predecessors](natural_predecessor.md) m and d respectively. Keep the y
from existence and P from restriction. Complete DropOne must supply
a length-d enumeration of B with exactly the deletion law for this y.
Successor gives naturalness of m. Applying the induction hypothesis at d
to the same P with the two clauses from shrink would yield m ∈ d or m = d.
Successor monotonicity would give k ∈ n or k = n.
The owner reports [#202](https://github.com/aabaa/mizar-evo-formal/pull/202)
Monotone accepted in comparison and [#201](https://github.com/aabaa/mizar-evo-formal/pull/201)
DropOne partial. Neither was imported. Full DropOne, natural induction
and their checked composition remain outstanding here.

## Separate linked comparisons

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1. Formal parent
`476a309a44f1b9622c9ddd5ae9c3d420261f1f08`, tree
`b4f32ff83af36b54532299be9032ed3eb503960d`, unchanged Mizar sources from
`f6be858d0c5d513fce02506db90bb1cb3ef7891a`. Each six-file
[edition 2026 fixture](../../tests/parsing/subsettrans/proof-checks.sh#L145-L155)
used Cargo.toml, Cargo.lock, empty src/lib.rs, complete parent
[fol.syntax](../fol/syntax.miz), a definitions-only foundation.injection
and one entire new entry at its module path under src. Construct the
projection by concatenating [the syntax import](injection_exclusion.miz#L3)
and [injection lines 4–10](injection.miz#L4-L10) verbatim, appending
[lines 69–74](injection.miz#L69-L74) only for shrink. No old injection or
collection proof was included. The complete syntax file includes its
three existing theorems.

The prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L41-L82)
at recorded revision `6a41df21970ca98c7549e5c134069dd03f91e567` had SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each distinct input ran once offline on CPU with 60-second CPU and wall
limits. The commands below abbreviate the absolute executable path. Inputs,
probe and processor source hashes matched before and after each invocation.

```sh
/usr/bin/timeout --signal=KILL 60s imported foundation.injection_last_exists indexed
/usr/bin/timeout --signal=KILL 60s imported foundation.injection_shrink indexed
```

| Input | UTC on 2026-12-25 | Items | Kernel | Exit |
| --- | --- | ---: | --- | ---: |
| Last value | 21:53:30.098462–21:53:30.624403 | 62 | schema 1, proof 61 | 0 |
| Initial shrink | 21:54:56.717449–21:54:57.175240 | 66 | kernel.theorem.unproved | 1 |
| Repaired shrink | 21:55:35.719819–21:55:36.301373 | 66 | schema 1, proof 65 | 0 |

Both passes had empty stderr, zero release registration views and TG basis
`e19dce4eaaedd99d18b5efe76083fbf1f8eb4df2d8eec96281d5c2e0afa24335`.
Syntax occupies 0–59, range 60, and in shrink injectivity 61, the two
constructors 62–63 and deletion 64. The indexed blocks record `take x`
in Each and `take i` under the collision hypothesis respectively.

The initial input is preserved separately. Its only difference was
[line 101](injection_shrink.miz#L101), which used
`((fol_value(R, i, y) & fol_value(R, m, y)) implies i = m))`.
The [comparison Kernel](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6232-L6264)
matches the full guarded instance after [ordering equality operands](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6358-L6362).
The repair specializes at m,i in that order, aligning the guard with
m = i. This is a static diagnosis. The failure reported no proof location.

| Source | SHA-256 |
| --- | --- |
| fol.syntax | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| Range projection | `2941ac6196e8ae1e19d1cb6c40602109cefe9bf2e1b97b704a1233d4bbfce7ee` |
| Both clauses | `1bd478bf15194e0f0c2a8d7b843167196b1c3055b2b61b611b09e6fffa8ee3b6` |
| Last value | `2f688013a1a02f5d7b74a289f2818e27c063d21726fa9fee03e9edc4f3c38770` |
| Initial shrink | `45e5c06efbf3339003e3c4cf0397d99c1e6e11ac0160f14a25ab24a3916e7ddb` |
| Repaired shrink | `01f2fd141d239e2278050a27f2b1f0dde5d8382ce987ce7b8a37b6cd754215b6` |

Unsigned author evidence for [#63](https://github.com/aabaa/mizar-evo-formal/issues/63).
No combined or full-import check, local-only run, independent audit,
reusable receipt, pilot execution, R generation or P ⇒ R validation.
The [official pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` was unrun and unchanged.
[Notation limits](README.md#authority-and-reuse), Kernel, TCB, axioms,
qualification, #188 signature wait and HOLD remain unchanged.
