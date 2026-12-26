# Restoring a scalar assignment

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · SRC-07/v1 · unsigned author comparison

**One new helper, zero new original targets.** The linked comparison
checked [AlgRestoreTest](algorithm_restore.miz#L10-L19) at index 70 of 71.
It uses the exact hypotheses of [AlgUpdateExists](algorithm_lemmas.miz#L15-L17).
Given an assignment g on G, a key x in G and a value v in D, it constructs
one successor h with all of the following properties.

* The original update relation holds from g to h with value v.
* For every set key and value, the new rows are exactly the old rows on
  G away from x, together with (x,v). This covers queries outside G too.
* Some value w permits the reverse update from h to **g itself**.
  Exactly one does. For every set w this reverse update holds iff g
  stored w at x.

[PR #269](https://github.com/aabaa/mizar-evo-formal/pull/269) already
established existence and the single-write read law. Those receive no new
credit. The new result is restoration with the same witness and the unique
restoring value. [AlgRestorableDef](algorithm_restore.miz#L2-L6) privately
names the existential reverse update. No original definition changed.

## Argument and limits

Use the concrete graph from AlgWriteAssignment. Inverting its pair codes
[recovers the old row](algorithm_restore.miz#L36-L59) at every retained key.
This gives the frame clause for the reverse update. The old assignment
puts its old value in D. Conversely, any write back to g must store that
value at x by [AlgUpdateDef](algorithms.miz#L217-L223). Totality of g
supplies a witness and functionality of g identifies any two such values.
This includes a write that leaves the value unchanged.

For a hand boundary check take G = D = {0,1}, g storing 0 at both keys,
x = 0 and v = 1. Key 1 still reads 0. At key 0, retaining the stale row
would violate functionality, and using the new read to restore g would
require g to store 1 there. Dropping x in G also fails for G empty,
g empty, D = {0} and x = v = 0. Three in-memory mutations of the
statement failed byte identity checks only. No negative processor run.

The theorem selects h. [AlgUpdateUnique](algorithm_lemmas.miz#L11-L13)
asks about **two arbitrary successors** and stays open. The other nine
targets beyond the update pair also stay open, including AlgImmutableFrame
over reachable configurations, AlgScopedExit and both precondition laws.
No old-state expression evaluation, interpretation validity, substitution,
Pick or typed VC premise is discharged. [PR #272](https://github.com/aabaa/mizar-evo-formal/pull/272)
covers separate unwind paths. Neither those paths nor a two-write
commutation proof are dependencies.

## Exact linked input

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
[Specification](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
Chapters 13, 16 and [§§20.1.2–4](algorithms.md#authority-and-bounded-fragment).
The pin's [syntax gap](algorithm-review.md) remains.
[Comparison #254](https://github.com/aabaa/mizar-evo/pull/254) used
`8e2656332727cea9d1db689732bab06e8b6cd202` and its built-in foundation.

Use the #269 trial 17 package layout with the vocab07 Cargo.toml,
Cargo.lock and empty src/lib.rs (identical to Put 08), and the **full**
parent [syntax.miz](../fol/syntax.miz) at src/fol/syntax.miz.
Build the text of src/source/algorithm_restore.miz by joining these
inclusive line slices, retaining line endings and inserting one LF
between slices.

| Source | Lines | Byte offset |
| --- | --- | ---: |
| [#269 algorithm_update.miz](https://github.com/aabaa/mizar-evo-formal/blob/478ade31150b3a50ebb0f1a060f51cf4d576a165/formal/source/algorithm_update.miz) | 3–59 | 0 |
| Same source | 77–291 | 1755 |
| [New suffix](algorithm_restore.miz) | 1–146 | 8680 |

The first slice includes the original [assignment](../fol/semantics.miz#L54-L59)
and update definitions. The second rechecks AlgWriteAssignment by source
at row 68. No open theorem or reusable proof artifact enters the package.
The suffix alone has no standalone verdict.

From the saved package with the environment in result.json, offline
and single-worker, case 06 ran

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.algorithm_restore indexed </dev/null
```

2026-12-26 18:27:24.183526–18:27:24.933365 UTC. Exit 0, 71 collected,
Kernel schema 1, zero registration views, indexed proof steps at 70,
empty stderr.

| Asset | SHA-256 |
| --- | --- |
| Prebuilt imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| #269 source | `75fb2bebcaae92ea71ba234cbe39f772a67300ac75d908a0b6000cb0ededeb7f` |
| Suffix | `3dc2daa730a0fd6837eea87a1199d5198fc2c7539a84469d1b653e9bbcf38539` |
| Entry | `09faf9f25c875cbabc0db38e77d21b7d9da3bbcb5f38fe306b98f712b904bb1d` |
| Stdout | `7f2e40ba3bbb3d9f2b695461c372fdf3d771c2bfe1d11c718a1493bbce7db0b7` |

## Attempts and custody

Six distinct inputs, with no replay. All failures exited 1.

| Cases | Observation |
| --- | --- |
| 01–02 | Two successive concrete writes, then an explicit intermediate update. Both stopped before collection at `subset.source.unsupported_or_inconsistent`. The proof blocks lacked the explicit witness required by the [comparison profile](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4020-L4027). Route stopped. |
| 03–04 | Reverse update test. 03 collected 70 and returned `kernel.theorem.unproved`. Separating the range and the two implications passed at 70. Superseded by 06. |
| 05–06 | Added explicit read, existence and uniqueness clauses. 05 collected 70 and returned `kernel.theorem.unproved`. Naming the existential and separating the two old reads passed at 71. Neither Kernel failure identified a leaf. |

The local algorithm-restore-research archive preserves original bytes,
probe sources and historical build metadata, packages, slice maps,
drivers, argv, environment, UTC intervals, exit codes, streams and hashes.
Shared probe or fixture defects remain possible. Independent root audit
and Draft review are pending. No official-pin check, rebuild, Algorithm
execution, reference generation, P ⇒ R validation or admission result.
No pin, Kernel, TCB, axiom or HOLD changes.
