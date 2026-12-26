# Inclusion and fresh facts along a finite registration trace

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · LIB-01/v1

**Run 33 checked 24 new proofs and 20 private definitions** in the
[comparison fragment](registration_growth.miz), rows 136–179 of 180
(zero-based). They give inclusion at all ordered reads, a finite sequence
of fresh values, uniqueness of each value's transition index, and an
explicit obstruction to leastness. These are linked comparison results
under the comparison Kernel and its TG basis. **No original theorem closes.**

## Statements and connection to the originals

Write D[i] = B for [fol_value(D,i,B)](../fol/syntax.miz#L210-L235),
0 for fol_zero, i < r for i in r and ⊆ for the [object-level
fol_subset](../fol/syntax.miz#L173-L208). Each variable below ranges over
sets unless marked object. Successor always means fol_successor.

* [Chain(D,k,s)](registration_growth.miz#L354-L371) means successor(k,s),
  fol_sequence(D,s), and for every i in k there are j,B,C with
  successor(i,j), D[i] = B, D[j] = C and B ⊆ C. These four clauses define
  reg_rise. [StrictChain](registration_growth.miz#L998-L1011) adds B ≠ C
  and fol_set_members(C) to **that same witness** at each i. Neither
  predicate assumes a state at an unbounded index.
* [New(D,i,a)](registration_growth.miz#L680-L691) means there exist j,F,H
  with successor(i,j), D[i] = F, D[j] = H, a in H and a outside F. This
  is the exact inner existential of [TypGrowthDef](registrations.miz#L260-L269).
  No preferred representative is specified.
* [Hits(D,s,x)](registration_growth.miz#L293-L353) consists of positions
  j in s where every read B at j contains object x. RegHitAt gives the
  equivalence with x in B at any actual read of a sequence, using
  PlanGraphLookup and functionality. The analogous
  [Inside(D,s,K)](registration_growth.miz#L1479-L1532) tests B ⊆ K.

The principal statements below expand private predicates. The linked
source gives the literal headers and proof bodies, including the
intermediate laws.

| Rows | Checked implication |
| --- | --- |
| [137, 142–143](registration_growth.miz#L4-L52) · [least gap](registration_growth.miz#L117-L291) | For successor(k,s), i in T, r in s, i < r and r outside T, there are j in k and h in s with successor(j,h), j in T and h outside T. |
| [139](registration_growth.miz#L54-L115) | A ⊆ B, A ≠ B and fol_set_members(B) imply there exists a set a in B outside A. |
| [145, 149–152](registration_growth.miz#L301-L588) | Under Chain, D[i] = A, D[r] = B and i < r or i = r (the order disjunction is required) imply A ⊆ B. In particular every object at i persists at all later keys. |
| [153](registration_growth.miz#L590-L677) | Under Chain, z = 0, D[z] = F, D[k] = H and D[r] = B imply F ⊆ B ⊆ H. Taking r = k and B = H gives seed inclusion at the endpoint. |
| [157, 165](registration_growth.miz#L693-L742) · [edge extraction](registration_growth.miz#L1013-L1048) | Each strict rise at i supplies some a with New(D,i,a). Existence of a strict rise implies existence of a rise and availability of such an a. |
| [160–162](registration_growth.miz#L744-L996) | For a sequence of length s, New(D,i,a) implies i in s outside Hits(D,s,a), with a successor in s in Hits. Under Chain, every r in s with i < r is in Hits. New(D,i,a) and New(D,r,a) under Chain imply i = r. |
| [168–172](registration_growth.miz#L1050-L1362) | StrictChain and D[0] = F imply there exists N with fol_sequence(N,k) and for all i,a, if i in k and N[i] = a then New(D,i,a). |
| [173](registration_growth.miz#L1364-L1477) | Chain, D[0] = F, D[k] = H, i in k and New(D,i,a) imply a in H and a outside F. |
| [175–179](registration_growth.miz#L1481-L1756) | Chain, D[0] = F, D[k] = H, F ⊆ K and H ⊈ K imply there exist i in k and j,B,C with successor(i,j), D[i] = B, D[j] = C, B ⊆ C, B ⊆ K and C ⊈ K. |

### Argument

For fixed i and T, separate the keys in s strictly after i missing from T.
A missing r makes this set nonempty. PlanUnionFirst (123) supplies a
minimum h. Since i in h, h is nonzero. PlanNaturalMember (112) and
PlanNaturalPredecessor (116) supply j in h with successor(j,h).
PlanUnionEarlier (117) puts j in k and s outside the gaps. Either j = i
or i in j. In both cases j belongs to T. This uses the minimum and
predecessor parts of the union proof directly. PlanUnionNoDescent (124)
is included in the checked slice but is unused by the final new proofs.

For T = Hits, the adjacent subset at j and successor uniqueness rule out
that exit. RegAllPrefixInclusion quantifies over **objects**, so no
set-members hypothesis is needed here. For strict gain, absence of a new
set would put every set in B into A. FolSetMembersDef on B lifts this
to all objects, forcing equality. For persistence of a fresh a, transitivity
and strictness rule out a later key preceding the successor at which a
entered. Trichotomy then gives RegFreshUniqueIndex, even for two
independently supplied witnesses. A single transition can add many facts.

For selection, start with the empty graph at zero. At length n, choose
one of the proved fresh values and use the checked finite-list extension
RegPushAtSuccessor (125) and PilotPush (101). The exact append equivalence
retains every old row and functionality fixes the new value. Apply the
least-gap argument to the set of lengths admitting such a listing, with
r = k. When k = 0 the empty graph suffices. The proof constructs a
single sequence, with no assumed choice function, injectivity or bound.

For T = Inside, an endpoint outside a proposed upper bound forces an
exit. RegEscapeRows recovers the two actual states with the same successor.
Inflation alone cannot establish leastness. For example ∅ then {∅}
escapes K = ∅. To use the obstruction for [TypClosureLeast and
TypClosureUnique](type_registration_lemmas.miz#L81-L88), one would still
have to show that a typed step from a subset of a fixed point stays
inside it, then apply leastness in both directions and extensionality.

### What remains open

[TypTraceDef](registrations.miz#L217-L227) supplies the length, seed and
adjacent reads, strictness, typed step and conflict guard. Deriving the
subset and post-state set-member clauses from the typed predicates
remains open here. There is no typed trace declaration in the comparison.
The original [TypConflictDef](registrations.miz#L172-L176) and TypGrowthDef
are present verbatim. Their presence gives no theorem credit.

**Informal composition only.** Extract a rise at every strict edge by row
165. For the N of row 172, graph lookup puts every stored key in k, so
row 162 would give the unguarded injectivity clause of TypGrowthDef.
Row 173 bounds the selected values by H minus F. The combined proof
attempts 29–30 failed. No checked theorem here asserts typ_growth or
transfers the range to the typed universe U. [TypStrictGrowthBound](type_registration_lemmas.miz#L68-L74),
typed monotonicity, closure, termination, conflicts, uniqueness and
meaning remain open. No standalone injection bound or #220 conjunct
is invoked. No typed import, supplied-type or obligation retry.

## Portable assembly

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [language pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See Chapters 9, 10,
13, 14, 16 and [§17.7](types-registration.md#authority-and-selected-fragment)
and the [L2 limitation](../foundation/README.md#authority-and-reuse).

Use these immutable Formal sources as U and C. They belong to separate
candidate histories and need not exist in the base checkout.

* [U, finite_union_full.miz](https://github.com/aabaa/mizar-evo-formal/blob/45f2474b99a9a1d241c8aca143507176841d5270/formal/foundation/finite_union_full.miz),
  SHA-256 `c834998dcdef9e58bfa32b5e0774f92df8e7d9ad5d471b70cc2005b8e4f319f4`.
  The first 1,141 lines match the retained finite adjoin run 02.
* [C, registration_conjunction.miz](https://github.com/aabaa/mizar-evo-formal/blob/ceb91ea04f7eea7857e820defd8742b2d4fe1086/formal/source/registration_conjunction.miz),
  SHA-256 `df26d0d0b78c8d0d76631cd9c6e9b50b89802054d48c6ad4e24b52faf80b24b7`.
  This is the suffix of [#228](https://github.com/aabaa/mizar-evo-formal/pull/228)
  run 08. All selected U slices also occur in that linked entry.

With U and C set to the two file names, B the base checkout, G this
fragment's file name and P a fresh package directory, the following
reconstructs the seven files. Concatenation includes each line's LF and
adds no separators. Run 33 uses the whole fragment at entry bytes
[29410,81535), lines 965–2720.

```sh
mkdir -p "$P/src/fol" "$P/src/foundation"
cp "$B/formal/fol/syntax.miz" "$P/src/fol/"
cp "$B/formal/foundation/integers.miz" "$B/formal/foundation/collections.miz" "$P/src/foundation/"
sed -n '147,152p' "$B/tests/parsing/subsettrans/proof-checks.sh" > "$P/Cargo.toml"
: > "$P/src/lib.rs"
cat > "$P/Cargo.lock" <<'LOCK'
# This file is automatically @generated by Cargo.
# It is not intended for manual editing.
version = 4

[[package]]
name = "formal"
version = "0.1.0"
LOCK
{
  sed -n '1,4p;15,21p;229,256p;261,272p;275,280p;287,292p;486,699p;1142,1438p;1746,1837p;1846,1851p;1915,1926p;2024,2153p' "$U"
  sed -n '209,252p' "$C"
  sed -n '115,189p' "$B/formal/foundation/collection_lemmas.miz"
  sed -n '16,25p;31,35p' "$B/formal/source/types.miz"
  sed -n '172,177p;260,269p' "$B/formal/source/registrations.miz"
  cat "$G"
} > "$P/src/foundation/registration_growth.miz"
```

The [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
used the [comparison processor](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
at `6a41df21970ca98c7549e5c134069dd03f91e567` per its retained revision
file. Prebuilt binary SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`,
probe source `6d445a1e8948c7bc19bbd77ea452c506b39fcbe40bfbee62e7f144c6d9f8342f`.
Every comparison used the following argv in the fresh package root,
with stdin from /dev/null, only HOME and PATH inherited, the environment
shown below and separate raw output streams. No build ran.

```sh
export CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1
export CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= GPU_DEVICE_ORDINAL=
export NVIDIA_VISIBLE_DEVICES=none
/usr/bin/taskset -c 7 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.registration_growth indexed
```

## Author evidence

All 37 distinct inputs loaded and collected. The 19 successful runs
each returned Kernel schema 1, complete indexed rows, zero release
registration views and empty stderr. All exits 1 gave
`kernel.theorem.unproved` without a failing leaf, indexed rows or release
result. Counts overlap across successive inputs. UTC on 2026-12-26.

| Input | Start | Wall s | Collected | Exit |
| --- | --- | ---: | ---: | ---: |
| 01-gap | 04:23:44.377 | 1.251 | 137 | 0 |
| 02-descent | 04:24:06.365 | 1.119 | 138 | 1 |
| 03-projections | 04:24:20.535 | 1.184 | 138 | 1 |
| 04-gain | 04:24:45.055 | 1.315 | 138 | 0 |
| 05-conflict | 04:25:04.044 | 1.111 | 141 | 1 |
| 06-clash | 04:25:14.877 | 1.177 | 142 | 1 |
| 07-edge | 04:25:59.139 | 1.412 | 142 | 0 |
| 08-minimum | 04:26:23.129 | 1.243 | 144 | 1 |
| 09-first | 04:26:38.258 | 1.391 | 144 | 0 |
| 10-forward | 04:27:04.615 | 1.248 | 148 | 1 |
| 11-total | 04:27:22.009 | 1.260 | 148 | 1 |
| 12-hits | 04:28:01.057 | 1.229 | 146 | 1 |
| 13-read | 04:28:14.786 | 1.439 | 146 | 0 |
| 14-adjacent | 04:28:40.354 | 1.507 | 150 | 0 |
| 15-later | 04:28:59.030 | 1.572 | 151 | 0 |
| 16-inclusion | 04:29:20.485 | 1.605 | 153 | 0 |
| 17-endpoint | 04:29:51.825 | 1.494 | 155 | 1 |
| 18-end | 04:30:05.446 | 1.534 | 156 | 1 |
| 19-between | 04:30:26.999 | 1.438 | 154 | 1 |
| 20-zero | 04:30:54.054 | 1.680 | 154 | 0 |
| 21-fresh | 04:31:13.310 | 1.723 | 158 | 0 |
| 22-boundary | 04:31:36.383 | 1.870 | 161 | 0 |
| 23-persist | 04:31:58.987 | 1.666 | 162 | 1 |
| 24-successor | 04:32:08.603 | 1.891 | 162 | 0 |
| 25-distinct | 04:32:26.518 | 1.897 | 163 | 0 |
| 26-append | 04:33:03.834 | 2.085 | 169 | 0 |
| 27-list | 04:33:30.350 | 2.169 | 172 | 0 |
| 28-selection | 04:33:56.133 | 2.198 | 173 | 0 |
| 29-growth | 04:34:24.524 | 2.016 | 176 | 1 |
| 30-rows | 04:34:50.256 | 2.033 | 176 | 1 |
| 31-range | 04:35:28.173 | 2.398 | 174 | 0 |
| 32-exit | 04:36:04.607 | 2.457 | 177 | 0 |
| 33-obstruction | 04:36:41.042 | 2.544 | 180 | 0 |
| 34-reverse | 04:37:08.614 | 2.197 | 180 | 1 |
| 35-old | 04:37:10.941 | 2.251 | 180 | 1 |
| 36-extra | 04:37:13.321 | 2.244 | 180 | 1 |
| 37-gain | 04:37:15.695 | 2.250 | 180 | 1 |

* 02–03 stopped on general descent after separating the projections.
  05–06 stopped on persistence of typ_conflict after grouping the two
  signed memberships. The delivered argument instead extracts a concrete
  least missing edge (07–09), grouping the two minimum guards in 09.
* 10–11 stopped on direct subset propagation even after isolating
  totality. 12–13 changed the object occurrence test from an existential
  read to the universal read law at a domain key.
* 17–18 stopped on a combined seed and existential endpoint proof,
  including a named conclusion in 18. The separate two-sided bound
  for actual reads (19–20) binds z = 0 and orders the variables z,r,k.
  23–24 isolate the successor existential and give the backward
  membership assumption explicitly.
* 29–30 stopped on the three-proof group for the strict chain, all stored
  keys and typ_growth. Projecting the length and reads and retaining the
  named freshness predicate until the last step did not settle the group.
  The diagnostic does not identify which proof failed. Runs 31–33 start
  from the successful selection input and address range and leastness.
* 34–37 are single-line negative controls against 33, with proofs unchanged.
  Reverse the inclusion at line 528, require a in F at 1368, select at
  length s at 1255, or reverse the difference at 63. For the sequence
  [∅,{∅}] the later state is larger, its sole new fact is absent from
  the seed, and there is no transition beyond the endpoint. The same
  two states refute the reversed difference. These counterexamples
  follow mathematically from the definitions. A refusal alone proves none.

| Run 33 record | SHA-256 |
| --- | --- |
| Dependency prefix | `1d69465c2229ff1e332a5ea949ec53cef4d39c5bd98dc90e1818b747628b3b9a` |
| Fragment | `60d03f8da225ebe494b9c7af4203a0709df9eacfeade29a5239287ff5c3b960b` |
| Combined entry | `8e589bed9b9e1202984524a4f49b8bcb15db6098150b6be905f4d599282a695c` |
| Concatenated theorem headers | `348bf704c8904beee1d0140d311d837346e2ae53c41d4332adee568bf3d949f2` |
| Before and after manifests | `f2a712c348af4f73dd24d1700887b7e8d08d45b9e129e3337c656c719cdfb43a` |
| Stdout | `1b14a6e00fea6e1da7259329d30742c65f39a4f293d0a8a59e8891e0df3cea99` |

The separate author handoff retains each package, suffix, source spans,
statement bytes, manifests, argv, environment, UTC times, resource use,
exit and both streams under `author/<input>/`. In that handoff
`python3 -B verify.py` checked the saved runs without replay and
`sha256sum -c SHA256SUMS` checks custody. Before and after hashes matched.
The fixture identity is unauthenticated. Shared sources, collector,
Kernel and capture tooling could hide common errors. Independent audit
and official acceptance are pending.

No local-only or official-pin check, reusable receipt, registration
admission, pilot execution, R generation or P ⇒ R validation. No change to
original claims, definitions, imports, pin, Kernel, TCB, axioms, signatures
or HOLD. Issue #39 stays open.
