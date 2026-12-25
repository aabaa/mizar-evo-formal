# Finite subsets with repeated values

The linked comparison Kernel checked [PlanFiniteSubset](finite_subset.miz#L317-L378)
for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) and the
[intersection and difference corollary](finite_subset.miz#L394-L426).
The general statement uses only finiteness and inclusion.

```text
for A, B being set st fol_finite(A) & fol_subset(B, A) holds fol_finite(B)
```

[Inclusion](../fol/syntax.miz#L171-L182) concerns **all objects**.
Consequently B inherits set members from A. [FolFiniteDef](../fol/syntax.miz#L237-L244)
requires a sequence with exact image and allows repetitions.
[LibEnumeratesDef](collections.miz#L68-L77) additionally requires equal
values to have equal indices. No enumeration, drop-one, induction, choice
principle or new axiom is assumed here.

## Witnesses and dependencies

The row numbers below are zero-based in the final 107-item entry.

- **102, [PlanFiniteEmpty](finite_subset.miz#L263-L315).** Given set members
  and no set b in B, take the graph and length both equal to fol_zero.
  Every subset of zero equals zero, discharging the extrema clause of
  naturalness. Shape, totality and functionality are vacuous. For each
  set x, neither membership in B nor a position in zero is possible.
  [AbsentIsNone](examples.miz#L195-L218) supplies the earlier proof
  pattern. No example is a premise.
- **97, [PlanRedirectGraph](finite_subset.miz#L49-L154).** For any
  fol_graph(E,n) and b ∈ B, form T = sub_redirect(E,n,B,b).
  Every object in T is a pair of sets with key in n. At k ∈ n, test
  whether E has a value in B there. If so, keep that row. All retained
  values there agree by functionality of E. Otherwise the unique old
  value lies outside B and the only output is b. The same b works at
  every missed position.
- **100, [PlanRedirectListing](finite_subset.miz#L156-L261).** Given
  fol_set_members(B), fol_subset(B,A), b ∈ B and sub_lists(E,n,A),
  row 97 and naturalness of n give a sequence. For any x ∈ B, use
  x ∈ A to obtain an old position k. Take x as the retained value
  and **that same k** as the new position. Conversely the grid excludes
  every output outside B. Thus T lists exactly B at length n and
  witnesses fol_finite(B).
- **103, PlanFiniteSubset.** Apply 102 or fix any one set b ∈ B.
  Open the original existential in FolFiniteDef. Its guards
  E ∈ {E,E} and n ∈ {E,n} follow from reflexivity. Apply 100 to those
  E,n and explicitly take T,n. No new length or ordering is selected.
- **106, PlanFiniteIntersectionDifference.** For fol_finite(A) and
  fol_finite(B), apply 103 twice. Take I = A ∩ B and D = A ∖ B with
  the exact object membership laws in [both contracts](collections.miz#L127-L139).
  The second finiteness hypothesis is required by the contracts.

### Formation of the private definitions

All eleven definitions are nonrecursive and private to this entry.
[The first three](finite_subset.miz#L5-L24) match lines 5–24 of
`formal/foundation/finite_product.miz` at candidate
`8fc6d77bdc4c3652d97cfaa3acd7d4b25f241d05`, tree
`50de3892128ff8d7bb3a5e3ac3e680abd53a0187`. The source, original
manifest, dependencies and comparison hashes matched its retained
80-item author capture. Its singleton proof informed the listing
argument. No product proof is included or cited. Its audit is separate.

LibMembersDef forms the pair set {a,b}. LibCodeDef uses three such
pairings to form {{a,b},{a,a}}, extensionally [fol_pair(a,b)](../fol/syntax.miz#L24-L27)
for set coordinates. LibGridDef uses the bounded image of j ∈ n and
v ∈ B under this code. Neither bound depends on the output or either
coordinate. Each code belongs to the double power set of n ∪ B.
This needs no finiteness of the product or union.
[SubRedirectDef](finite_subset.miz#L26-L47) separates inside that grid.
The existential identifying the code selects rows within the bound.
[SubInsideDef and SubOutsideDef](finite_subset.miz#L380-L392) both
separate inside A. The five predicates only name formulas for retention,
occupancy, a sequence with exact image, a position and inhabitation.
Existing definitions and open statements are unchanged.

## Connection to the original goals

For [PlanRemoveGraph](map_remove_graph.miz#L20-L71), lib_map(R,A)
gives fol_finite(A). Its B = lib_without(A,k) satisfies p ∈ B iff
p ∈ A and p ≠ k for every object p, hence fol_subset(B,A).
Row 103 supplies the missing finiteness condition in
`lib_remove(R,A,k,T,B) iff fol_finite(B)` for **that** T,B.
The removal graph restricts R to B. The redirected graph lists B
and need not be that map. This is a static composition only.
No same-entry removal existence proof or uniqueness proof was checked.
The [#205 observations](map_updates.md) remain separate.

[PlanPutExistsUnique, PlanRemoveExistsUnique and PlanFiniteSetOperations](collection_lemmas.miz#L382-L396)
remain open. Put still needs finite singleton extension for a fresh key.
Row 106 supplies only I,D. General union and product remain open.

Hand checks with distinct k,a show why deleting one position fails.
For [k,k,a] and B = {a}, redirection yields [a,a,a]. Cutting just one
k leaves an excluded value. Deleting the sole key uses the empty case,
and an absent key changes no value. A default outside B could leave a
hole in the bounded graph. For disjoint A,B the intersection is empty
and the difference is A. For A = B the roles reverse. These are hand
checks only. No negative processor controls were run.

## Linked comparison

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1. Formal parent #205
`7c909ce3715141b64810b9f255501e5374b78389`, tree
`057a98dec4f6f6d0f84d1db5886d4882d49e2eb0`.
The [official specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 13, 14
and 16, [notation limitation](README.md#authority-and-reuse)).
Comparison revision `6a41df21970ca98c7549e5c134069dd03f91e567`,
prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Final entry SHA-256
`652b6a9a75133f9b21100abaef830f0c374b88bf1dcb862c151146203665a363`.

Each fresh [formal 0.1.0 package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
used Cargo edition 2021, Mizar edition 2026, the formal-only v4 lock and
empty src/lib.rs. Copy the complete parent fol/syntax.miz,
foundation/integers.miz and foundation/collections.miz plus the entry
foundation/finite_subset.miz from formal/ to the same paths under src/.
Run once from each package root, offline with GPU visibility disabled,
inherited CPU 2 affinity, one Rayon and OpenMP thread, 60 s CPU and wall
limits. The operations case uses the complete delivered entry.

```sh
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.finite_subset indexed
```

UTC on 2026-12-25. Each success returned Kernel schema 1, zero release
registration views and empty stderr. Counts include 91 shared items.

| Case | Start → end | Items | Exit and new result |
| --- | --- | ---: | --- |
| empty | 22:30:00.703477 → 22:30:01.416332 | 93 | 0, empty 92 |
| graph | 22:30:37.719427 → 22:30:38.482101 | 98 | 0, graph 97 |
| listing | 22:31:04.124107 → 22:31:04.798680 | 101 | 1, `kernel.theorem.unproved` |
| range | 22:31:36.265715 → 22:31:37.094327 | 101 | 0, listing 100 |
| subset | 22:31:55.103644 → 22:31:55.814735 | — | 1, `subset.source.unsupported_or_inconsistent` |
| closure | 22:32:12.102649 → 22:32:13.001036 | 104 | 0, subset 103 |
| operations | 22:32:32.167882 → 22:32:33.096355 | 107 | 0, intersection and difference 106 |

Neither diagnostic identifies a leaf. The listing correction projected
b ∈ B separately to stay within the comparison checker's six-atom Boolean
limit. The subset correction explicitly took the graph and length
witnesses. This profile requires a `take` somewhere in a proof block. Both
statements were retained. The [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
unsigned author evidence includes all inputs, streams and before/after
identities. Shared probe and capture errors remain possible.

No local-only or official-pin check, reusable receipt, independent audit,
pilot execution, R generation or P ⇒ R validation. No change to the
Kernel, TCB, axioms, qualification, #188 signature or HOLD.
