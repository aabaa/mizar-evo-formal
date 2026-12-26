# Ordinal extrema of the targets of a square restriction · [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**HOLD.** One new source theorem passed the linked comparison for
ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1. No original target count changes.

## What transfers

[BaseOrdinalTargets](base_ordinal_order.miz#L63-L118) takes arbitrary sets
R, n and A with [fol_natural(n) and fol_subset(A,n)](../fol/syntax.miz#L172-L204).
A can have gaps. Put T = R ∩ (A × A), using Base's constructors, and
B = graph_range(T). Write P for Base's ordered pair.

* For **every object** p, p ∈ T iff p ∈ R and there are objects i,j in A
  with p = P(i,j). This excludes nonpairs as well as out-of-square rows.
* For **every object** y, y ∈ B iff there are **sets** i,j in A with
  y = j and [fol_value(R,i,j)](../fol/syntax.miz#L213-L217).
  The first coordinate is the key and the second is the target.
* B ⊆ A. If B differs from fol_zero, [lib_has_extrema(B)](collection_lemmas.miz#L2561-L2569)
  holds. There are a,b ∈ B with a = x or a ∈ x, and x = b or x ∈ b,
  for every set x ∈ B. The witnesses can coincide.

The order here is membership on the **targets**. R need have no order
properties. The proof uses neither functionality nor totality. In
particular [fol_graph](../fol/syntax.miz#L219-L229) requires exactly one
value per key, which strict membership on a nonempty finite ordinal
cannot provide at the greatest key. No existence of a graph coding
membership, order on R, or naturalness of A or B follows.

The product gives object coordinates. Pair injectivity fixes them even
for a diagonal row. Transitivity of n supplies set representatives for
its members, hence for members of A. On these sets the Kuratowski codes
agree, so the old row at (i,j) is exactly the Formal value test. In the
reverse direction use the same sets as object witnesses. The target
bound gives B ⊆ n. Specializing the original extrema clause at B leaves
just its nonemptiness guard.

For example, take n = 4, A = {0,2,3} and R containing exactly the pairs
(0,3), (3,2), (1,0), (2,1) and the nonpair ∅. The targets are {2,3},
with minimum 2 and maximum 3. The outside key and outside value are
eliminated independently. An empty square has no extremum. These are
hand examples.

## Source boundary

The local candidates [RestrictedOrderTests](https://github.com/aabaa/mizar-evo-base/blob/da48cea0f175bd30438200a10d849cf1d0aec961/foundation/src/restricted_order.miz#L6-L22)
and [SquareConverseWitnesses](https://github.com/aabaa/mizar-evo-base/blob/ca3074d17cee8fbc40600fc5a8e624cb906375c1/foundation/src/square_converse.miz#L19-L37)
share the square witness. The former transfers individual transitivity
and antisymmetry failures. The latter reverses edges and also handles
missing loops. Neither supplies a Base natural or ordinal predicate.
Both are separate candidates on `966bd357269e7e20ad62211fa444f634ef034749`.
The comparison uses the forward square only. Neither proof is a premise.

| Entry lines | Literal source | Linked rows |
| --- | --- | --- |
| 3 | Complete [syntax](../fol/syntax.miz) via the usual relative import | 0–59 |
| 6–36 | Base foundation/src/relations.miz 1–31, common blob `e14586db5a9e0d86b2cb027e4375e1c38188bb7b` | 60–64 |
| 39–58 | [Collection lemmas](collection_lemmas.miz#L2561-L2580), AB rows 168–170 | 65–67 |
| 63–118 | New proof | 68 |

The copies have local identities. Base is copyright (c) 2026 Kazuhisa
Nakasho under the [MIT license](../../LICENSE). No new definition,
official dependency, pin, Kernel, TCB, qualification or axiom change.

## Reproduction and limits

The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13–16,
with the [predicate notation limitation](README.md#authority-and-reuse).
Use the [AG edition 2026 package shell](base_correspondence.md#comparison-and-limits)
with this entry replacing base_correspondence.miz. The supplied indexed
comparator is attributed to `8e2656332727cea9d1db689732bab06e8b6cd202`,
SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
On dev-linux2, offline Cargo 1.100.1, one job and one thread, from the
package root the command was

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$comparator" foundation.base_ordinal_order indexed </dev/null
```

Trials 12–14 passed with 69 items, Kernel schema 1 and zero registration
views. Only 14 is the committed statement. Trials 17–21 each changed its
header and returned `kernel.theorem.unproved` after 69 items. They select
the key, omit either endpoint guard, require extrema even for the empty
range, or keep junk. The unsigned [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
handoff records all 21 distinct inputs. Trials 01–11 stopped on the strict
row description, path, asymmetry, comparability and sequence loop tests.
Trials 15–16 stopped on the stronger biconditional with existence of a
Formal row inside A. No proof credit for any of those attempts.

No official-pin acceptance, standalone local check, independent audit,
pilot execution, R generation or P ⇒ R validation. Previous stops stand.
