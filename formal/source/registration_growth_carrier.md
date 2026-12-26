# A finite carrier and the exact image of strict growth

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · LIB-01/v1 · unsigned author comparison

**Run 15 checked six proofs and four private definitions** in a linked
348-item comparison entry. For finite U the difference B = U ∖ F has an
enumeration. Given a strict chain D with seed F and endpoint H ⊆ U,
[RegStrictImage](registration_growth_carrier.miz#L259-L331) constructs one
selected injection N and proves the exact range of N in its image I
inside B. A separate theorem proves I finite for finite B. The length
comparison below is a hand application of earlier results. No original
typed target closes.

## What the Kernel checked

Use [the strict chain and selection definitions](registration_growth.md#statements-and-connection-to-the-originals).
D[i] = A abbreviates `fol_value(D,i,A)`. The supplied length s is the
successor of k and D is a sequence of length s. For every i ∈ k the
strict chain supplies a successor j and reads D[i] = A, D[j] = C with
A ⊆ C, A ≠ C and `fol_set_members(C)`. Inclusion quantifies over
objects. The chain assumes neither a registration step nor a conflict
test. All other variables below denote sets unless marked object.

| Rows, zero-based | Checked statements and argument |
| --- | --- |
| [338–339](registration_growth_carrier.miz#L4-L33) | `reg_carrier_diff(U,F)` separates all objects x in U with x ∉ F. From `fol_finite(U)` alone, RegFiniteCarrier gives B ⊆ U, `fol_finite(B)` by PlanFiniteSubset (213), and the biconditional for every object. |
| [340](registration_growth_carrier.miz#L35-L65) | RegCarrierEnumeration takes this B and proves it finite and `ec_enumerable(B)`. Row 323 expands the latter to ∃ E,n. `lib_enumerates(E,n,B)`. EcEnumerationExists (337) handles repetitions in the original finiteness witness. |
| [341–342](registration_growth_carrier.miz#L67-L138) | Given the strict chain and D[0] = F, RegStrictSelection derives `reg_chain` by RegIncreaseData (165). It opens the list provided by RegFiniteSelection (172) and applies RegSelectedInjection (183) to that list. The conclusion includes ∃ N. `reg_list(D,k,N)` ∧ `fol_natural(k)` ∧ `fol_graph(N,k)` ∧ `lib_injective(N)`. The witness guard N ∈ {N} is unconditional. |
| [343–344](registration_growth_carrier.miz#L140-L233) | `reg_image(N,k,B)` separates objects x ∈ B equal to a set a listed at some i ∈ k. For a chain, D[0] = F, D[k] = H, a selected list and H ⊆ U, RegImageRange proves `ec_range(N,k,I)` for I = `reg_image(N,k,reg_carrier_diff(U,F))`. At a listed position RegSelectedKey (182) gives freshness. RegFreshRange (173) puts a in H outside F, so a survives the cut and represents itself. The reverse direction follows from separation. |
| [345](registration_growth_carrier.miz#L235-L257) | RegImageFinite proves I ⊆ B and `fol_finite(I)` by 213 for **any** N,k and finite B. It requires no enumeration of I. |
| [346–347](registration_growth_carrier.miz#L259-L331) | Under the strict chain, D[0] = F, D[k] = H and H ⊆ U, RegStrictImage opens 342, uses 344 and takes that very N. The existential contains all four clauses of 341 and `ec_range(N,k,I)`. Neither N nor a bound on k is supplied. |

Rows 277 and 336 expand the last range clause to

    for every set a, a ∈ I iff there exists i ∈ k with N[i] = a.

This law needs no finiteness assumption on U. With finite U, specialize
339 and 345 at the same B and N. Rows 340 and 347 are separate theorems
using the same difference expression. They do not equate E with N.
For D = [∅,{a,b}] and U = {a,b} with a ≠ b, either single selection
misses one element of B. When k = 0 the exact image is empty even
if U ∖ F is inhabited.

## Static composition only

For the witness of 347, a stored row without an index guard still has
its key in k by [RegSelectedKey](registration_bound.miz#L4-L37).
Consequently its value belongs to I by the range equivalence. Another
route is [RegSelectedRange](registration_bound.miz#L88-L164), row 185,
with A = U, the chain from 342 and the list from 347. This yields
a ∈ U and a ∉ F for every row, hence a ∈ B by 338. H ⊆ B would
generally be false. Row 344 uses the individual key and freshness laws.
It does not cite row 185.

The exact premises for [#220](registration_bound.md#length-boundary)
PlanInjectionComparison (saved row 163, lines 2804–2806) map as follows.

| Instantiation A = B, R = N | Source |
| --- | --- |
| `lib_enumerates(E,n,B)` | Open 340 using 323 for this U,F. |
| `fol_natural(k)`, `fol_graph(N,k)` | Open 347 using 346. |
| `lib_values_in(N,B)` | The all-row argument above, by hand. |
| `lib_injective(N)` | The same N from 347, with no key guards. |

The second conjunct of the saved PlanFiniteInjectionBoundForms
(row 164, lines 2884–2887) expands the last two predicates into exactly
the two unguarded universal premises in its first conjunct (2880–2883).
Both forms therefore give k ∈ n or k = n on paper. Fix E,n once for U,F.
A strict chain with the stated reads and containment cannot have n ∈ k,
by strict order on naturals. This rules out arbitrarily long such prefixes
conditionally. It supplies no next state, trace extension or endpoint.

Similarly, [LibEnumeratesDef](../foundation/collections.miz#L68-L76)
for N,k,I needs the set members from finiteness, the sequence from
`reg_list`, the exact range and injectivity restricted to keys in k.
This is a hand derivation. The combined image enumeration, named
all-row range into B, [LibDifferenceDef](../foundation/collections.miz#L134-L139)
with its additional seed-finiteness clause, and length comparison have
no successful combined proof here. The separate proofs of the difference,
its enumeration, injectivity and image remain as stated above.

[RegFiniteUniverse](https://github.com/aabaa/mizar-evo-formal/pull/225)
(saved row 341) gives a finite grid from finite symbol and subject sets.
Identification with the typed universe and endpoint containment remain
open. So do the [common instance relation and typed lifting](registration_closure.md#step-and-typed-correspondence),
[step existence](registration_step.md#author-observations-and-stop),
conflict handling, [TypStrictGrowthBound, TypClosureTerminatesOrConflicts,
typed leastness, uniqueness and soundness](type_registration_lemmas.miz#L68-L95).
No fixed point, successful run, finite semantic model or extra axiom
is assumed. No retry of #242 runs 06–07, #252's combined step or the
#220 proofs.

## Reproduction

Formal parent `e634042d8028f0077c1df040f950f1b73be4bed9`, tree
`3a8ecaca2818211295eea73efbe66861fbb1c3bb`. The [specification pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See Chapters 9,
10, 13, 14 and 16, [§17.7](types-registration.md#authority-and-selected-fragment)
and the [notation limitation](../foundation/README.md#authority-and-reuse).

Start from a fresh copy P of [#252 run 05](registration_step.md#exact-linked-assembly)
including its six support files. Q denotes the saved #225 entry
`finite_product_full.miz`. Its lines 3853–7007 are exactly the
[120 whole #174 blocks listed in #221](https://github.com/aabaa/mizar-evo-formal/blob/032d62a25820e4e13e494016b5a127885cb5b904/formal/foundation/finite_product_full.md).
Concatenating the listed spans from this Formal parent also reproduced
the block byte for byte. Saved #225 rows 195–314 move to 218–337.
Their proof steps cite outside the block only shared import rows
0, 4, 36–44 and 82. All three saved entries agree on indexed rows
0–90. #220 lines 787–794 and 853–858 already match parent entry
lines 2721–2734. No other #220 source was added.

| Run 15 entry | Lines | Bytes, end exclusive | SHA-256 |
| --- | --- | --- | --- |
| #252 | 1–4088 | [0,125069) | `074fcc154f7a1a087528fa3a30ef8ef0bde7eb09b8b2d68719e6fbaf9c59430b` |
| #174 via Q | 4089–7243 | [125069,217540) | `bdce75de1be770a6dc02cfc150dcf71ca6d6c800d6f2617f70946b9fb290f20b` |
| [New fragment](registration_growth_carrier.miz) | 7244–7574 | [217540,228690) | `ee721d990717c466cb0394ae269be34ccdd0c5557e310d3070b45f7b084037bd` |

The prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
uses comparison revision [6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
by supplied provenance. Equivalent assembly and exact probe invocation
from the repository root, with a fresh external capture directory C
and absolute paths for P, C and imported, follow.

```bash
entry="$P/src/foundation/registration_closure.miz"
sed -n '3853,7007p' "$Q" >> "$entry"
cat formal/source/registration_growth_carrier.miz >> "$entry"
cd "$P" || exit 1
: > "$C/stdin.txt"
env -i HOME="$HOME" PATH="$PATH" CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= \
  ROCR_VISIBLE_DEVICES= GPU_DEVICE_ORDINAL= NVIDIA_VISIBLE_DEVICES=none \
  /usr/bin/taskset -c 4 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s \
  "$imported" foundation.registration_closure indexed \
  < "$C/stdin.txt" > "$C/stdout.txt" 2> "$C/stderr.txt"
```

| Identity | SHA-256 |
| --- | --- |
| Prebuilt imported | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Saved #220 Forms | `5915e639c80657f293155c14da823c7833e89fad15c1302dae06f5f0274b04bd` |
| Saved #225 Q | `499fcdeebcba00643f870f8935ae724582f068e673b980e5bf08ee1b82743123` |
| Run 15 entry | `6407e9886cf2b8127618a7d1b1feaebae079c5c22db81749c6ea48b04681f540` |
| Run 15 before and after manifests | `046ca7f34db03f4fad9d309fe4a4413fb5e06ace67963d20f2b51cd374c05498` |
| Run 15 stdout | `3813f957ee46d5cbf3b1fd882ac2a99e4cde4662371681ec294625bae88906e9` |
| Raw evidence manifest | `7f78da87f012bf9cf8968d546649d06ad20e028544f06057d15a77885dbd20f8` |

## Author observations

All 22 distinct new inputs loaded on 2026-12-26 UTC. Run 01 used the
218-row parent alone before the new suffix. Later runs included the
enumeration block. Every exit 0 gave Kernel schema 1 on the comparison
TG basis, complete indexed rows, zero release registration views and
empty stderr. The first 218 indexed rows matched the parent byte for
byte. Counts overlap. Every exit 1 returned zero indexed rows and no
release verdict. A dash indicates `subset.source.unsupported_or_inconsistent`
before collection completed. All other failures reported
`kernel.theorem.unproved` without a failing leaf.

| Input | Start | Wall s | Collected | Exit |
| --- | --- | ---: | ---: | ---: |
| 01 carrier | 12:13:13.891 | 2.438 | 220 | 0 |
| 02 enumeration | 12:13:31.597 | 4.330 | — | 1 |
| 03 carrier witness | 12:13:50.873 | 4.387 | 341 | 1 |
| 04 enumeration lift | 12:14:10.838 | 4.951 | 341 | 0 |
| 05 rows | 12:14:28.895 | 4.393 | — | 1 |
| 06 row witnesses | 12:14:47.325 | 4.445 | 343 | 1 |
| 07 fresh values | 12:15:13.989 | 4.472 | 344 | 1 |
| 08 selection | 12:15:39.649 | 5.016 | 343 | 0 |
| 09 image | 12:16:30.944 | 5.076 | 345 | 0 |
| 10 image enumeration | 12:16:55.755 | 4.573 | 347 | 1 |
| 11 exact | 12:17:23.445 | 4.550 | 346 | 1 |
| 12 image rows | 12:17:46.838 | 4.572 | 347 | 1 |
| 13 image lift | 12:18:05.740 | 4.610 | 347 | 1 |
| 14 finite image | 12:18:15.812 | 5.115 | 346 | 0 |
| **15 strict image** | **12:18:43.758** | **5.201** | **348** | **0** |
| 16 growth carrier | 12:19:16.071 | 4.668 | 349 | 1 |
| 17 growth lift | 12:19:33.526 | 4.686 | 349 | 1 |
| 18 seed | 12:19:54.980 | 4.606 | 348 | 1 |
| 20 cut | 12:19:59.703 | 4.595 | 348 | 1 |
| 21 header | 12:20:04.355 | 4.538 | — | 1 |
| 19b empty domain | 12:20:15.274 | 4.592 | 348 | 1 |
| 22 unbounded | 12:20:19.925 | 4.587 | 348 | 1 |

* 02 asked directly for E,n. 03 took B explicitly with the existing
  enumeration predicate. 04 instantiated the complete carrier law and
  specialized the enumeration implication at the difference.
* 05–07 stopped on direct transfer from RegSelectedRange to the named
  range in B, including explicit witnesses and grouping the conclusion.
  08–09 instead constructed an injection and proved the two directions
  of membership for the separated image.
* 10–11 stopped on finiteness and `lib_enumerates(N,k,I)` together,
  first for the cut and then for arbitrary I with set members and exact
  range. 12–13 stopped on both named all-row ranges from exact image
  membership, including a separate subset transfer. 14 proves just the
  finite subset by separation. 15 adds the existential selected image.
* 16–17 stopped on one existential packaging `lib_difference`,
  `ec_enumerable` and `reg_has_image`, even after specializing enumeration
  separately. Both tried to derive seed finiteness via RegBetween (153)
  at the endpoint and 213. Only the run 15 suffix is delivered.

**Negative controls against 15.** At line 14, 18 requires seed membership
instead of exclusion. U = {a}, F = ∅ refutes the change. For D = [∅,{a}],
H = U = {a}, 19b requires the graph to have empty domain at line 71
despite k = 1. The initial 19 selector matched twice and aborted before
invocation. At line 145, 20 adds x ∈ ∅ to the image cut, losing a.
With the same D,H but U = ∅, replacing H ⊆ U by U ⊆ U allows a outside
the bound. 21 changed only the header at line 269. 22 also changed
the assumption at 274 and reached the Kernel. The examples are hand
counterexamples. Diagnostics alone establish no counterexamples.

The separate handoff retains exact packages, source maps, manifests,
argv, environment, UTC intervals, exits, raw streams, proof steps and
indexed rows. Run 15 used 5.202 CPU seconds. Raw child CPU counters
for 21 and 22 appear cumulative across their shell batches and are
unsuitable as individual timings. No replay was used for custody checks.
`python3 -B verify.py` checked saved inputs, streams, rows and citations,
and `sha256sum -c RAW_SHA256SUMS` passed 389 files. Shared sources,
processor, TG basis and capture tooling could mask common errors.
Independent audit and owner disposition remain pending.

No rebuild, old standalone run, local-only or official-pin check,
reusable receipt, pilot execution, R generation or P ⇒ R validation.
No change to original definitions, specification pin, Kernel, TCB,
axioms, signatures or HOLD. Issue #39 remains open.
