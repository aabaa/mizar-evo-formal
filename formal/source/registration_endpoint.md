# A bounded history halts at the enumeration length

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · AA · ASSURE-06/v1 · SRC-03/v1 · LIB-01/v1 · FOL-01/v1

**[RegHistoryEndpointHalt](registration_endpoint.miz#L6-L91) passed the linked
comparison at row 440** (zero-based, 441 items). Suppose E enumerates
U ∖ F without duplicates in n positions and D records n bounded updates
from F, with last read G. Then G conflicts or equals its bounded output.
This includes n = 0. The result requires the actual D and E. It neither
constructs them nor establishes typed termination. No definition or
original statement changed.

## Argument and checked dependencies

Fix W, p, q, J, U throughout. Write O(G) for
`reg_output(W,p,q,J,G,U)`, the separation inside U of retained and
inferred facts. The history predicate (426) supplies finite U, F ⊆ U,
the sequence D of **s = succ(n) states**, both endpoint reads, G ⊆ U
and the preceding moves. Halt (423) is allowed at the last read.

1. [Lines 14–58](registration_endpoint.miz#L14-L58) project the successor.
   By [the ordinal definitions](../fol/syntax.miz#L178-L210), n ∈ s
   and s is natural. Thus n is transitive and n ∉ n. If s ∈ n then
   s ⊆ n, forcing n ∈ n. Equality gives the same contradiction.
2. [Lines 59–73](registration_endpoint.miz#L59-L73) assume nonhalt.
   As in Advance, specialize Append (430) with H = O(G) by reflexivity.
   Keep the resulting graph R = pilot_push(D,s,O(G)) at depth s,
   length pilot_succ(s), endpoint O(G). Advance (431) would hide it.
3. [Lines 74–91](registration_endpoint.miz#L74-L91) apply Length (439)
   directly to this R with the **same** seed, universe and
   [enumeration](../foundation/collections.miz#L68-L76).
   R witnesses the extended history graph in `Bound`. The injection
   inside `reg_growth_bound` comes from Length. Its order conclusion
   s ∈ n or s = n contradicts step 1, ruling out nonhalt.

The recorded citations in order are 426, 40, 40, 39, 38, 37, 430 and
439. The proof uses no open theorem, existential reach elimination,
additional injection, next state or successor assumption. Length uses
Selection (438) and history (426) from #316 together with
StrictGrowthBound (410) and GrowthLength (412) from
[#261](https://github.com/aabaa/mizar-evo-formal/pull/261).
No new attempt at the #220 single proof, #252
RegFiniteStepExists or #320 reach and fixed-step stops.

## Why the original step stays open

Take W = F = U = ∅, J containing just (∅,a) for a set a, E empty,
and D = [∅]. This is a depth-zero history with no conflict.
O(∅) = ∅, yet a is inferred outside U. Thus the premises cannot give
rule closure of U, even on the conflict-free branch. In a different
depth-zero history, F = U can already contain opposite signs.
Halt alone does not exclude conflict.

In the separate 07 entry, RegHaltInference gives inference at U and
(b ∈ G iff b ∈ U) for a fact inferred at a nonconflicting halted G.
It does not give b ∈ U. The original step needs all consequences and
set-member guards. No closed-U bridge was attempted. The
[typed step and trace](registrations.miz#L189-L245) additionally require
the database, exact instance relation including requirements, typed
states and correspondence on every move. Universe construction and
seed coverage remain open. The [original targets](type_registration_lemmas.miz#L58-L94),
including TypStrictGrowthBound and TypClosureTerminatesOrConflicts,
remain unchanged. Keep #39 open.

## Input identity

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification pin](../../docs/upstream-spec.md)
is `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[Chapter 16 §§16.2–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md),
[SRC-03 §17.7](types-registration.md#authority-and-selected-fragment)
and the [predicate notation limit at the pin](../foundation/README.md#authority-and-reuse).
The fixed prebuilt #254 imported comparator is attributed to
`8e2656332727cea9d1db689732bab06e8b6cd202` by supplied provenance.

The two entries below are [#320](https://github.com/aabaa/mizar-evo-formal/pull/320)
candidate `2c83eab2` captures. L is 02-history, foundation.registration_length.
A is 07-escape, foundation.registration_closure on the earlier comparator
`6a41df21970ca98c7549e5c134069dd03f91e567`. Lines are inclusive.
Byte offsets exclude the right endpoint. The saved rows and steps were
checked without replay. The candidate labels are supplied provenance.
Neither prior commit object is present in this checkout.

| Theorem | L row · lines · bytes | A row · lines · bytes |
| --- | --- | --- |
| RegHistoryAppend | 430 · 3307–3413 · [102829,106381) | 230 · 4420–4526 · [137109,140661) |
| RegHistoryAdvance | 431 · 3415–3435 · [106382,107339) | 231 · 4528–4548 · [140662,141619) |
| RegHistoryLength | 439 · 3812–3863 · [119500,121268) | absent |
| RegHaltInference | absent | 239 · 4925–4970 · [153766,155161) |

A lines 1–4919 match [#316](https://github.com/aabaa/mizar-evo-formal/pull/316)
candidate `f7a1e2c5`, 16-listing entry SHA-256
`eb0230caf1f89b740d6d29c4d52a211c47e66dad825e1ae595c96276105931db`.
All supporting files and the 633-line suffix match that manifest.
The 239-row pass is historical. Its standalone stdout is represented
only by its manifest digest here. The available 240-row A output
supplies the actual steps. Append and Advance match L byte for byte
in source and match in steps after mapping declaration and variable IDs.
A row 239 cites 226, 223, 190, 37 and 215. Neither that theorem nor
RegInferTransfer (190) is present in L.

## New comparisons

From the Formal root, the author used `python3 -B ../evidence/preflight.py`,
then `python3 -B ../evidence/compare.py CASE` once for each case below,
then `python3 -B ../evidence/audit.py`. All times are UTC, 2026-12-26.

| Case | Start–end | Wall / CPU seconds | Exit and observation |
| --- | --- | --- | --- |
| 01-endpoint | 21:21:39.428–21:21:45.357 | 5.929 / 5.927 | 1 · loaded only, `subset.source.unsupported_or_inconsistent` |
| 02-correction | 21:22:38.158–21:22:44.999 | 6.841 / 6.836 | 0 · 441 collected and indexed, Kernel schema 1, zero registration views, empty stderr |
| 03-seed | 21:22:50.154–21:22:56.198 | 6.045 / 6.053 | 1 · 441 collected, `kernel.theorem.unproved`, no indexed rows |

The sole correction kept the theorem and assumptions intact. It used
an explicit graph witness, separated the successor facts and projected
the enumeration. The diagnostic does not isolate a cause. All 440
earlier indexed rows match L exactly. All 153 prior proof blocks match
with entry variable IDs shifted by +1902 and imported IDs unchanged.
The new block uses the same push term in 430, 439 and `take`.

The control changes only line 9 from G to F. With empty W and F,
U = {a}, J = {(∅,a)}, E = [a] and D = [∅,{a}], one move adds a.
The seed does not halt. This hand example explains the expected
rejection independently of the diagnostic.

## Reproduction and custody

Use a fresh copy of `../evidence/prior/bound/evidence/02-history/package`.
Keep all ten supporting files and the entire entry through line 3863.
Append the [fragment](registration_endpoint.miz) verbatim with no separator
to `src/foundation/registration_length.miz` at lines 3864–3954,
bytes [121268,124322). The theorem starts at 3869. The comparison
used the following command from each copied package with absolute OUT
and PROBE paths. OUT holds the original empty stdin and the two streams.

```bash
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" foundation.registration_length indexed \
  < "$OUT/stdin" > "$OUT/stdout" 2> "$OUT/stderr"
```

| Artifact | SHA-256 |
| --- | --- |
| PROBE, `../evidence/prior/imported` | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| L entry | `ffd53b08ed3feed93f049cbeec3d08f5be20c322a94867fe2bbab6198a2d0b60` |
| 02-correction suffix | `e4bc34095eb38d1fbeaf33c0a371e9269216fca761ee797ca4a7369a23e03815` |
| 02-correction entry | `6034df45127517194c9e898c4ac956b7da81bf80849856d94b0ac58324d6ff05` |
| 02-correction stdout | `32ebd726e5cfd65202740f5e31042a27823a0d1e6684517021a4e882be9650a4` |
| External handoff `../evidence/aa39-raw.tar.gz` | `d1ae51edbb6f9a6bdce64d8bfce893fdd8f63fc2ad5671f6f31a3f1e9d94f46e` |

The handoff contains the three packages, source slices, assembly maps,
before/after manifests, original streams, timings, commands, supplied
prior data and 176-file RAW_SHA256SUMS. The binary is separate.
Shared packages and the prebuilt probe can mask common errors.
Unsigned author checks only. Independent [#63 root audit](../../CONTRIBUTING.md#independent-audits)
and owner disposition remain pending. No official-pin or local-only
check, solver, Algorithm or pilot execution, R generation, P ⇒ R
validation, reusable receipt, or changes to pin, Kernel, axioms, TCB,
Stage2 or HOLD.
