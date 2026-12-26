# Single-store writes for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**One of the eleven SRC-07/v1 targets has a linked comparison proof.**
[AlgUpdateExists](algorithm_update.miz#L293-L306) checks at index 71 of 74.
[AlgUpdateUnique](algorithm_lemmas.miz#L11-L13) and the other nine remain
open. The original declarations and library are unchanged.

## Argument and limits

[AlgWriteAssignment](algorithm_update.miz#L79-L291) separates the old rows
away from x and adds the code of (x,v). Since x belongs to G, both kinds
of rows have keys in G. The proof keeps G itself throughout. The guard
`w in {i, w}` supplies the second set witness even on the diagonal.
Inverting the pair codes yields an exact row test. At x the new value
supplies totality and is the only possibility. Elsewhere the old graph
supplies both totality and functionality. Old values lie in D by the
assignment condition and the new one by hypothesis. The resulting graph
therefore witnesses the original update, including its forward frame.

[AlgUpdateWithReads](algorithm_update.miz#L308-L337) constructs **one**
successor with a bidirectional frame for every other key in G, exactly v
at x and no rows outside G. This is a frame for that witness. For **any**
legal successor, [AlgUpdateValue](algorithm_update.miz#L339) excludes stale
values at x and proves that the same input can yield that successor for
another proposed value iff the values agree. The [in-place and repeated
write laws](algorithm_update.miz#L61-L75) cover a value already stored.
These five supporting results count separately from the original target.

The remaining uniqueness argument is informal. At a different key,
totality gives an old row. Both successors must contain it, so functionality
forces agreement. At x both store v. Graph shape and extensionality then
give equality. Trials 11–12 attempted this transfer and reverse preservation.
Trials 13–14 tried inclusion of the constructed graph into an arbitrary
successor using only forward preservation. The checker reported no failing
leaf. Neither route establishes uniqueness here. No Pick extension, execution
trace frame, semantic substitution or soundness claim follows.

## Exact inputs

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [comparison entry](algorithm_update.miz)
has SHA-256 `75fb2bebcaae92ea71ba234cbe39f772a67300ac75d908a0b6000cb0ededeb7f`.
Offsets are zero-based half-open bytes. Remaining bytes are the header,
spacing and authored proof text. The original target drops only the leading
`open ` and moves the terminator after the proof.

| Source | Source bytes | Entry bytes |
| --- | --- | --- |
| algorithm_flow.miz, syntax import | [297,318) | [156,177) |
| Put 08, private pair code | [37753,38131) | [177,555) |
| Put 08, separation, write and graph helpers | [38284,39143) | [555,1414) |
| ../fol/semantics.miz, FolAssignmentDef | [1916,2118) | [1414,1616) |
| algorithms.miz, AlgUpdateDef | [5777,6070) | [1617,1910) |
| algorithm_lemmas.miz, AlgUpdateExists | [858,1014) | [9519,9675) |

Put 08 is the supplied #217 family `map_put_full.miz` from
`dafff4973e197a1d7206656768884482082cc28b`, SHA-256
`69ee0ae09d97e8e598b1aa941e70c44e5d53fdb649e204a74c2e15832ed3776c`.
All 15 transfers matched manifest SHA-256
`96108308b47cbc55f41ebd1aa60521ca199ce2e595632061eb6e31b2a1637f3c`.
The prior 135-item result on `6a41df21970ca98c7549e5c134069dd03f91e567`
is historical. Trials 01–02 included the full 60078 bytes before new
items. The successful construction specializes the graph proof to G with
the exact private definitions above. It assumes no Put theorem and gives
no new credit for the dependency. No old entry was run alone.

## Linked author observations

The [language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 13, 16 and
[20 §§20.1–3](algorithms.md#authority-and-bounded-fragment).
The [pin review](algorithm-review.md) records predicate syntax failures.
Only the supplied #254 comparison `8e2656332727cea9d1db689732bab06e8b6cd202`
was used, prebuilt `imported` SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Trial 17 used vocab07 Cargo.toml, Cargo.lock and empty src/lib.rs, the
complete formal/fol/syntax.miz and this entry under src at their relative
paths below formal. From that package, with offline Cargo on PATH, one job,
one Rayon and OpenMP thread and GPUs hidden, the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" source.algorithm_update indexed </dev/null
```

Earlier entries used `foundation.algorithm_update`. Times are UTC on
2026-12-26. Pass means exit 0, Kernel schema 1, zero registration views
and empty stderr. Failures exited 1 with `subset.source.unsupported_or_inconsistent`
at intake or `kernel.theorem.unproved` after collection.

| Trial | Start | Items | Result |
| --- | --- | ---: | --- |
| 01 domain | 15:39:54 | — | intake |
| 02 map | 15:40:06 | — | intake |
| 03 frame | 15:40:38 | — | intake |
| 04 away | 15:40:50 | 63 | unproved |
| 05 row | 15:40:58 | 63 | unproved |
| 06 repeat | 15:41:24 | 64 | pass |
| 07 write with adjoin | 15:42:10 | 103 | unproved |
| 08 fixed domain | 15:42:22 | 102 | pass |
| 09 separate graph application | 15:42:57 | 104 | unproved |
| 10 direct existence | 15:43:18 | 102 | pass |
| 11 uniqueness | 15:43:47 | 108 | unproved |
| 12 retained row | 15:44:13 | 103 | unproved |
| 13 minimal graph | 15:45:07 | 78 | unproved |
| 14 transfer | 15:45:26 | 74 | unproved |
| 15 writable set frame | 15:45:51 | 73 | unproved |
| 16 exact reads | 15:46:16 | 73 | pass |
| 17 value | 15:47:07 | 74 | pass |

The #63 author handoff under `evidence/author` retains packages, slice
maps, UTC intervals, environments, exits and both raw streams. All input
manifests matched after checking. Three in-memory byte controls rejected
missing graph, value-domain and key guards. These were identity checks only.
The proof relies on the comparison Kernel and its foundation. No official-pin
or local-only check, build, solver, Algorithm run, R generation, P ⇒ R
validation or qualification. Independent root audit remains pending.
