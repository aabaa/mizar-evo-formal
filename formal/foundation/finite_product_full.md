# General finite product for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison Kernel checked the **full original
[PlanFiniteProduct](collection_lemmas.miz#L412-L414)** at zero-based row
325 of 326, with release registration views 0. The [proof](finite_product_full.miz#L453-L504)
uses only the original two finiteness premises. Its statement matches the
original bytes from `theorem` through the last parenthesis, SHA-256
`51e527ea1bc5abe34c93c47cc6e62e8d77c606131371ed819a20f62af8754da2`.

```mizar
theorem PlanFiniteProduct:
  for A, B being set st fol_finite(A) & fol_finite(B) holds ex C being set st fol_finite(C) &
    (for z being set holds (z in C iff ex a, b being set st a in A & b in B & z = fol_pair(a, b)))
```

This is an unsigned ASSURE-06/v1 author proof over LIB-01/v1 and FOL-01/v1
in the assembled entry below. The new file is its final fragment. The
original open declaration remains in place. Integration, the independent
parent audit and the rest of #39 remain open.

## How the proof closes

Row numbers here refer to the final sequence. The [#218 results](finite_product_general.md)
retain their original scope. Nine new helper proofs precede the final theorem.

- [Rows 315–317](finite_product_full.miz#L7-L126). For finite X and Y,
  PlanFiniteUnion (156) supplies U satisfying [LibUnionDef](collections.miz#L120-L125)
  (88). An arbitrary split C has the very same members as U for **every
  object**, hence C = U and C is finite. The singleton guard on U is
  reflexive. Thus finite B supplies prod_basis(B). For every carrier
  with an enumeration at successor length k, open its actual witness E
  and apply PlanProductEnumeratedSuccessor (194) to the hypothesis at
  the predecessor j. This gives the whole length step.
- [Rows 318–319](finite_product_full.miz#L129-L235). At length zero,
  [LibEnumeratesDef](collections.miz#L68-L76) supplies the sequence and image.
  The original E and zero witness [FolFiniteDef](../fol/syntax.miz#L237-L244).
  No set in A could have a position in zero. Every object in A has a set
  representative, so A = zero. The grid on zero has no left coordinate.
  Transfer finiteness along this equality to obtain prod_length(zero,B)
  for arbitrary B.
- [Rows 320–323](finite_product_full.miz#L238-L415). The only new definition,
  private ProdBadDef, separates failures of prod_length(k,B) inside s
  with a set witness for the object. Each failure in natural s is natural
  and nonzero, hence has j in k with fol_successor(j,k) by
  PlanNaturalPredecessor (133). Transitivity keeps j in s. The length
  step forces j to fail too. For s = pilot_succ(n), PlanUnionNoDescent
  (151) rules out a nonempty such subset by its least member. As n is
  itself in s, prod_length(n,B) holds for every natural n and finite B.
- [Row 324](finite_product_full.miz#L417-L449) discharges grid finiteness
  for every enumerated A and finite B. This is the partial result reached
  in run 09. A finite listing can repeat values, so this alone would leave
  an obligation.
- [Row 325](finite_product_full.miz#L453-L504) cites
  [EcEnumerationExists](../../checker/rup_transition.miz#L10457-L10503)
  at 314. Its proof and prerequisites are present, through
  EcEnumerateNatural (312). It obtains a duplicate-free enumeration
  from finiteness alone. E in ec_only(E) and n in ec_bits(E,n) follow by
  reflexivity. The last block cites 324 and PlanProductGrid (176), then
  takes lib_grid(A,B) (159). This supplies both finiteness and the exact
  equivalence for each set z with the original ordered pair.

For example, a listing [a,a] can witness finiteness of {a} but cannot
serve directly as its enumeration. The witness for {a} times {b} has
exactly the pair (a,b). If either coordinate set is empty there is no
pair. These are consequences of the definitions, with no extra test runs.

## Exact source assembly

Formal parent `c3882e7fd066e39a2b55cfa933e445d3f4ef00d4`, tree
`c452ddd54d8883d59a5b2e31b4be0f8aa6d5889d`. The
[specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13, 14
and 16, with the [predicate notation limitation](README.md#authority-and-reuse).
No existing public definition or Formal import changed.

Use the unsigned handoff directory `evidence/` beside the isolated repo.
It includes U as `sources/finite_union_full.miz` from the prior 24-union
entry and G as `sources/instances.miz` from #218. Their prior evidence
roots under `/home/nakasho/` are `dot-f39-finite-union-full.cMyriZGm`
and `dot-f39-product-general.QAxAwZvh`, respectively. Both prior SHA
manifests passed. Their seven-file packages, before/after records,
invocations, streams and indexed successes match (156/157 and 129/130).
G was also reconstructed from the [six original slices](finite_product_general.md#exact-comparison-assemblies)
with the #218 fragment SHA-256
`e15558019422cf3ed1ae8feab9361e8ddaafae8c5b22a0b692f5d94dd94ab2c6`.
G SHA-256 is `ae41a49b7815ddd0d0789b7e7cc15c9ac6052b86814a7a0e3fb48df846bda8db`.
The #207 right and #211 01 packages and logs also match the P and A
sources (79/80 and 65/66). #207 records its original temporary cwd
and an abbreviated after-record with unchanged package and tool hashes.

Concatenate these inclusive line ranges, keeping each LF and adding no
separator. Offsets in the handoff are zero-based, end exclusive.

| Source | Entry lines | SHA-256 of included bytes |
| --- | --- | --- |
| U 1–2326 | 1–2326 | `c834998dcdef9e58bfa32b5e0774f92df8e7d9ad5d471b70cc2005b8e4f319f4` |
| G 4–1180 | 2327–3503 | `baacf0cb429b28bf656e5692e28dfe318147f6d0b649ee80b5bc41a8094285e8` |
| G 1186–1534 | 3504–3852 | `b65d6e283aecd83cbdbe512d06526e7e63668ceeab047523168f470b4d249774` |
| #174 blocks below | 3853–7007 | `bdce75de1be770a6dc02cfc150dcf71ca6d6c800d6f2617f70946b9fb290f20b` |
| finite_product_full.miz 1–504 | 7008–7511 | `478710b0dc9f702f827a90efe0ddd6dfee4240435a2a2ebca42b0749fb24b0ba` |

G 1–3 repeats the header and imports already covered by U. The sole
duplicate declaration, ProdAdjoinDef at G 1181–1185, matches U 815–819
byte for byte, SHA-256
`48a9392ecf078665db2b16e2cb1f1ee75827d1a1b2c8e19d8cf50eaca95f0511`.
All proof blocks of U and G remain intact.

For [#174](https://github.com/aabaa/mizar-evo-formal/pull/174), the following
120 whole blocks at the fixed Formal parent each match the bytes at
merge `16c7052842720861ab9cdfeac1e8bb76d12b6ae8`. Line numbers are
for the fixed parent. Only the selected mathematical declarations and
proofs enter the scratch module. No imported theorem receipt is used.

- `tracer/values.miz` 8–12, 53–58, 60–63
- `checker/rup_append.miz` 7–12, 15–19, 21–25, 27–66
- `checker/rup_sequence.miz` 8–13, 15–19, 21–102, 104–108, 110–139, 141–144,
  146–150, 190–194, 196–200, 202–285, 294–297, 299–345, 347–361
- `checker/rup_successor.miz` 10–14, 16–20, 24–28, 30–34, 36–40, 42–46, 49–107,
  109–113, 115–119, 121–139, 141–169, 171–192, 196–317, 319–358, 360–364,
  366–399, 401–405, 407–437, 439–470, 474–477, 479–496, 498–544, 649–653,
  655–675
- `checker/rup_transition.miz` 549–566, 757–819, 821–841, 1237–1241, 1392–1396,
  1398–1399, 1401–1417, 1419–1491, 1493–1497, 1501–1627, 1919–1947, 3409–3413,
  3432–3462, 3645–3649, 3651–3655, 4231–4235, 4237–4242, 4244–4266, 4268–4281,
  4283–4320, 4322–4342, 4344–4391, 4393–4441, 4443–4517, 4644–4649, 4651–4652,
  4654–4671, 4673–4694, 4698–4702, 4704–4708, 4710–4775, 4777–4853, 4999–5003,
  6552–6554, 6556–6570, 7016–7020, 7022–7024, 7026–7030, 7034–7121, 7446–7450,
  7690–7694, 7696–7722, 7725–7750, 7753–7804, 7806–7850, 7854–7933, 7937–7986,
  7990–8033, 8038–8043, 8045–8064, 8066–8085, 8087–8140, 8143–8186, 8193–8197,
  8199–8203, 8275–8280, 8282–8294, 8296–8300, 8302–8348, 8351–8421, 8426–8534,
  8536–8540, 8544–8594, 8598–8601, 8603–8608, 8610–8615, 8617–8637, 8640–8671,
  8673–8705, 8709–8796, 8800–8863, 8865–8928, 8932–8966, 8970–9008, 10451–10455,
  10457–10503

The final entry is 232,965 bytes, SHA-256
`471a8730e8146439c9d5291bf9f10fbea0bb9495a9144fede7c553f739afb88f`.
The complete 124-slice map is in `assembly.tsv`, SHA-256
`e693ea1c12e867e8bac36c4067d629ff2743f09f376db1c6ee30ec31011bf96a`.
Runs 01–09 concatenate the same U and G slices and their individual
`suffix.miz`, omitting the #174 blocks.

## Linked comparison and limits

The prebuilt [probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
used comparison processor `6a41df21970ca98c7549e5c134069dd03f91e567`.
The prebuilt binary SHA-256 is
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The tool record lists rustc 1.99.1 (58cf8f9c3). The shared binary, probe,
fixture snapshot and capture code could mask common errors. No build,
previous standalone check, #218 retry or new control was run.

Each fresh formal 0.1.0 package used the prior Cargo.toml (2021,
Mizar 2026), formal-only v4 lock and empty src/lib.rs. The full
formal/fol/syntax.miz and formal/foundation/{integers,collections}.miz
matched both old packages and the fixed Git blobs. Copy to src/ with
paths below formal/ preserved. The assembled entry goes to
`src/foundation/finite_product_full.miz`. From each package root,
with HOME and PATH preserved, offline Cargo, one Cargo job, one Rayon
and OpenMP thread, GPUs hidden, stdin from /dev/null and CPU 4 fixed,
the command was

```sh
imported=/data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported
/usr/bin/taskset -c 4 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.finite_product_full indexed
```

UTC on 2026-12-25. Every entry loaded. Each successful run had Kernel
schema 1, zero release registration views, complete indexed output and
empty stderr. Neither failed run emitted a successful Kernel or release
result.

| Input | Start UTC | Wall s | Collected | Exit |
| --- | --- | ---: | ---: | ---: |
| 01-split | 23:25:11.510 | 2.983 | — | 1 |
| 02-split | 23:25:25.709 | 3.381 | 196 | 0 |
| 03-step | 23:25:42.467 | 3.451 | 198 | 0 |
| 04-carrier | 23:25:57.995 | 3.460 | 199 | 0 |
| 05-zero | 23:26:14.738 | 3.135 | 200 | 1 |
| 06-zero | 23:26:42.689 | 3.606 | 200 | 0 |
| 07-bad | 23:27:08.744 | 3.610 | 203 | 0 |
| 08-lengths | 23:27:28.219 | 3.718 | 204 | 0 |
| 09-enumerated | 23:27:40.952 | 3.702 | 205 | 0 |
| 10-product | 23:28:05.003 | 7.673 | 326 | 0 |

01 stopped at `subset.source.unsupported_or_inconsistent`. Its block
lacked the explicit witness required by the [comparison intake profile](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3570-L3577).
02 supplied C as representative for extensionality. 05 reported
`kernel.theorem.unproved` without identifying the leaf. 06 reversed
the grid equality and instantiated an explicit finiteness transfer.
Both stages succeeded on their first correction. The nine historical
#218 failures and their stops remain separate.

The handoff preserves each `author/<input>/` package, suffix, inputs,
start, invocation, after-record, result and both raw streams. The final
inputs.json SHA-256 is
`9734abce3d1e0e9584a7f20f307742f287499704818d733adbc79cde2a11c84e`
and stdout SHA-256 is
`0be9befea4e5abe6aa531c838c3b6f61d20ab7564a5a8707543821569137e01f`.
From the evidence directory, `python3 -B verify.py` checked the raw
captures, statement bytes, assembled slices, cited rows and grid witness.
All before and after hashes matched. `sha256sum -c SHA256SUMS` checks the
handoff files.

No local-only or official-pin check, pilot execution, R generation or
P ⇒ R validation. The proof is relative to the comparison Kernel and
its foundation. No consistency or production correctness claim follows.
The pin, Kernel, TCB, axioms, qualification, authority, #188 signature
and HOLD are unchanged.
