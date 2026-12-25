# Three finite set operations for one pair of inputs

The linked comparison Kernel checked the complete
[PlanFiniteSetOperations proof](finite_set_operations.miz#L2758-L2834)
at zero-based row **174 of 175**. This is one new result for
[#39](https://github.com/aabaa/mizar-evo-formal/issues/39).
The header matches [the original declaration](collection_lemmas.miz#L394-L396)
byte for byte after removing the leading `open ` and final semicolon.

```mizar
theorem PlanFiniteSetOperations:
  for A, B being set st fol_finite(A) & fol_finite(B) holds
    ex U, I, D being set st lib_union(A, B, U) & lib_intersection(A, B, I) & lib_difference(A, B, D)
```

The original file retains its open declaration. This unsigned author check
applies only to the separate comparison entry. Formal acceptance and
independent audit remain pending.

## One choice of U, I and D

All three [contracts](collections.miz#L120-L139) require finite inputs,
a finite output and an equivalence for every object. Fix finite A and B.

1. [Lines 2764–2788](finite_set_operations.miz#L2764-L2788) use the
   [two separations inside A](finite_set_operations.miz#L2703-L2714).
   Membership in `sub_inside(A, B)` requires membership in both sets.
   Membership in `sub_outside(A, B)` requires membership in A and absence
   from B. Both are subsets of A. Two applications of
   [PlanFiniteSubset](finite_set_operations.miz#L2640-L2701) at row 169
   give their finiteness. These terms already meet the contracts for I and D.
2. [Lines 2789–2820](finite_set_operations.miz#L2789-L2820) use
   [FolFiniteDef](../fol/syntax.miz#L237-L244) for B. It gives set members
   and a sequence F of length m with exact image B. Repetitions are allowed.
   The guards F ∈ {F} and m ∈ {m,m} hold by reflexivity. For any such F,m,
   [PlanUnionAtLength](finite_set_operations.miz#L2223-L2272) at row 154
   gives the full union contract at `union_prefix(A, B, F, m)`.
3. [Lines 2821–2834](finite_set_operations.miz#L2821-L2834) take that
   endpoint, the inside set and the outside set together while F,m are
   in scope. The only new definition, private
   [SetOperationsExistDef](finite_set_operations.miz#L2752-L2756) at row 173,
   names exactly the existential conclusion. This lets the proof discharge
   F,m and unfold the conclusion for A,B. No extra assumption or public
   definition is needed.

In the row 174 trace, the three consecutive `Take` terms use rows
134, 170 and 171 with the same first two variables. The closing facts
14, 5 and 6 give the contracts at rows 88, 89 and 90 respectively.
The earlier [union](finite_union_full.md) and
[intersection and difference](finite_subset.md) proofs remain in the
entry at rows 156 and 172. The new proof reuses their concrete constructions
without extracting witnesses from those closed statements.

For example, with A = {a,c} and B listed as [a,b,b] for distinct a,b,c,
the triple is ({a,b,c}, {a}, {c}). For empty B it is (A, ∅, A).
These are hand checks.

## Exact assembly

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1. Formal parent
`45f2474b99a9a1d241c8aca143507176841d5270`, tree
`cb3c913c89b5fd96dba6e95d36773045ec78e59f`.
The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13, 14 and
[16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
The [predicate notation limitation](README.md#authority-and-reuse) remains.

Concatenate these byte ranges in order without separators. Entry offsets
are zero-based and half-open.

| Source | Entry lines | Entry bytes | SHA-256 of included bytes |
| --- | --- | --- | --- |
| [#219](finite_union_full.miz) in full | 1–2326 | [0,73819) | `c834998dcdef9e58bfa32b5e0774f92df8e7d9ad5d471b70cc2005b8e4f319f4` |
| [#210](finite_subset.miz#L4-L426) from line 4 | 2327–2749 | [73819,87849) | `c97587691ff3cf3a6ac686b60f197dbce11e42337794aceecfbcab01ff61f28b` |
| [Joint proof fragment](finite_set_operations.miz#L2750-L2834) including leading LF | 2750–2834 | [87849,90934) | `4a7e2ff579e1229b233d4642b888cc01a75c4c02de21128dd011d7cb43ddbd63` |

The 90,934-byte entry has SHA-256
`038742646bd63c3e51aa15039af3f6f393ce9c308567e0cbafa25a22fc45b87f`.
The full #210 source at `33903ba4d8d6bad8ea13ecf586cf420ce8e8602e` has
SHA-256 `652b6a9a75133f9b21100abaef830f0c374b88bf1dcb862c151146203665a363`.
Only its two opening comments and import are omitted. The #219 import
covers both entries. The private labels are disjoint, including the
`PilotMembersDef` / `LibMembersDef` and `PilotCodeDef` / `LibCodeDef` pairs.
No renames or changes to inherited bodies were necessary.

Static checks matched both parent sources to the saved #219 `24-union`
and #210 `operations` packages, their manifests, exit 0 streams, indexed
results and common fixture files. Neither standalone input was rerun.

## Linked comparison and control

The prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L79)
used processor `6a41df21970ca98c7549e5c134069dd03f91e567`, binary SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each fresh [formal 0.1.0 fixture](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
copied the same Cargo.toml (2021, Mizar 2026), formal-only v4 Cargo.lock
and empty src/lib.rs. Copy the complete parent `fol/syntax.miz`,
`foundation/integers.miz`, `foundation/collections.miz` and the new
`foundation/finite_set_operations.miz` from formal/ to the same paths
under src/. From each package root, with the prebuilt probe in
`$imported`, the invocation was equivalent to

```sh
env -i HOME="$HOME" PATH="$PATH" CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= \
  ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset -c 2 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s \
  "$imported" foundation.finite_set_operations indexed </dev/null
```

Both inputs loaded and collected 175 items. Times are UTC on 2026-12-25.
CPU seconds combine user and system time.

| Input | Start → end | CPU s | Wall s | Exit | Observation |
| --- | --- | ---: | ---: | ---: | --- |
| Joint proof | 23:33:45.145803 → 23:33:47.643121 | 2.494 | 2.497 | 0 | Kernel schema 1, zero release registration views, all indexed rows, empty stderr |
| Swap I and D | 23:33:58.054051 → 23:34:00.216652 | 2.161 | 2.162 | 1 | `kernel.theorem.unproved` after collection, no success rows or release result |

The control exchanges only the last two terms of the
[final take](finite_set_operations.miz#L2824). For A = B = {a}, it proposes
∅ as the intersection and {a} as the difference. The diagnostic does
not identify a failing leaf. Control source SHA-256
`6d0fd3c7baadadcb569e82e013b722c0121a49547693bb658556e0899ef23d53`.
Joint stdout SHA-256
`b95ef27e00ad36169ce6388d449bb3e9e1780056f8b8f93747326b92e1a597fc`.

The unsigned [audit handoff](../../CONTRIBUTING.md#independent-audits)
retains both packages, assembly, matching before/after manifests, commands,
UTC times, exits and raw streams. Shared probe, fixture snapshot and
toolchain errors remain possible. There was no build, local-only or
official-pin check, reusable proof receipt, pilot execution, R generation
or P ⇒ R validation. No change to the pin, Kernel, TCB, axioms, authority,
qualification, #188 signature or HOLD. Issue #39 remains open.
