# Token positions and original byte slices

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-01/v1.1 · TR-02/P0 · FOL-01/v1 · LIB-01/v1

**Every code token in a structural input has exactly one position in
each ordered inventory.** For token ID t, span s, bytes C and inventory
U, the witness is a set j such that

    fol_value(U, j, t) &
    (for k being set st fol_value(U, k, t) holds k = j)

The premises are the input condition, the inventory condition and the
read of Code at t with s and C. No position, length, key bound, distinct
spelling or AST anchor is supplied. This covers colons and semicolons.
Different inventories could still have different positions for t as
far as this proof establishes.

## Checked statements and argument

[Run 27](token_partition.miz) checked 238 linked items on the comparison
processor below. Rows 201–237 add 12 private predicates and 25 theorem
rows, including overlapping forms of the same results. Of these proofs
20 have explicit blocks and five use citations. **One existing SRC-01
example** has an exact proof in this entry. **Zero of the five
[parsing targets](parsing_lemmas.miz) close.** The originals are unchanged.

* [201–212](token_partition.miz#L7-L330) invert the nested pairs of a token.
  For any src_tokens(T,S,id,n) and read at i of a token with span
  (other,a,b), kind d and bytes C, SrcTokenOriginalSlice gives
  id = other, a ∈ b and src_slice(S,n,a,b,C). The slice includes the
  [original offset and byte relation](syntax.miz#L365-L373).
  Graph shape puts i in the actual token domain. Functionality identifies
  the stored token with the partition witness there. Pair injectivity
  recovers its payload and both endpoints. A zero-width read would put
  a natural in itself. [SrcZeroWidthTokenInvalid](token_partition.miz#L307-L330)
  preserves the [original statement](examples.miz#L165-L167) exactly.
* [213–226](token_partition.miz#L332-L767) classify any such token, even
  with an unspecified span. For any partition, inventory and read at t,
  there is a position storing t iff the kind is Code. Any two such
  positions agree. SrcPartitionCoverage states this with the complete
  inventory formula on T. Its forward direction uses graph lookup in U
  followed by token functionality in T. The converse retains the actual
  span and payload in the inventory's coverage clause. For uniqueness,
  both positions belong to the inventory length by graph lookup. Either
  strict comparison forces t ∈ t. The **token** domain from the partition
  supplies t ∉ t via FolNaturalDef. This argument uses neither an order
  reflection theorem nor a scan invariant.
* [227–237](token_partition.miz#L769-L1075) remove the supplied token read
  for uniqueness, then recover an actual unique position for every Code
  read. [Row 236](token_partition.miz#L1005-L1046) uses both original
  named predicates at SrcInput with nine arbitrary fields.
  [Row 237](token_partition.miz#L1050-L1075) ranges over arbitrary I
  with [SrcInputDef](syntax.miz#L563-L576) and
  [PcInventoryDef](parsing.miz#L4858-L4866) expanded in full. The latter
  renames bound t to x. The conclusion src_located expands via
  [SrcLocatedDef](token_partition.miz#L952-L956) and
  [SrcSoleSlotDef](token_partition.miz#L813-L817) to the witness above.
  No reconstruction equation for arbitrary I is assumed.

PcInventoryNoReuse has **no src_input premise**. Its inventory alone
does not give the token-domain argument used here. We have no independent
proof of irreflexivity for arbitrary sets in this comparison. No stronger
premise was added to the original. Cross-inventory agreement, certificate
root coverage, recovery of the partition from a certificate and
whole-yield determinacy remain open. No use of an open theorem.

## Prior scope

* [#89](https://github.com/aabaa/mizar-evo-formal/pull/89) characterized
  empty tables and rejected a missing token. [PilotCodeUnique](../../tests/parsing/subsettrans/slots.miz#L56)
  uses a supplied key bound and two Code reads. [PilotTokenProjection](../../tests/parsing/subsettrans/projections.miz#L83),
  [#104](https://github.com/aabaa/mizar-evo-formal/pull/104) and
  [#133](https://github.com/aabaa/mizar-evo-formal/pull/133) concern
  projections or selected assertions. The [two inventory examples](../../tests/parsing/subsettrans/gates.miz#L82-L118)
  remain separate.
* [#116](https://github.com/aabaa/mizar-evo-formal/pull/116) and
  [#119 at 135a6fde](https://github.com/aabaa/mizar-evo-formal/pull/119)
  address last-index obligations. [#125](https://github.com/aabaa/mizar-evo-formal/pull/125)
  and [#126](https://github.com/aabaa/mizar-evo-formal/pull/126)
  connect functors and prove projection and lookup laws.
  [#134 at 5f06db67](https://github.com/aabaa/mizar-evo-formal/pull/134)
  checked conditional binding helpers. Its 32207 stop and HOLD stand.
* [#267](https://github.com/aabaa/mizar-evo-formal/pull/267) supplies
  pair inversion, graph lookup, span coordinates, singleton witness
  guards, the fixture ID and the two structural predicates. Rows 190–200
  including PcInventoryDef receive no new credit. The #263 trace, #264
  selection, #267 arbitrary-I child citation and prior binding, Base
  and other stopped branches were left alone.

## Reproduction and evidence

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[Chapter 16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
and the [P0 route](../../docs/parsing-route.md). The documented
predicate-parentheses caveat still applies.

The file is a **same-entry proof fragment**. The recorded invocation
used the linked package from #267 run 14-unfold, copying Cargo.toml,
Cargo.lock, empty src/lib.rs and full fol/syntax, foundation/integers,
foundation/collections, foundation/data and source/syntax under src.
The previous entry was excluded. The following reconstructs the checked
entry from the repo with C pointing at [the accepted #267 source](https://github.com/aabaa/mizar-evo-formal/blob/ce0c49f111122498103ac70663f459ac8113160d/formal/source/child_order.miz)
and P at a fresh copy of those dependencies. The second group of C
slices follows the fixture. Do not sort the ranges together.

```sh
F=formal/source/token_partition.miz
{
  sed -n '1,4p' "$F"
  sed -n '5,80p;97,104p;619,655p;708,713p' "$C"
  sed -n '359,375p;470,479p' "$C"
  sed -n '4854,4867p' formal/source/parsing.miz
  sed -n '5,$p' "$F"
} > "$P/src/source/token_partition.miz"
```

The existing [#254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
probe used tree `0eb3cf8b779970c2c71da20f418bf7bfe8f1b8a8`.
No build. Actual author command from the repo was
`python3 ../evidence/science/run.py 27-expanded formal/source/token_partition.miz`.
With IMPORTED set to the prebuilt probe, the package command was

```sh
cd "$P" || exit 1
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.token_partition indexed </dev/null
```

Run 27 on 2026-12-26 UTC, 16:20:36.296445–16:20:38.874984,
exit 0, Kernel schema 1 on the comparison TG basis, zero release
registration views, empty stderr. The shared binary, fixture snapshot
and capture path remain common dependencies pending independent audit.

| Item | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| C | `49aa6e24a43607b354a0d43703ea13b67cdec91643d1d56a453a5c34c96d16d8` |
| fragment | `be834c734c758c03cafc839867200e5c477a8c2cee9a4895636f2ee2f6844be5` |
| linked entry | `d4ac6704022d441cf6d2240c3b6052623c0b1ec0b8af1ebc76c1462fff98e211` |
| stdout | `8a82c097df16c0c7c6c05b96ad9f93b222fdecc98776cfc4b1b19b70c64268ac` |
| attempts.tsv | `8757beb9548b3b63acbcceb4c81ae2e2a9b877c9c9a84ae356b012a36875e773` |
| research.sha256 (847 files) | `654b2f87489b222f720cb9868314d9e699eee7ba1a36b330d6c81012407ee0ad` |

### Distinct comparisons

The unsigned science directory retains originals, prior sources and
fixed heads, every package, drivers, before/after inventories, argv,
environment, times, exit and raw streams. From there,
`python3 verify.py | cmp - attempts.tsv` and
`sha256sum -c --quiet research.sha256` inspect the captures offline.
The wrapper owns the separate CLI receipt.

| Runs | Outcome |
| --- | --- |
| 01–03 | Order reflection. 01 lacked an explicit witness and stopped at collection. 02 and 03 with separate instances were unproved. Stopped. |
| 04–06 | Empty scan base passed separately using earlier induction and append slices. Both non-code extensions unproved. Stopped, no scan credit here. |
| 07–09 | Concrete token fields passed. Two range-only read variants unproved. Stopped. |
| 10–16 | Partition witnesses, original slices, zero width, classification and inventory reads passed. |
| 17–21 | The first uniqueness proof failed. Separating the two key facts passed, followed by both directions of coverage and the sole slot. |
| 22–27 | Structural specializations passed through 24. The combined fully spelled-out conclusion in 25 was unproved. The constructor prefix passed in 26 and the full premises with named witness in 27. |
| 28–36 | All nine single-line controls collected 238 then failed. In order, reverse the zero-width example, replace C by S, reverse source equality, drop strict order, classify layout, demand unequal positions, omit the covering read, substitute layout for Code and use nodes as the token table. |

01 returned `subset.source.unsupported_or_inconsistent`. All other
failures returned `kernel.theorem.unproved` without a failing leaf.
Rejection measures proof sensitivity only. No earlier input was replayed.
No standalone local or pin check, pilot or Tracer execution, R generation,
P ⇒ R validation, source fidelity, reusable proof receipt or qualification
change. #39 and the existing HOLDs remain open for owner disposition.
