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
