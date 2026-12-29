# A missing direct key in a one-row table

For [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), the
[linked comparison](support_key.miz) accepted one original SRC-06/v1
control, [TrNoMissingDependency](translation_examples.miz#L67-L68),
and one helper. The original remains open in place. Only the leading
`open ` and the statement terminator change for the proof block.

[TrSupportDef](proof_obligations.miz#L65-L74) requires an actual row
in O for each direct key d in D. In [TrSingleDirectKey](support_key.miz#L22-L48),
`Direct` takes D itself. The four support clauses, key membership and
five-field existential fit the [six-atom bound][limit]. The [membership
rule][join] supplies the row. Its entire value witnesses the [read][read]
in O. The table equation identifies that read with the only stored pair.
[Pair injectivity][pair] gives i = d even for equal coordinates.

The [original table](translation_examples.miz#L33-L37) has key 0.
The direct set {1} requires key 1, but 0 belongs to 1 and not to 0.
The specified K = 2 already contains both. This failure precedes
transitive closure and needs no ledger, ordering or truth premise.
See [source support](translation.md#proof-contexts-sequents-and-complete-bundles) and pinned [predicates][pred],
[enumerations][enum] and [proof scope][proof].

## Selection

Git history across refs, issue and PR searches and available saved
reports showed no earlier attempt at this one-row claim. In
[#357](../validation_support.md#stopped-original-proof-body) the
requested row exists in a two-row table and K omits its dependency.
That STOP was excluded, as were the earlier validation cuts, the
[refinement results][old], [two input controls](../refinement_inputs.md),
[error control and five-tag exclusion STOP](../refinement_errors.md),
empty-choice and support stops. [SRC-07 trials 11–15][unwind] already
attempted the continue and copy examples. The typed ledger and source
proof-plan stops remain in force. No previous theorem was included.

## Comparison and audit

Formal `51687dc418ee0ff97bcbfdfa72dc3d0a10851350`, FOL-01/v1 and
SRC-06/v1. Specification `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The development comparator matched `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`, build ID
`70ab2d00e6d30c48ab3fd6327c20e947309faa63`. The existing [binary and
lock](support_direct.md#sha-256) matched before and after.

Use the [manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence)
in a fresh scratch package for each input. Map formal/ to src/ and retain
LF in these inclusive ranges.

* fol/syntax.miz uses 8–19, 24–27, 29–51, 161–163, 172–204 and 213–244.
* source/proof_obligations.miz uses `import ..fol.syntax;` on one line,
  then 13–17 and 65–74.
* source/support_key.miz uses the [entry](support_key.miz) below.
  Its table copies translation_examples.miz 33–37. Both private functions
  copy [collection_lemmas.miz 118–128](../foundation/collection_lemmas.miz#L118-L128).

Ran `cargo-mizar mizar verify --locked --offline --message-format json`
with [this isolation and cached Rust 1.99.1 metadata](coe_identity.md#reproduction-and-audit)
on CPU 5, 55 s CPU, 59 s wall, 2 GiB address space. Each edit uses
`sed -n` on the complete entry independently.

| Entry or edit | Start UTC 2026-12-29 | Exit |
| --- | --- | ---: |
| Complete entry | 15:41:59.751246 | 0 |
| `1,48{23s/d in D/d in K/;27s/d in D/d in K/;29s/d in A/d in K/;p;}` | 15:42:07.494014 | 1 |
| `1,48{24s/i = d/r = d/;p;}` | 15:42:07.835461 | 1 |
| `51s/{fol_one}, fol_two/{fol_zero}, {fol_zero}/;p` | 15:42:08.180557 | 1 |

For the first mutation take a row at 0 with dependency field {1} and
D = {0}. K = 2 includes 1 without a direct read there. For the other
two take the original table and D = K = {0}. The row value is nonempty,
so it differs from its key. The empty dependency field contributes
nothing and support holds. These are hand counterexamples. The CLI
reports no failing leaf. Stderr was empty. Exact stdout with LF follows.

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: source.support_key: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

A separate read-only reconstruction by declaration name matched four
Git blobs, the original statement, three edits, 24 package files, four
manifests, four unchanged metadata files and 32 raw records. Preflight
corrected a blank line in the reconstruction after FolTwoDef. Monitoring
observed cargo-mizar and Cargo opens and no rustc open. Local archive
`/tmp/tr-key.5bC0xZJv.tar.gz` has 96 checked entries and SHA-256
`919aa8a0992107ef8954b9fa3998d3240f5e06b225772deae5a26f763136ef30`.

This audit shares the executable and captures. Independent reviewer
reproduction and signature remain pending. No standalone local check,
build, solver, full run, admission, pilot execution, R generation or
P ⇒ R validation. Pins and holds remain unchanged.

[old]: https://github.com/aabaa/mizar-evo-formal/blob/200d9767fcceea828c8ac313dd9a11d9a8b8aa6a/formal/refinement_results.md
[unwind]: https://github.com/aabaa/mizar-evo-formal/blob/f830b4ed868260a9d7ceae56b9cd04f3928eef5c/formal/source/algorithm_unwind.md
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[enum]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#L368-L378
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7113-L7155
[read]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7051-L7068
[pair]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6784-L6803
