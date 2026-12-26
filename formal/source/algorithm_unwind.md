# Unwinding scalar continuations under [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The [SRC-07/v1 comparison entry](algorithm_unwind.miz) proves one original
[example](algorithm_examples.miz#L54-L57) and eight supporting theorems on
comparison processor #254. **No additional target in
[algorithm_lemmas.miz](algorithm_lemmas.miz) closes.** The
[earlier update proof](algorithm_update.md) retains its own scope.

## What the proofs establish

In [AlgUnwindStepDef](algorithms.miz#L290-L301), a pending command and a
loop carry different handlers. A break discards the pending command and
remains a break. The loop then consumes it and passes normal status to
the outer continuation. Continue also discards the pending command, but
the loop reactivates its saved command. Neither path evaluates a guard.

[AlgBreakAcrossCommand and AlgContinueAcrossCommand](algorithm_unwind.miz#L296-L395)
construct both successive outputs for **any** assignment on G, pending
command u, saved loop command l and outer continuation h. The middle
configuration has command skip, the loop frame and the incoming status.
The second judgment uses those same components. Both output codes use
the original assignment as witness f, with every read equivalent in both
directions, even for keys outside G. These are two applications of the
mathematical unwind relation. No formation or reachability premise for
the stack has been inferred.

| Zero-based row | Result and proof dependencies |
| ---: | --- |
| 85 | Changing the current command leaves the relation invariant by row 84. |
| 88 | The two private predicates at 86–87 name the exact command and loop alternatives of 84. These are the only new definitions. |
| 89 | Given the loop frame and the specified normal output code, supply the saved command and tail as loop witnesses. |
| 90 | [AlgExampleBreakDoesNotAddNegatedGuard](algorithm_unwind.miz#L200-L223) instantiates 89 with the original while code and constructs the output. No extra premise. |
| 91–92 | Given the frame, status and output equations, construct the loop restart or command dispatch witnesses. Rows 89, 91 and 92 use definitions 84, 86 and 87. |
| 94–95 | Apply 92 followed by 89 or 91. Both start with the exact assignment predicate at 93. |
| 96 | Every unwind input status is normal, broken or continued by 84. This restricts the incoming status only. |

There is no checked inversion of arbitrary configuration or frame codes
here. Preservation for the constructed paths leaves universal output
inversion, empty-stack exclusion, the write-to-continuation proof,
AlgImmutableFrame and AlgScopedExit open. The full step judgment also
requires the interpretation, context, assignment and active-step cases
in [AlgStepDef](algorithms.miz#L303-L313). No typed wrappers were replaced.

## Source identity

Formal parent `478ade31150b3a50ebb0f1a060f51cf4d576a165`, tree
`62654abef936c595215a094d79bc04a937ef8e44`, over
`94a252c69d40df8a67623819ed0169b890e5fdd4`. The 14,904-byte entry has
SHA-256 `3a74cdd8ccb165c57defa6a9aa895c8ccbd93f219820b89e9bdb9dd59cce5403`.
Ranges below are zero-based half-open bytes. The example omits the
leading `open ` and moves the terminator after the proof.

| Original source | Original bytes | Entry bytes |
| --- | --- | --- |
| algorithm_flow.miz L5 | [297,318) | [169,190) |
| algorithms.miz L21–120, tags | [835,2689) | [191,2045) |
| algorithms.miz L157–167, while and skip | [3586,3872) | [2045,2331) |
| algorithms.miz L241–252, configuration and frame | [6473,6763) | [2331,2621) |
| algorithms.miz L290–302, unwind | [9241,9893) | [2621,3273) |
| algorithm_examples.miz L54–57 | [2415,2666) | [5739,5990) |
| ../fol/semantics.miz L54–59, assignment | [1916,2118) | [9369,9571) |

The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 13, 16 and
[20 §§20.1–3](algorithms.md#authority-and-bounded-fragment).
The [predicate syntax limitation](algorithm-review.md) still applies.
The only processor used was the supplied comparison
`8e2656332727cea9d1db689732bab06e8b6cd202`, prebuilt `imported` SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

## Linked author comparison

Trial 33 used the [formal package layout](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
of update17 with the full unchanged fol/syntax.miz, empty src/lib.rs,
Cargo.toml and Cargo.lock. Its sole entry was src/source/algorithm_unwind.miz.
From that package with offline Cargo, one job, single-threaded Rayon and
OpenMP and hidden GPUs, the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" source.algorithm_unwind indexed </dev/null
```

Trial 33 started 2026-12-26 16:05:29 UTC, took 0.507 s and returned 97
items, Kernel schema 1, zero registration views and empty stderr. Stdout
SHA-256 `ddc003fb71224338bb9361628bd27c94a36f17ee8dbc11403dcb59ed9d705268`.
Trial 38 changed only line 306 to keep broken status after the loop.
That would propagate a consumed break to the outer continuation. The
Kernel rejected the altered proof. This control gives no proof of
distinct tag codes or determinism.

The 38 distinct packages had matching before/after manifests.
P denotes exit 0 as above. I denotes exit 1 at intake with
`subset.source.unsupported_or_inconsistent` and U denotes exit 1 with
`kernel.theorem.unproved`. Counts follow the verdict in trial order.
An unproved result identifies no failing leaf.

| Trials | Entry or question | Results |
| --- | --- | --- |
| 01–02 | Pick context via finite adjoin, direct equality then representative | U122, U122 |
| 03–05 | Fresh graph with explicit domain law, union, private key predicate | I, U69, U70 |
| 06–07 | Fresh read witnesses with two graph cuts | U67, U67 |
| 08–10 | Frame coordinates by injectivity and two pair codes | I, U65, U65 |
| 11–12 | Original continue example, branch and output witnesses | U86, U86 |
| 13–15 | Original copy example, projection, direct citation and guards | I, U63, I |
| 16–18 | Configuration coordinates by injectivity, layers and local split | I, U64, U64 |
| 19–21 | Static loop exit set, membership and set witness | I, U80, U80 |
| 22–25 | Command irrelevance, loop break construction, explicit slots, original break example | P86, U90, P90, P91 |
| 26–30 | Restart construction, explicit slots, command dispatch, break and continue chains | U92, P92, P93, P95, P96 |
| 31–33 | Normal write composition with two transfer proofs, then independent status projection | U98, U98, P97 |
| 34–37 | General output store and empty stack, two proofs each | U98, U99, U98, U98 |
| 38 | Invalid break output | U97 |

The Pick trials used the original union and assignment definitions.
Trials 01–02 included the complete 37,753 bytes of finite_adjoin_full.miz
from `5e2f0c6353645a4f20504cfc69c5f256a5348996` before the new fragment.
Its historical 119-item check on `6a41df21970ca98c7549e5c134069dd03f91e567`
supplies no #254 proof. The intended construction adds the pair (a,v) to
g at a fresh natural key. Finite context extension, the whole extended
assignment and its read laws remain unproved here. No Pick truth,
substitution, AlgPickPreCorrect or update uniqueness result follows.
Neither prior package was run alone.

The [#63](https://github.com/aabaa/mizar-evo-formal/issues/63) author
handoff in `evidence/author` retains packages, source spans, invocations,
raw streams, manifests, UTC timings, patch and commit identities. The
linked proofs depend on the comparison Kernel and its foundation.
No official-pin or local-only check, build, solver, Algorithm execution,
R generation, P ⇒ R validation or qualification. Independent root audit
remains pending.
