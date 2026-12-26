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

## Natural addition and concatenation after #331

**Both original statements passed in the same linked prefix.** This
unsigned #39 comparison extends Formal `beede4fc4f319a7d0322d3dabb208cee875ada87`,
tree `4de218b6d94b20cee929c499114b8d733f7bbc10`. The first 122,577 bytes
are the accepted #331 input. All four remaining drafts and their comments
are unchanged. The [first open theorem](collection_lemmas.miz#L5913) now
starts at byte 189406. The full file was excluded from the check.

Each header matches the parent, its `94a252c6` ancestor and the archived
`38-both` entry from `6a41df21`. Ranges start at `theorem` and exclude the
old semicolon and newline. Byte ranges are half-open and rows start at zero.

| Original statement | Parent bytes → current bytes | Bridge → linked row | Trace / index lines on stdout |
| --- | --- | --- | --- |
| [PlanNaturalAddition](collection_lemmas.miz#L4901-L4923) | [122910,123131) → [156891,157112) | 162 → 236 | 69 / 320 |
| [PlanConcatExistsUnique](collection_lemmas.miz#L5853-L5910) | [122582,122835) → [187260,187513) | 186 → 260 | 82 / 344 |

For [natural addition](integers.miz#L6-L15), start with a single row
holding the left operand. Pushing the successor of the last value extends
the trace by one step. Bounded descent on missing sums gives existence
(226). Applying the same descent to disagreement between two traces
gives equal graphs and hence equal endpoints (235). Row 236 cites
`[226, 235, 221]`, unfolding the existential in `BridgeTotalDef`.

For [concatenation](collections.miz#L57-L66), start with the left sequence
and append each successive right value. The stage carries the sum length,
both copy laws and coverage of every output key. The completed stage
(255) supplies graph V and length c. Row 256 realizes the relation.
Addition uniqueness (235) fixes the domain of any two candidates. Coverage
from the constructed stage then gives row transfer and graph equality
(258 via 110), including for repeated values. Row 260 cites
`[255, 256, 241, 258, 259, 242, 259]`.

The archived `natural_addition_bridge.miz` (SHA-256
`a0daba47ffe3b8202b585eca5584633770e6268314fdb8224ab725ce7f0e35be`)
contributes lines 1169–3288 verbatim at [3791–5910](collection_lemmas.miz#L3791-L5910).
Rows 208–260 comprise 21 private definitions, 30 supporting theorems
and the two targets. All are reachable by citation. The 43 shared entry
items already occur once in #331, including six predicates already
private there. No change to existing definitions, imports or assumptions.

### Single linked comparison

Use the package and fixed [8e265633 comparator](#linked-comparison-and-stop)
above with the entry cut immediately before `open theorem PlanEnumerationExists`.
Lines 1–5912 have SHA-256
`2c1c8982c1052a669e2e7630b74b6a183adf1099cb33271a4a6b78b6066b98e4`.
The archived 1.99.1 toolchain was unavailable on dev2. Installed Cargo
1.100.1 read the frozen package offline without changing it. With one
thread and offline Cargo, the only new comparison was

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$comparator" foundation.collection_lemmas indexed
```

Exit 0 in 4.17 s, 261 items, Kernel schema 1, 79 explicit proofs,
zero release registration views and empty stderr. All 208 old indexed
rows match byte for byte. Trace 97 is unchanged. In the other 48 old
traces only variable and binder IDs shift by +37579. All 187 archived
rows and 43 traces match after mapping module, declaration and reference
indices and shifting variable IDs per block. The #63 author evidence
retains both maps, the new package, raw output and twelve static controls.

No historical replay, negative Kernel trial, local-only or official-pin
check, independent audit, reusable receipt, pilot execution, R generation
or P ⇒ R validation. Enumeration existence and length, the injection
bound and finite product remain open. The specification pin, comparison
scope and trust limits above remain unchanged. All holds remain in force.

## Enumeration and finite product after order 241

**Three more original statements passed together on the linked comparison.**
The [injection bound](collection_lemmas.miz#L12779-L12783) is the only
remaining open declaration here. Its text and STOP are unchanged. It was
excluded from every input and gets no credit from any other result.

The first 189,406 bytes match the accepted 261-row entry at Formal
`cf046892a6bbf887596d67fef950130d56ceb9bc`. All 23 original theorem
headers match that parent and `94a252c69d40df8a67623819ed0169b890e5fdd4`.
Header offsets start at `theorem` and exclude the draft semicolon.
Bytes are half-open and rows zero-based. Output lines refer to the final run.

| Original statement | Parent bytes → current bytes | Row | Proof / index lines |
| --- | --- | ---: | --- |
| [PlanEnumerationExists](collection_lemmas.miz#L9190-L9192) | [189411,189527) → [282469,282585) | 381 | direct `[380]` / 576 |
| [PlanEnumerationLengthUnique](collection_lemmas.miz#L10676-L10715) | [189535,189666) → [323712,323843) | 412 | 169 / 607 |
| [PlanFiniteProduct](collection_lemmas.miz#L12725-L12776) | [190062,190281) → [390732,390951) | 460 | 193 / 655 |

### Proofs and source correspondence

* [Finiteness](../fol/syntax.miz#L237-L244) permits repetitions.
  [EcEnumerationExists](collection_lemmas.miz#L9142-L9188) opens the
  listing and combines its range with the set-membership condition.
  EcEnumerateNatural (378) supplies an [injective enumeration](collections.miz#L68-L76)
  by keeping first occurrences. Row 381 cites that same entry's row 380
  (trace 146, index 575). Its statement renames D,F,k to A,E,n.
* The [length proof](../../checker/rup_transition.miz#L10406-L10446)
  fits the original binders exactly. Row 412 uses its proof bytes verbatim.
  EcEnumCard (389) retains a total, functional, injective prefix with the
  given range. [Cancellation](collection_lemmas.miz#L10289) removes the same
  value from each prefix. Move the last value into the removed position
  and read only the shorter prefix, even when deleting the last position.
  [EcNaturalRigid](collection_lemmas.miz#L10588) (411) excludes a least
  failing length. Opposite orders can still give different graphs.
* The [#221](https://github.com/aabaa/mizar-evo-formal/pull/221) row 325
  proof is unchanged. Finite union (414) joins a finite strip to the
  smaller grid. The empty left carrier gives the base case. Descent on
  failing lengths gives the grid for any enumerated left carrier (459).
  Row 460 uses 380 for existence and 431 for exact grid membership,
  taking the existing `lib_grid(A, B)` (147). Only the original two
  finiteness hypotheses are needed.

The [#174 audit](https://github.com/aabaa/mizar-evo-formal/pull/174#issuecomment-7997134963)
covers head `95888a9c50fff196d23c3d2a35bee2637aa8861b` on processor
`09c54809c52571c1300f9ac5ce12dcfe92014306`. The fixed transition file
through line 10503 matches the [recorded blob](https://github.com/aabaa/mizar-evo-formal/pull/174#issuecomment-7997250028)
after excluding just the later import at line 6 for comparison.
The Tracer import alias also lies outside the selected declarations.
No import from either module was added.

Rows 261–380 reproduce the 120 mathematical blocks of #221 rows 195–314
from the fixed sources. Rows 382–412 use [successor uniqueness](../../checker/rup_successor.miz#L562-L582),
[member rows](../../checker/rup_transition.miz#L5005-L5068) and
[cancellation through length uniqueness](../../checker/rup_transition.miz#L9010-L10446).
The 48 product rows use #221 entry lines 2274–2326, 2349–3852 and
7013–7511 verbatim. The prefix already supplies the other 67 entry
declarations and all 91 imports. All 84 added auxiliary definitions
are private, with 47 visibility markers added to the copies.
All 116 added theorems are reachable by citation from the three originals.

### Three offline comparisons

Use the [fixed comparator and package](#linked-comparison-and-stop)
with Cargo 1.100.1 on dev2, one thread, CPU 4 and both 60 s limits.
From each new package root the command was

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$comparator" foundation.collection_lemmas indexed
```

| Entry through line | Bytes | Rows | Explicit proofs | Wall seconds |
| ---: | ---: | ---: | ---: | ---: |
| 9193 | 282613 | 382 | 143 | 6.69 |
| 10716 | 324757 | 413 | 166 | 7.98 |
| 12778 | 392523 | 461 | 190 | 10.18 |

Each exited 0 with Kernel schema 1, zero release registration views,
empty stderr and unchanged inputs. Final prefix SHA-256
`f2d626a2480395e51e5a544c7da391cad65bbd7a1f151bc08cb8b9d85c872a35`.
The 261 indexed rows are byte-identical. Trace 97 is unchanged, and the
other 78 traces differ only by +117851 on variable and binder IDs.
All 326 archived #221 rows and 114 traces match after mapping module,
ordinal, row references and per-proof variable offsets. The author
handoff retains the maps, raw streams and 13 static mismatch controls.

This unsigned ASSURE-06/v1 result is relative to the comparison Kernel
and its foundation. No full module, historical replay, local-only check,
negative Kernel run, official-pin check, independent audit of this delta,
reusable receipt, Algorithm execution, R generation or P ⇒ R validation.
Existing definitions, imports, pin, trust boundary and holds are unchanged.
