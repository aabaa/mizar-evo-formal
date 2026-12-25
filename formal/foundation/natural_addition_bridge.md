# Natural addition and concatenation for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison Kernel checked both original statements in a single
[entry](natural_addition_bridge.miz). These are new derivations of historical
targets. The claims are conditional on the comparison processor and its
foundation. This is unsigned ASSURE-06/v1 author evidence over LIB-01/v1
and FOL-01/v1. Independent read-only evidence audit: 617/617 manifest entries matched; final comparison source and exact original statements independently matched.

| Statement | Zero-based row in 38-both | Result |
| --- | ---: | --- |
| [PlanNaturalAddition](natural_addition_bridge.miz#L2279-L2301) | 162 of 187 | Every pair of naturals has exactly one result under [LibNatAddDef](integers.miz#L6-L15). |
| [PlanConcatExistsUnique](natural_addition_bridge.miz#L3231-L3288) | 186 of 187 | Every pair of sequences has exactly one output graph under [LibConcatDef](collections.miz#L57-L66). |

The three formula lines for each match [the open plans](collection_lemmas.miz#L333-L342)
byte for byte after dropping the terminal semicolon. No premise was added.
The earlier addition-only input 23 ends at row 162 of 163 and is exactly
the first 2,301 lines of 38. The original declarations remain open in place.

## Construction

**Right recursion.** [Rows 134–148](natural_addition_bridge.miz#L1169-L1528)
keep a graph D and its length s together with both endpoint rows and the
full transition condition. The empty sequence argument adapts
[examples.miz lines 173–192](examples.miz#L173-L192). Pushing a at zero
gives the sequence of length successor(0) with both endpoint rows at zero.
There is no transition below zero.

Given a sum of a and b with result c, take any successors j of b and d of c.
Open the sum's own D,s. Row 96 gives s = j. Row 110 gives the sequence
obtained by pushing d at s, of length successor(s). At every i in b,
row 142 takes the **same three witnesses** for the old transition.
Both pair codes remain by the membership disjunction of PilotPushDef,
even for the transition into b. At b the witnesses are s,c,d. The old
initial and terminal pairs remain and the new terminal pair is (s,d).
[BridgeRightSuccessor](natural_addition_bridge.miz#L1427-L1479) therefore
proves addition at j with result d. Row 148 constructs d with row 136.
The singleton and pair guards used to open existentials hold by reflexivity.

**Bounded induction.** [Row 150](natural_addition_bridge.miz#L1529-L1649)
takes a set M contained in a successor s of m, excluding zero. Suppose
membership passes from k in M to each j in k with j in m and successor(j,k).
Row 121 makes k natural. Row 125 supplies such a predecessor j in k.
For k in m, transitivity gives j in m. For k = m it follows immediately.
Thus every member of M has a smaller member of M, contradicting the
minimum clause via row 133 unless M is empty. The proof uses this rule
three times, each time separating exceptions inside a supplied successor.

- [Row 152](natural_addition_bridge.miz#L1650-L1747) separates k with
  no c satisfying the actual addition relation. Rows 138 and 148 exclude
  zero and propagate failure backwards. The bound includes m itself.
- [Rows 153–161](natural_addition_bridge.miz#L1748-L2277) compare two
  traces. At an earlier key i with common value v, functionality fixes
  the old value of each link. Successor uniqueness fixes its next key
  and its output at successor(v). The link itself supplies naturalness
  of v. The set of keys with no shared value excludes zero and is closed
  backwards, so every key has a shared value. Functionality gives row
  transfer, then [PlanGraphEquality](natural_addition_bridge.miz#L126-L157)
  gives equality of the entire graphs. Two independently supplied lengths
  coincide by row 96. The last key belongs to that length and functionality
  gives equal results. Row 162 cites 152, 161 and the existential at 147.
- [Row 181](natural_addition_bridge.miz#L2941-L3041) separates unbuilt
  prefixes of the actual right sequence. Its predecessor always lies in
  the domain of that sequence, so totality supplies the next value.

**Concatenation.** [Rows 163–168](natural_addition_bridge.miz#L2304-L2343)
retain the historical offset, coverage, left and right copies, stage and
readiness predicates. A stage at i has a graph U of length c with
`lib_nat_add(n,i,c)`. Every output key is left or a witnessed right
offset. Both copies are equivalences with bounds, including for repeated
payloads. [Row 169](natural_addition_bridge.miz#L2345) takes the left graph
itself at zero with its original length n.

[Rows 170–179](natural_addition_bridge.miz#L2367-L2931) advance to any
successor j of i. Read t at i in the right input. Row 177 constructs
`pilot_push(U,c,t)` and proves [LibAppendDef](collections.miz#L47-L55)
directly. At k in c, strictness gives k distinct from c, so no new pair
at c can change a row at k. Row 175 works with **any** matching append.
Row 146 advances the sum, row 170 extends coverage with offset i at c,
and row 171 identifies the append length. Old positions stay below the
new length. At the last position, uniqueness of addition forces the
offset to equal c and functionality on both sides identifies the row.
No distinctness assumption on values is needed.

[Rows 182–186](natural_addition_bridge.miz#L3043-L3288) use the completed
stage V,c. Take V for the output and c for the existential length. Keep
its coverage for uniqueness. For two arbitrary candidates, row 183
opens each hidden length and uses row 161 to put both graphs on c.
Every stored row transfers through a left key or through the very right
index witnessing coverage. Row 95 then proves graph equality. Coverage
is derived from construction, never assumed of an arbitrary candidate.
The final block cites rows 181, 182, 167, 184, 185, 168 and 185.

## Exact inputs and provenance

The fixed private Formal candidate is `45f2474b99a9a1d241c8aca143507176841d5270`,
tree `cb3c913c89b5fd96dba6e95d36773045ec78e59f`. Its
[finite union comparison](finite_union_full.md) is separately pending audit.
The source [finite_union_full.miz](finite_union_full.miz) has SHA-256
`c834998dcdef9e58bfa32b5e0774f92df8e7d9ad5d471b70cc2005b8e4f319f4`.
For the shared part concatenate its inclusive lines **1–158, 229–699,
1142–1438, 1744–1837, 1846–1851, 1915–1926, 2024–2153** without
separators. These supply graph equality, successor and push, extrema,
predecessor and the general descent lemmas. No union theorem is needed.
All required theorem bodies occur in the entry. No imported theorem
receipt or separate prerequisite verdict is assumed.

| Entry lines | Bytes | SHA-256 |
| --- | ---: | --- |
| Shared 1–1168 | 36,630 | `ac7de9754e8b3e224531c1da7421efb39fa93ddcaec43971c87996dfc39914be` |
| Addition 1169–2301 | 34,995 | `2d7d020dbf0dc54e6a5f5e632750ed92e68de628bb69ed1d910bf06267660cc5` |
| Concatenation 2302–3288 | 31,685 | `27d8653ee6fdeb644fe45b8441b636e440252e097f0b7c28edd099ba343d88b3` |
| 23-addition | 71,625 | `fd354316ca7c040a2c73671316d60085be0ceefe018056724c50f9779f446ea2` |
| 38-both | 103,310 | `a0daba47ffe3b8202b585eca5584633770e6268314fdb8224ab725ce7f0e35be` |

The [#111 addition](../../tests/parsing/subsettrans/addition.md) and
[#117 historical inputs](finite_union.md#historical-source-check) used
processor `555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4`. The recorded
reconstruction at `75eabb3e82071ea7dc03bd5de10cc0480f4df762`, tree
`92d51f38171ec50f2cc36f996dbb29c8fc63a7b0`, remains historical evidence.
The present formulas also match [nat_add 1214–1216](../../tests/parsing/subsettrans/comparison/nat_add.miz#L1214-L1216)
and [pc_concat 925–927](../../tests/parsing/subsettrans/comparison/pc_concat.miz#L925-L927).
The guarded edge pattern follows nat_add. Entry lines 2304–2343 are exactly
pc_concat 150–161 and 210–237, SHA-256
`695c2937cb9ae094c96ff11fe2dd3899427a4d384e9ac8ad55899110337bdff4`.
The other new definitions are private trace, row, descent, bounded
exception and result helpers. No existing definition changed. No historical
completed input, standalone prefix, old suite or #214 support/offset input ran.

## Linked comparison and custody

The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13, 14
and 16. The [predicate notation limitation](README.md#authority-and-reuse)
still applies. The prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
is the supplied comparison for processor
`6a41df21970ca98c7549e5c134069dd03f91e567`, binary SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The binary hash was checked. Its build provenance and toolchain were
not independently verified.

Each new package used the [formal 0.1.0 manifest](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
(Cargo 2021, Mizar 2026), a literal formal-only v4 Cargo.lock and empty
src/lib.rs. The entry was frozen as src/foundation/natural_addition_bridge.miz.
The other three files were complete unchanged copies from formal/ under src/.

| Source | SHA-256 |
| --- | --- |
| [fol/syntax.miz](../fol/syntax.miz) | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| [foundation/integers.miz](integers.miz) | `1d94f66cc2ca6537604e9609abd48bbab7348120cee80d1f35380776863e5980` |
| [foundation/collections.miz](collections.miz) | `c64d28cfa325fd9b3267a5f22f8e39cf5592892285841fcaef4f6cbc25e5a082` |

The author capture used `python3 -B ../evidence/capture.py <input>` from
the checkout, with the exact old and replacement strings as two more
arguments for each control. From each unit root the equivalent command
with inherited CPU 5 affinity was

```sh
imported=<fixed-comparison-binary>
export CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1
export CUDA_VISIBLE_DEVICES='' HIP_VISIBLE_DEVICES='' ROCR_VISIBLE_DEVICES='' NVIDIA_VISIBLE_DEVICES=none
/usr/bin/taskset -c 5 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.natural_addition_bridge indexed
```

No build, installation or network access. All 43 distinct inputs loaded
once on 2026-12-25 UTC. All 20 exits 0 reported Kernel schema 1, basis
`e19dce4eaaedd99d18b5efe76083fbf1f8eb4df2d8eec96281d5c2e0afa24335`,
zero release registration views, complete indexed rows and empty stderr.
01 and 06 reported `subset.source.unsupported_or_inconsistent` before
collection. The other 21 exits 1 reported `kernel.theorem.unproved`
after collection. No failed input reported a Kernel success, release
result, indexed rows or failing leaf. Item counts alone carry no credit.

| Input | UTC start | UTC end | Wall s | Collected | Exit |
| --- | --- | --- | ---: | ---: | ---: |
| 01-zero | 23:24:24.121 | 23:24:25.296 | 1.175 | — | 1 |
| 02-zero | 23:24:36.815 | 23:24:38.249 | 1.434 | 139 | 0 |
| 03-splice | 23:25:08.009 | 23:25:09.283 | 1.274 | 144 | 1 |
| 04-include | 23:25:17.004 | 23:25:18.219 | 1.215 | 143 | 1 |
| 05-pairs | 23:25:33.578 | 23:25:34.801 | 1.222 | 143 | 1 |
| 06-retain | 23:25:50.062 | 23:25:51.244 | 1.182 | — | 1 |
| 07-retain | 23:25:55.472 | 23:25:56.921 | 1.448 | 143 | 0 |
| 08-extend | 23:26:19.718 | 23:26:21.026 | 1.308 | 144 | 1 |
| 09-extend | 23:26:36.185 | 23:26:37.685 | 1.500 | 144 | 0 |
| 10-grow | 23:27:02.390 | 23:27:03.972 | 1.582 | 149 | 0 |
| 11-induction | 23:27:28.826 | 23:27:30.287 | 1.462 | 151 | 1 |
| 12-induction | 23:27:37.642 | 23:27:39.311 | 1.669 | 151 | 0 |
| 13-total | 23:27:59.936 | 23:28:01.683 | 1.748 | 153 | 0 |
| 14-read | 23:28:22.754 | 23:28:24.307 | 1.553 | 154 | 1 |
| 15-read | 23:28:31.929 | 23:28:33.735 | 1.806 | 154 | 0 |
| 16-together | 23:28:57.482 | 23:28:59.120 | 1.638 | 157 | 1 |
| 17-together | 23:29:07.466 | 23:29:09.358 | 1.892 | 157 | 0 |
| 18-agree | 23:29:34.402 | 23:29:36.348 | 1.946 | 159 | 0 |
| 19-graphs | 23:30:04.603 | 23:30:06.403 | 1.800 | 161 | 1 |
| 20-graph | 23:30:09.955 | 23:30:11.727 | 1.772 | 160 | 1 |
| 21-graph | 23:30:18.170 | 23:30:19.903 | 1.733 | 160 | 1 |
| 22-graph | 23:30:36.391 | 23:30:38.417 | 2.025 | 160 | 0 |
| 23-addition | 23:31:00.533 | 23:31:02.732 | 2.199 | 163 | 0 |
| 24-cover | 23:31:43.469 | 23:31:45.852 | 2.383 | 173 | 0 |
| 25-last | 23:32:08.866 | 23:32:11.416 | 2.550 | 176 | 0 |
| 26-stage | 23:32:47.558 | 23:32:49.815 | 2.257 | 177 | 1 |
| 27-stage | 23:33:02.262 | 23:33:04.576 | 2.314 | 177 | 1 |
| 28-stage | 23:33:29.654 | 23:33:32.270 | 2.615 | 177 | 0 |
| 29-append | 23:34:02.077 | 23:34:04.446 | 2.369 | 180 | 1 |
| 30-append | 23:34:07.601 | 23:34:09.868 | 2.267 | 179 | 1 |
| 31-append | 23:34:18.635 | 23:34:20.934 | 2.299 | 180 | 1 |
| 32-concrete | 23:34:40.999 | 23:34:43.238 | 2.239 | 178 | 1 |
| 33-concrete | 23:34:46.788 | 23:34:49.275 | 2.487 | 177 | 0 |
| 34-row | 23:34:58.546 | 23:35:01.150 | 2.604 | 179 | 0 |
| 35-construct | 23:35:38.793 | 23:35:41.601 | 2.808 | 182 | 0 |
| 36-realize | 23:36:05.170 | 23:36:07.950 | 2.780 | 184 | 0 |
| 37-concat-unique | 23:36:31.722 | 23:36:34.626 | 2.904 | 185 | 0 |
| 38-both | 23:36:53.465 | 23:36:56.412 | 2.947 | 187 | 0 |
| 39-wrong-base | 23:37:07.924 | 23:37:10.517 | 2.594 | 187 | 1 |
| 40-old-key | 23:37:10.618 | 23:37:13.226 | 2.608 | 187 | 1 |
| 41-last-row | 23:37:13.328 | 23:37:15.948 | 2.620 | 187 | 1 |
| 42-wrong-graph | 23:37:16.051 | 23:37:18.662 | 2.611 | 187 | 1 |
| 43-no-cover | 23:37:18.762 | 23:37:21.341 | 2.580 | 187 | 1 |

### Changes between inputs

These describe edits and isolation checks. The diagnostics do not
identify the exact cause of a refusal.

- 01–02 made the successor witness explicit. 03–05 isolated the
  general graph-inclusion lemma and split the membership transfers.
  That generalization was abandoned. 06–07 used the concrete push and
  replaced the quantified assumption with the actual trace. 08–09
  specialized retention at a fixed key and projected the old sequence.
- 11–12 specialized backward closure at k before j. 14–15 separated
  the two successor facts and the stored row. 16–17 projected the
  inputs for each read. 19–20 isolated graph equality. 21 projected
  each graph and the stored value. 22 moved the key into the theorem
  header to specialize agreement directly.
- 24–31 included the parent's additional append theorem slices 159–228
  and 700–813. 26–28 separated retention, the last offset equality and
  the last row, then folded both copy predicates before the stage.
  29–30 isolated extraction from PlanAppendExistsUnique. 31 kept the
  universal statement and grouped uniqueness. Extraction still failed.
  32 removed the extra slices and supplied the concrete push. 33 isolated
  that successful construction. 34 grouped the source row for the
  application of the last-row law. 35–38 completed the proof.
- 39–43 each changed one line of 38. At 1263 take the empty graph
  for the one-row trace. At 1322 use i as its own successor. At 1378
  use c as its own successor. At 3262 take R instead of V, which loses
  the right row for empty R and singleton T. At 3167 drop the coverage
  fact from the justification. This last control tests proof dependency.
  A refusal alone does not establish falsity.

The unsigned handoff in `../evidence/author/<input>/` retains each
seven-file unit, command and environment overrides, UTC times, CPU and
wall observations, exits, before/after manifests and raw stdout and stderr.
`python3 -B ../evidence/check.py` checked the stored bytes, statements,
rows and streams and produced `index.tsv` with per-input SHA-256 values.
All before and after manifests matched. The archive
The retained author evidence archive `f39-bridge-author.tar.gz` includes those directories, scripts
and index. Its SHA-256 is
`dc545fbee4a7d038e1d953115b9f2399ecdaa123c034f2535674644bb90c0fa4`.
The stdout hashes for 23 and 38 respectively are
`c4fdeae1938d66d516dfe5819817c50e5c42ce6b5ffe2ce3607ee2c1d67f0199`
and `04402c1cb5897ec52c13c624342c6d1c4944477e5e91109a2952cd7eca405d47`.

## Remaining scope

No mathematical subgoal of these two statements remains in the linked
comparison entry. General link transfer under arbitrary graph inclusion
and extraction via the quantified append theorem remain unchecked
alternatives. The shared probe, fixture snapshot, sources and capture
logic can mask common errors. The [independent audit](../../CONTRIBUTING.md#independent-audits)
of this candidate and the parent's audit remain separate.

No local-only or official-pin check, reusable receipt, official proof
integration, MML correspondence, arithmetic functor admission, pilot
execution, R generation or P ⇒ R validation. No change to Kernel, TCB,
axioms, pin, HOLD/NO-RETEST, qualification or #188 signature. #39 remains open.
