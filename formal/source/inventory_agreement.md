# Cross-inventory coverage by token ID

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · TR-02/P0 · SRC-01/v1.1 · FOL-01/v1

**Two ordered inventories of one structural input contain the same token
IDs, each at a unique position in each inventory.** The [proof suffix](inventory_agreement.miz)
uses the exact premises of [PcInventoryUnique](parsing_lemmas.miz#L6-L8).
There is one token domain m with `fol_sequence(I.tokens, m)`. For every
stored row `fol_value(U, j, t)` the checked conclusion gives

    t in m &
    (fol_value(U, j, t) & (for i being set st fol_value(U, i, t) holds i = j)) &
    (ex k being set st fol_value(V, k, t) &
      (for i being set st fol_value(V, i, t) holds i = k))

It gives the reverse direction with U and V exchanged at the same m.
No Code read, span, payload, length, position bound or common index is
an input. In particular, m measures the token table, including layout.

**Position equality j = k remains open.** By hand, pairing positions
by ID is a bijection because each sequence is total and functional
on its own domain and the two directions have unique partners. No
set-coded bijection, equality of lengths or equality of graphs was
checked. Zero of the five parsing targets close. In particular,
PcInventoryNoReuse lacks the structural premise. The
[certificate](parsing.miz#L4868-L4878) requires S0, the environment,
node rules, lexical checks and the root inventory. This check neither
loads that definition nor discharges a certificate obligation.

## Proof and scope

Run 12 accepted 250 linked items on the comparison processor. The first
238 indexed rows match [#274](https://github.com/aabaa/mizar-evo-formal/pull/274)
run 27. The suffix adds three private predicates and nine theorem rows
(seven proof blocks and two direct citations) for one grouped result.
No credit here for the prefix, including its 25 proofs.

* [238–239](inventory_agreement.miz#L7-L92) start with a row of U.
  SrcInventoryPartner recovers a Code witness using SrcInventoryCode,
  then feeds its actual span and bytes to SrcInventoryIncludes for V.
  SrcInventoryKey takes an occurrence back through SrcOccurrenceCode
  and PlanGraphLookup in T. The separation of the graphs matters since
  the latter lookup bounds the ID in the token table.
* [240–245](inventory_agreement.miz#L94-L272) use #274's SrcSoleSlot
  on the original row and on the witness in V. SrcPairedDef retains
  the bound and both uniqueness statements. SrcPairingDef quantifies
  over all stored rows. SrcPartitionCorrespondence takes m from
  [SrcTokensDef](syntax.miz#L388-L403) once and uses both orientations
  at that witness in SrcCorrespondenceDef. This requires no scan,
  order reflection or open theorem.
* [246–249](inventory_agreement.miz#L274-L413) eliminate the structural
  table witnesses. Row 248 uses the original named predicates on a
  constructor with nine arbitrary fields. Row 249 quantifies over
  arbitrary I with the complete body of [SrcInputDef](syntax.miz#L563-L576)
  and two full instances of [PcInventoryDef](parsing.miz#L4858-L4866).
  Lines 384–396, 397–403 and 404–410 match the respective bodies after
  enclosing parentheses, replacing terminators and substituting V for U
  in the last instance. No record reconstruction equation is assumed.

## Fixed input and observation

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [official pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[Chapter 16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
and the predicate syntax caveat in [SRC-01](syntax.miz#L1-L6).
Comparison only, using the supplied [#254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
probe, tree `0eb3cf8b779970c2c71da20f418bf7bfe8f1b8a8` as recorded
by #274. No build or network access.

The suffix uses private definitions and proof dependencies in the
accepted entry. Its first byte is a newline. In a fresh copy of
`evidence/prior/runs/27-expanded/package`, append the entire suffix
to `src/source/token_partition.miz`. Prefix lines 1–1243 occupy bytes
`[0,47188)`. Suffix lines 1–413 occupy `[47188,63535)` at linked lines
1244–1656. The other eight package files are unchanged. They comprise
Cargo.toml, Cargo.lock, empty src/lib.rs and complete copies under src
of Formal fol/syntax, foundation/{integers,collections,data} and
source/syntax. The prior `before.json`, `result.json` and `spans.json`
bind the package, streams and nine prefix slices.

Equivalently, with F the #274 token_partition.miz fragment and C the
[#267 child_order.miz](https://github.com/aabaa/mizar-evo-formal/blob/ce0c49f111122498103ac70663f459ac8113160d/formal/source/child_order.miz)
from its report, the entry construction from the repo is

```sh
{
  sed -n '1,4p' "$F"
  sed -n '5,80p;97,104p;619,655p;708,713p' "$C"
  sed -n '359,375p;470,479p' "$C"
  sed -n '4854,4867p' formal/source/parsing.miz
  sed -n '5,1075p' "$F"
  cat formal/source/inventory_agreement.miz
} > "$P/src/source/token_partition.miz"
```

The observed command was
`python3 ../evidence/agreement/run.py 12-structural` from the repo.
With P the new package and IMPORTED the absolute path to
`evidence/prior/imported`, the driver invoked

```sh
cd "$P" || exit 1
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.token_partition indexed </dev/null
```

2026-12-26 UTC 20:23:49.610226–20:23:52.030137, 2.41868 CPU seconds,
exit 0, Kernel schema 1 on the comparison TG basis, zero release
registration views and empty stderr.

| Input or capture | SHA-256 |
| --- | --- |
| imported before and after every run | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| #267 C as recorded | `49aa6e24a43607b354a0d43703ea13b67cdec91643d1d56a453a5c34c96d16d8` |
| #274 F | `be834c734c758c03cafc839867200e5c477a8c2cee9a4895636f2ee2f6844be5` |
| #274 attempts.tsv | `8757beb9548b3b63acbcceb4c81ae2e2a9b877c9c9a84ae356b012a36875e773` |
| #274 linked prefix | `d4ac6704022d441cf6d2240c3b6052623c0b1ec0b8af1ebc76c1462fff98e211` |
| committed suffix | `c729066b8a8392bc33a4d008297b8379dd900a9b176e68648fee729a3a25f368` |
| run 12 linked entry | `c0a84503bce1f0ad7a9f89f1ef26eaabef9a65703134a907adbe2831a9cce6f7` |
| run 12 stdout | `93575944c22bfe06ba8f7dab884e9ed49874361f0d132a1c6d4156d62a09b370` |
| new attempts.tsv | `97598d7cfecf0357e5859eb66ee31ee46dbe6c9d18555e782c5bf22a8f4d0032` |
| captures.sha256 (315 files) | `dabdd575d9895e3377d2f4891134eeff6d125db8c78062157388c2f66d5184ea` |

## Other observations and controls

The unsigned sibling directory `evidence/agreement` holds the original
packages, suffixes, byte spans, before/after inventories, command and
environment, UTC intervals, exits and raw stdout and stderr. All 18
entry digests are distinct from each other and all 36 old entries.
Offline checks from the repo require no processor invocation.

```sh
python3 ../evidence/agreement/verify.py | cmp - ../evidence/agreement/attempts.tsv
(cd ../evidence/agreement && sha256sum -c --quiet captures.sha256)
```

| Runs | Observation |
| --- | --- |
| 01, 04 | Partner and token key accepted. |
| 02–03 | Transfer of predecessor positions for a least-disagreement argument unproved. Stopped. |
| 05 | Common image by separation stopped at source intake. |
| 06–07 | Exclusion of two later partners at a shared position unproved. Stopped. |
| 08–12 | Initial pairing unproved. Separating the premises and supplying equality witnesses passed in 09. Both directions, fields and structural forms passed through 12. |
| 13–14 | Position retention under subgraph inclusion unproved. Stopped. |
| 15–16 | In line 99 negate the domain bound or seek m itself in V. Both contradict the intended token bound for a listed ID. Both collected 250 and failed in the Kernel. |
| 17 | In line 333 require U again in place of V, leaving the proof assumption unchanged. Intake refusal only. |
| 18 | In line 408 allow the Code coverage witness for V to read U. This loses coverage in V. Collected 250 and failed in the Kernel. |

Intake returned `subset.source.unsupported_or_inconsistent`. Kernel
failures returned `kernel.theorem.unproved` without a failing leaf.
Controls test proof sensitivity and supply no checked counterexamples.
The control driver expected a Kernel refusal in 17 and stopped on the
intake diagnostic. Run 18 used a separate one-line edit and invocation.

These are author observations with a shared binary and package, pending
independent audit. No standalone local or official-pin check, pilot or
Tracer execution, R generation, P ⇒ R validation, proof of source fidelity
or qualification change. #39 remains open.
