# Allocated and unallocated Tracer errors

For [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), one of the
[two original error controls](../tests/tracer/refinement.miz#L13-L19)
passed a bounded linked comparison. Both are closed statements without
hypotheses. The original file is unchanged.

## RefineErrorShapeControl

The [proof](refinement_errors.miz) supplies `trc_blocked` and `fol_zero`
directly to the second disjunct of [TrcOutcomeDef](../tracer/values.miz#L114-L121).
This uses the last entry in the actual five-tag set. The
[constructor](../tracer/values.miz#L74-L96) and
[LibErrDef](foundation/collections.miz#L20-L23) give the outer pair
`fol_pair(fol_three, fol_pair(trc_blocked, fol_zero))`.

The [total left projection](../tracer/values.miz#L20-L27) retains the malformed
fallback. This pair has a witness, so [PcSupportPairFields](source/parsing.miz#L2193-L2231)
forces the left coordinate to be 3. The proof transports membership of 2
to that field. Equality with 2 would imply 2 ∈ 2. The [actual codes](fol/syntax.miz#L8-L27)
exclude this by successively excluding 0 ∈ 0 and 1 ∈ 1. This argument
needs no regularity assumption.

## RefineBadErrorControl

**Stopped before invocation.** By hand, `trc_error(fol_zero, fol_zero)`
cannot be Ok of any set. The first coordinates would identify 3 and 2.
For any proposed error witness, equality of the outer pairs identifies
their payloads. Equality of the inner pairs then forces the proposed tag
to be zero. In both steps the intersection of the members of Pair(a,b)
is {a} and their union is {a,b}, which recover both coordinates even
when a = b. Every allocated tag is a singleton, including the first,
`{src_external}`. The empty set is therefore absent from the enumeration.
Changing the inner tag to `trc_invalid` would give an actual outcome.

The missing comparison step is exclusion from the **five-element literal**.
The [membership rule][member] checks a listed element. The [description
rule][normalize] can unfold membership in a defined pair of objects.
I found no derivation here from membership in the original literal to
the five alternatives. I left the literal intact and supplied no extra
hypothesis. See [set enumeration][enum], [predicate guards][pred] and
[proof scope][proof] at the specification pin, with the existing
[notation caveat](source/syntax.miz#L1-L6).

## Prior outcomes and reproduction

Git history across refs, issue discussions [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)
and [#56](https://github.com/aabaa/mizar-evo-formal/issues/56) and PR searches
showed no prior result for these two closed claims. [#273's trials 05–06][old]
stopped on the general guarded error argument. The concrete witness above
uses neither that argument nor its general inversion. The two shape laws,
three accepted controls, empty-choice and support stops, [#376's two
controls](refinement_inputs.md), Plan, validation cuts and the
[certificate stop](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8171326014)
were excluded. No old target was rerun or used as a premise.

Formal `e33944ef15535bd50a5ad2189cb728236cbb70a4`, ASSURE-02/v1,
TR-03/v1, FOL-01/v1, SRC-01/v1.1 and LIB-01/v1. Specification
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. Development comparator
`b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`, unchanged [six-atom rule][limit].
The existing [executable and lock](source/support_direct.md#sha-256)
matched before and after.

Use the [manifest, lock and empty library](source/support_direct.md#inputs-and-prior-evidence)
in each isolated package. Paths below are relative to src/. Prepend the
specified import with one LF, then concatenate the inclusive source lines.

| Module | Source lines | Import |
| --- | --- | --- |
| fol/syntax.miz | formal/fol/syntax.miz 8–87 | None |
| foundation/collections.miz | formal/foundation/collections.miz 15–23 | `import ..fol.syntax;` |
| source/tags.miz | formal/source/syntax.miz 8–261 | `import ..fol.syntax;` |
| tracer/values.miz | tracer/values.miz 75–89, 93–96, 114–121 | `import ..fol.syntax, ..foundation.collections, ..source.tags;` |

For src/refinement_errors.miz replace line 4 of [the entry](refinement_errors.miz)
including LF with the following lines, in order, without separators.
The nine prerequisite proofs are checked in the same input. They discharge
the description obligations for the original TrcLeftDef and supply the
pair lemma. No prior comparison result is trusted.

1. formal/source/parsing.miz 46–56 and 2166–2550
2. tracer/values.miz 21–26
3. formal/source/parsing.miz 2558–2566
4. tracer/values.miz 27

Ran the [isolated command](source/coe_identity.md#reproduction-and-audit)
with CPU 5, 55 s CPU, 59 s wall, 2 GiB address space and the same cached
Rust 1.99.1 metadata. Invocation was
`cargo-mizar mizar verify --locked --offline --message-format json`.

| Input | Start UTC on 2026-12-29 | Exit |
| --- | --- | ---: |
| Complete entry | 15:25:34.723870 | 0 |
| Change `<>` to `=` on line 8 before assembly | 15:25:50.919108 | 1 |
| Deny the inhabited outcome alone | 15:25:51.890225 | 1 |

The last case uses entry lines 1–3, 6–7 and 9–21 only. On line 7
prefix the call with `not ` and remove the trailing ` &`. Append
`  thus thesis by Outcome;` and `end;`, each with LF. This omits the
projection dependencies. A preliminary cut ending at 20 lacked a closing
`end;` and was caught before invocation. Stderr was empty throughout.
Exact stdout with LF for success and for each rejection follows.

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: refinement_errors: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

A separate read-only reconstruction by declaration names checked six Git
blobs, the exact statement, both mutations, 24 package files, three input
manifests, three compiler metadata files and 24 raw records. Local archive
`/tmp/tracer-tags.PK7qFxtK.tar.gz` has 97 manifest entries and SHA-256
`9a23f8df137fe4f360b78455b955c697f8b0fe4bb8c25daa08e6f94740fdf32a`.
The audit shares the executable and captures. Fresh independent review
and signature remain pending. The CLI supplies no failing leaf. No standalone
local check, full run, build, solver, formal admission, pilot execution,
R generation or P ⇒ R validation. Pins and holds are unchanged.

[old]: https://github.com/aabaa/mizar-evo-formal/blob/200d9767fcceea828c8ac313dd9a11d9a8b8aa6a/formal/refinement_results.md
[enum]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#L368-L378
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[member]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7044-L7049
[normalize]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6734-L6779
