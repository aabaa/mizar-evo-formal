# General finite union for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison Kernel checked [PlanFiniteUnion](finite_union_full.miz#L2281-L2326)
at zero-based row 156 of 157. This proves the union part of
[PlanFiniteSetOperations](collection_lemmas.miz#L394-L396) in this comparison
entry, subject to the processor and its foundation. The exact statement is

```mizar
for A, B being set st fol_finite(A) & fol_finite(B) holds
  ex C being set st lib_union(A, B, C)
```

[LibUnionDef](collections.miz#L120-L125) at row 88 requires all three sets
to be finite and the membership equivalence for **every object**.
No intersection, difference, product or full conjunction claim follows.
The original open statement and [#214 conditional proof](finite_union.md)
remain unchanged. The historical #117 evidence is recorded there. Neither
the old inputs nor the readiness and offset attempts were run.

## Argument and checked dependencies

Write V(k) for [union_prefix(A,B,F,k)](finite_union_full.miz#L1441-L1446).
[Row 156](finite_union_full.miz#L2281) opens the actual [FolFiniteDef](../fol/syntax.miz#L237-L244)
listing F,m of B. The singleton guards hold for any graph and length by
reflexivity. There is no injectivity premise. The predicate inc_source
combines set members of B, the sequence and the exact image on sets.

- [Rows 135–136](finite_union_full.miz#L1448-L1503). Both arms of V(k)
  bound the object p. The right arm requires p in B and a set x equal to p
  listed at a position in k. No position lies in zero, so V(0) = A.
  At m each object of B has a set witness by fol_set_members(B), and
  the image gives its position. Thus V(m) has exactly the union members.
- [Rows 137–140](finite_union_full.miz#L1506-L1742). For k in m and
  successor h, an old position stays a position in h. Every position
  in h is old or is k. Functionality at k identifies the last value x,
  and k witnesses x in the image of F, hence in B. Extensionality gives
  V(h) = prod_adjoin(V(k),x), including when x was already present.
  Totality supplies x. [PlanFiniteAdjoin](finite_union_full.miz#L1032)
  at 118 gives finite growth.
- [Rows 144 and 147](finite_union_full.miz#L1838-L2022). In the successor
  s of m, separate the lengths with nonfinite V(k). Every such k is nonzero
  by the base case. Rows 129 and 133 give naturalness and an actual
  predecessor j in k with fol_successor(j,k). Transitivity gives j in s.
  If k is in m then j is in m by transitivity of m. If k = m this follows
  directly. The contrapositive of finite growth puts j in the same bad set.
- [Rows 150–152](finite_union_full.miz#L2030-L2214). A nonempty subset of
  natural s has a minimum by the original extrema clause, rows 121–123.
  At a least k a smaller member j would give k = j or k in j, contradicting
  strictness by transitivity of k. [Row 141](finite_union_full.miz#L1746-L1836)
  also excludes j = m. Hence a descending subset is empty. Using
  PilotMakeSuccessor at 106, apply this to the bad subset of pilot_succ(m).
  Any failing length k would itself witness membership in that empty set.
  This proves finiteness for **all** prefixes through m.
- [Row 154](finite_union_full.miz#L2223-L2272) specializes at m in
  pilot_succ(m) and uses row 136 and LibUnionDef. Row 156 takes that
  very V(m) as C. No choice of offsets, concatenation or subset closure
  is needed.

All ten added definitions are private. Besides the carrier, bad set and
minimum set, they name the row hypotheses, predecessor existence, a smaller
member, descent, the earlier key facts, all-prefix finiteness and the
original existential. They add no axioms. For empty B the endpoint
is A. For A = {a} and a listing [a,b,b] of B, the only change of
membership occurs at the second step. These are mathematical checks.

## Input custody and assembly

Unsigned ASSURE-06/v1 author evidence over LIB-01/v1 and FOL-01/v1.
Formal parent `bae3bd4b732c0bf60362bccbb9f8679212006d4b`, tree
`bf8b2803950494e1568c497166825bc98247e05d`. The [specification pin](../../docs/upstream-spec.md)
is `22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13, 14
and 16, with the [predicate notation limitation](README.md#authority-and-reuse).
The #214 source SHA-256 is
`083ffbc656c2ff78f7b193251cb13b8b13877e4efd35600aefbbc65a7906dfaf`.

The complete [entry](finite_union_full.miz) is 73,819 bytes, SHA-256
`c834998dcdef9e58bfa32b5e0774f92df8e7d9ad5d471b70cc2005b8e4f319f4`.
Concatenate the following bytes in order, with no added separators.
Offsets are zero-based and half-open.

| Source | Lines in entry | Bytes | SHA-256 of included bytes |
| --- | ---: | --- | --- |
| finite_adjoin_full.miz in full | 1–1141 | [0,37753) | `7219ebbb0e8c2acdd2d138f8f6bdf00856da701d81dc35f310953eb935a7a6b5` |
| Integrated predecessor after line 3 | 1142–1437 | [37753,46714) | `95565b2c50e8bc795531b0c08f31f169d074e44eeb146e3ab919382d1036ccdf` |
| New union fragment including leading LF | 1438–2326 | [46714,73819) | `b60c6a39b0e83d2a87a6dcff4ddbfca998dce5e46cdf974b184e81fb7adc82b4` |

Reconstruct the [predecessor integration](natural_predecessor.md#exact-comparison-scope)
from all of natural_extrema.miz, natural_successor_law.miz from line 4,
one LF and natural_predecessor.miz from line 6. Its full SHA-256 is
`2dc0f928939470a369247c73f0cfad9797b611c714d090c98df8c58d0896ddcc`.
Only the first two comments and repeated import are omitted in the join.
The previous raw manifests, packages, exit 0, streams and indexed rows
118/119 and 74/75 matched the supplied sources. Both had Kernel schema 1
and zero registration views. Their theorem bodies are in the new entry.
No imported theorem citation or reusable receipt is assumed.

## Linked comparison

The prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
used comparison processor `6a41df21970ca98c7549e5c134069dd03f91e567`
and binary SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each fresh regular formal 0.1.0 package copied the adjoin Cargo.toml
(2021, Mizar 2026), formal-only v4 Cargo.lock and empty src/lib.rs.
The full parent formal/fol/syntax.miz and formal/foundation/{integers,collections}.miz
matched the earlier package byte for byte. Copy them under src/ preserving
paths below formal/, and the entry to src/foundation/finite_union_full.miz.
From each package root with existing HOME and PATH, one sampled idle
allowed core, offline Cargo, one Cargo job, Rayon and OpenMP thread,
GPUs hidden and no build, the command was

```sh
/usr/bin/taskset -c "$cpu" /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.finite_union_full indexed
```

UTC on 2026-12-25. All loaded. Each exit 0 had Kernel schema 1, zero
release registration views, complete indexed rows and empty stderr.
01 stopped before collection at `subset.source.unsupported_or_inconsistent`.
All other exits 1 reported `kernel.theorem.unproved` after collection,
without a success row, release result or failing leaf identification.

| Input | UTC start | CPU | Wall s | Collected | Exit |
| --- | --- | ---: | ---: | ---: | ---: |
| 01-zero | 23:08:43.172 | 1 | 1.315 | — | 1 |
| 02-zero | 23:09:04.204 | 0 | 1.361 | 136 | 1 |
| 03-zero | 23:09:17.193 | 0 | 1.560 | 136 | 0 |
| 04-end | 23:09:40.659 | 0 | 1.599 | 137 | 0 |
| 05-position | 23:10:05.795 | 0 | 1.664 | 138 | 0 |
| 06-adjoin | 23:10:25.379 | 0 | 1.476 | 139 | 1 |
| 07-adjoin | 23:10:47.730 | 0 | 1.475 | 140 | 1 |
| 08-adjoin | 23:11:07.280 | 1 | 1.732 | 140 | 0 |
| 09-step | 23:11:29.197 | 0 | 1.779 | 141 | 0 |
| 10-earlier | 23:11:51.315 | 1 | 1.581 | 142 | 1 |
| 11-earlier | 23:12:00.116 | 0 | 1.806 | 142 | 0 |
| 12-least | 23:12:32.248 | 0 | 1.662 | 145 | 1 |
| 13-least | 23:12:47.887 | 1 | 1.666 | 146 | 1 |
| 14-least | 23:13:01.487 | 0 | 1.652 | 146 | 1 |
| 15-badpred | 23:13:31.576 | 0 | 1.586 | 145 | 1 |
| 16-badpred | 23:13:41.374 | 0 | 1.882 | 145 | 0 |
| 17-descent | 23:14:07.185 | 0 | 1.905 | 148 | 0 |
| 18-empty | 23:14:32.601 | 0 | 1.695 | 150 | 1 |
| 19-empty | 23:15:08.025 | 0 | 1.708 | 150 | 1 |
| 20-first | 23:15:54.209 | 0 | 1.991 | 151 | 0 |
| 21-empty | 23:16:08.312 | 0 | 2.040 | 152 | 0 |
| 22-prefixes | 23:16:29.837 | 3 | 2.074 | 153 | 0 |
| 23-length | 23:17:12.696 | 0 | 2.094 | 155 | 0 |
| 24-union | 23:17:29.508 | 1 | 2.144 | 157 | 0 |
| 25-outside | 23:17:53.262 | 0 | 1.840 | 157 | 1 |
| 26-bound | 23:17:55.820 | 0 | 1.858 | 157 | 1 |
| 27-witness | 23:17:58.376 | 1 | 1.852 | 157 | 1 |

### Changes between attempts

- 01–03 introduced a representative with an explicit witness as required
  by the [block profile](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3570-L3577),
  then unfolded the position test and zero together at membership.
- 06–08 grouped the row hypotheses, then retained the full implication
  while folding that guard at the same value. 10–11 separated predecessor
  exclusion from the conjunction used for the witness. These changes
  reduce the work of the [bounded propositional check](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L4993-L5000).
- 12–14 tried to prove finite prefixes at lower bounds directly. Naming
  the predecessor existential and then keeping its rule universal failed.
  That block was abandoned. 15–16 instead proved that each bad length
  has a predecessor, using explicit finiteness transfer along V(0) = A.
  17 used the contrapositive of growth for descent from any bad length.
- 18–19 tried direct extraction of a least witness and then identity
  transport of its membership. 20 separately proved inhabitation of
  the set of minima. 21 used this membership guard to finish the empty
  subset proof. 23 moved the endpoint object binder before the listing
  guard so the instance exposes A and the object to the [matcher](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6232-L6264).
  These are proof changes and inferred explanations of the refusals.
- 25–27 each changed one line of 24. At line 1530 take h instead of k,
  outside the successor length h. At 2243 require m in m. At 2316 take
  the zero prefix, which loses b for empty A and B = {b}. The rejections
  are controls. The counterexamples follow from the definitions.

Final stdout SHA-256
`c2fe2f638b50d3cbd9b05aee6a998a11f74a42c8f7e72b62923ed5f848884bdf`.
The unsigned parent handoff in `evidence/author/<input>/` retains each
seven-file package, suffix, before and after manifests, actual argv,
environment overrides, times, exit and both raw streams. All recorded
before and after hashes match. The shared probe, fixture snapshot,
processor and capture code can mask common errors. Independent parent
audit is pending.

No local-only or official-pin run, pilot execution, R generation or P ⇒ R
validation. No change to the pin, public definitions, existing imports,
Kernel, TCB, axioms, qualification, authority, #188 signature or HOLD.
Issue #39 remains open.
