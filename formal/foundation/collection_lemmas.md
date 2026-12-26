# Original collection proofs for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**The linked prefix passed. The complete module stopped at source intake.**
This unsigned ASSURE-06/v1 comparison covers LIB-01/v1 and FOL-01/v1 at
Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`.

The three original claims now precede the remaining drafts in
[collection_lemmas.miz](collection_lemmas.miz). Each matches the parent
byte for byte after removing `open ` and moving the Put and Remove
terminators to the ends of their proofs. Each proof block matches the
indicated accepted package exactly. Indices start at zero.

| Original and current lines | Prior proof and index/count | New index/count | Witness steps and citations |
| --- | --- | --- | --- |
| [PlanAppendExistsUnique](collection_lemmas.miz#L909-L1021), 247–250 | [#212](https://github.com/aabaa/mizar-evo-formal/pull/212) 112/113 | 127/163 | `steps 127` takes successor 115 and graph 122. Steps 111 and 112 compare graphs at a shared length and identify the lengths. |
| [PlanPutExistsUnique](collection_lemmas.miz#L1825-L1850), 382–386 | [#216](https://github.com/aabaa/mizar-evo-formal/pull/216) 134/135 | 146/163 | `steps 146` takes write 136 and domain 134 using 145. Uniqueness uses 144. |
| [PlanRemoveExistsUnique](collection_lemmas.miz#L2325-L2397), 388–392 | [#213](https://github.com/aabaa/mizar-evo-formal/pull/213) 114/115 | 162/163 | `steps 162` restricts rows 98 to domain 161. Finite subset 157 and uniqueness 160 apply to those witnesses. |

All three transfer values on a common domain and use graph equality
at 110. This leaves the unwrapped `PlanGraphExtensional` open. Byte
comparisons matched #212 in #216, the shared graph blocks in all three,
and the existing pair code and prefix restriction in their respective
inputs. Each shared block occurs once. The shared transfer predicate is now private.
All 32 added definitions are private. Every added helper is reachable
by citation from the three targets. The unused `PlanPutGraph` is omitted.
No module split, exported private helper or change to an imported definition.

## Linked comparison and stop

The fixed indexed comparator at [8e265633](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
has SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
The historical packages used `6a41df21` and were inspected statically.
The accepted inputs under each archive's `author` directory were
`05-full/package/src/foundation/sequence_append.miz` (#212),
`08-full/package/src/foundation/map_put_full.miz` (#216) and
`combined/package/src/foundation/map_remove.miz` (#213).

In the [edition 2026 package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155),
copy the complete `fol/syntax.miz`, `foundation/integers.miz` and
`foundation/collections.miz` from `formal` under `src`. Use the same relative
path for the entry. The prefix ends immediately before the first open
declaration. Both checks used offline Cargo, one thread and CPU 7.

```sh
/usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$comparator" foundation.collection_lemmas indexed
```

* The initial launch exited 1 before loading because the archived PATH
  lacked Cargo here. Selecting installed Cargo 1.99.1 left all inputs intact.
* Lines 1–2398, bytes [0, 79202), exited 0 with 163 items, Kernel schema 1,
  30 explicit proof blocks, zero registration views and empty stderr.
  The three traces are on stdout lines 16, 25 and 33.
* All 83,717 bytes loaded, then exited 1 with
  `subset.source.unsupported_or_inconsistent`. No count, Kernel verdict
  or failing span was emitted. The added suffix starts with
  [open theorem PlanGraphExtensional](collection_lemmas.miz#L2399) at byte
  79202. This identifies the cut only. The nine unchanged drafts cover
  graph extensionality, concatenation, addition, lookup, finite set
  operations, enumeration existence and length, injection bound and product.
  No retry or workaround.

The local [#63](https://github.com/aabaa/mizar-evo-formal/issues/63) author handoff
retains both sources, packages, streams, hashes and launch failure separately.
Static checks rejected nine changes to claim or proof bytes. No negative
Kernel run, flattened check, independent audit, pilot execution, R generation
or P ⇒ R validation. The [specification pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 13,
14 and 16). No official-pin acceptance, qualification or change to the
Kernel, TCB, axioms, signatures or holds.

## Order 233 · Graph extensionality, lookup and finite sets

**The fixed comparator accepted the 122,577-byte linked prefix (208 rows).**
The full 124,092-byte file was not run. This unsigned #39 observation
starts from candidate `e0b371b9230c270e8f403b0711da119b9b3cdc81`, tree
`987cec94cb508f95c420c6d55e52103841184815`, pending owner audit.
The previous section describes the earlier run. Its first 79,202 source
bytes and 163 indexed rows are unchanged.

Each header below matches both the candidate parent and its official
ancestor `94a252c69d40df8a67623819ed0169b890e5fdd4` byte for byte.
Offsets start at `theorem` after removing `open ` and exclude the final
LF and the old finite-set semicolon. All indices are zero-based.

| Original declaration | Parent → new byte offset | Header bytes | Linked row and proof |
| --- | ---: | ---: | --- |
| [PlanGraphExtensional](collection_lemmas.miz#L2399-L2402) | 79207 → 79202 | 185 | 163, direct citations `[110, 106]` on stdout line 217 |
| [PlanLookupExistsUnique](collection_lemmas.miz#L2463-L2559) | 81010 → 81477 | 215 | 167, `steps 167` on line 35, identical 3,070-byte proof to row 95/96 |
| [PlanFiniteSetOperations](collection_lemmas.miz#L3712-L3788) | 82563 → 119789 | 193 | 207, `steps 207` on line 52, identical 2,593-byte proof to [#222](https://github.com/aabaa/mizar-evo-formal/pull/222) row 174/175 |

* [PlanGraphEquality](collection_lemmas.miz#L335-L367) uses a named predicate.
  Alpha-renaming alone cannot match the two statements. Expanding
  [LibRowTransferDef](collection_lemmas.miz#L216-L220) once gives identical
  tokens including the R,T,A and x,y binders. The citation needs no witness.
* Lookup uses totality at k, takes x for the payload and `lib_some(x)` (74)
  for the result. Functionality identifies both payloads at 164. Outside A
  it takes `lib_none` (73) and both results equal that value. The original
  singleton at 107 serves both guards. Rows 165–166 name the existentials.
* For a listing F,m of B, 203 gives the union at length m. Row 157 proves
  finiteness of both separations inside A. The three takes use
  `union_prefix(A, B, F, m)` (183), `sub_inside(A, B)` (204) and
  `sub_outside(A, B)` (205), with facts `[14, 5, 6]` and conclusion 206.

The archived `6a41df21` packages supplied `map_lookup.miz` lines 13–168
(`04-named-output`) and `finite_set_operations.miz` lines 1143–2272,
2702–2714 and 2750–2834 (`joint`). Only five predicate headers gained
`private` in those ranges. All 20 added definitions are private. All 22
supporting theorems are reachable by citation. Existing definitions and
imports are unchanged. No cross-module helper imports or re-exports.

### Two new linked inputs

Both used the command, comparator SHA-256, package layout and complete
imports above, with Cargo 1.99.1 first on PATH, offline, CPU 7 and 60 s
each for CPU and wall time. No archived input was rerun.

1. The 123,296-byte prefix loaded, then exited 1 with
   `subset.source.unsupported_or_inconsistent`. No count, span or Kernel
   result. The graph proof repeated a quantified premise in `assume`.
   The [collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L3624-L3643)
   compares ordinary assumptions structurally. The diagnostic alone does
   not locate the failure.
2. Replacing only that proof with the direct citation gave exit 0, Kernel
   schema 1, 49 explicit proof blocks, zero registration views and empty
   stderr. Lines 1–3789 have SHA-256
   `009c1c0cb37555198265c923fe8c81e33b09b1686e0a8fbceab0be297300197a`.
   The [six remaining drafts](collection_lemmas.miz#L3790-L3817) retain
   their original bytes, starting with PlanConcatExistsUnique.

The #63 handoff separates both captures. Nine static byte controls
detected altered claims, citations or witnesses. No negative Kernel run,
local-only check, independent audit, official-pin verification, pilot
execution, R generation or P ⇒ R validation. The ASSURE-06/v1 fragment,
specification pin and trust boundaries above remain unchanged.
