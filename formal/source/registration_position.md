# Two local registrations at one source position

The first bounded linked comparison accepted the exact SRC-03/v1
[TypExampleDuplicatePositionsInvalid](type_registration_examples.miz#L275-L277)
for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39). The
[proof](registration_position.miz) changes only the leading `open ` and
terminal semicolon to attach the proof block. The original file stays open.

## Why the order fails

[Pinned §17.1][activation] requires item-ordered activation.
[SRC-03](types-registration.md#obligations-activation-and-inhabitation)
represents local declarations by distinct ordinals. The last clause of
[TypOrderDef](registrations.miz#L100-L108) equates two registration keys
read at the same position in the same table. Both displayed pairs give
reads at 1. Their [conditional codes](registrations.miz#L14-L18) share
the outer tag. Equality of the payloads would identify IDs 0 and 1,
but 0 belongs to 1 and has no members. The proof uses the complete
order predicate, with both read guards, and opens the two pairs using
the [original set code](../fol/syntax.miz#L24-L27). It assumes no
activation, database validity or correctness receipt.

The search covered Git history across refs, GitHub issues and PRs, and
available saved comparisons. The earlier [activation](https://github.com/aabaa/mizar-evo-formal/pull/227)
result assumes a valid order. [Registration decoding](https://github.com/aabaa/mizar-evo-formal/blob/1b78181/formal/source/registration_decode.md)
does not check this table. [#374](dependency_order.md) tests module
positions and [#378](support_key.md) tests a missing row. No prior
theorem enters this package. The [named Structure fixture stop](environment_tags.md#screening-after-374),
[error control stop](../refinement_errors.md), typed ledger and
[support stop](../validation_support.md#stopped-original-proof-body) remain in force.

## Reproduction and evidence

Formal [#378](https://github.com/aabaa/mizar-evo-formal/pull/378)
`2b30fb7eda61f152924daa700ddc929f4fa96831`, FOL-01/v1 and SRC-03/v1.
Specification `22d63fd0673b9b00e589ef4c363f67ca350277ec` governs
[predicate guards][guards], [enumerations][sets] and [proof scope][scope].
Development comparison `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`, build ID
`70ab2d00e6d30c48ab3fd6327c20e947309faa63`. The [binary and lock](support_direct.md#sha-256)
matched before and after. The [six-atom limit][limit] is unchanged.

Use the [manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence)
in a fresh package per row. Map formal/ to src/ and concatenate these
inclusive ranges with original LF. The linked input contains 43 definition
blocks and one theorem by source count.

| File | Lines |
| --- | --- |
| fol/syntax.miz | 8–87, 95–99, 172–204, 213–244 |
| source/types.miz | 5, 16–19, 26–29 |
| source/registrations.miz | 4, 14–18, 100–108 |
| source/type_registration_examples.miz | 3, 5–6, 9–11, 17–31, 57–59, 66–76 |
| source/registration_position.miz | Entire entry, including [private definitions](../foundation/collection_lemmas.miz#L118-L128) |

Ran `cargo-mizar mizar verify --locked --offline --message-format json`
with [isolated directories and cached Rust 1.99.1 metadata](coe_identity.md#reproduction-and-audit)
on CPU 5, 55 s CPU, 59 s wall, 2 GiB address space. Each sed edit
starts from the complete entry. Times are UTC on 2026-12-29.

| Entry or edit | Start | Exit |
| --- | --- | ---: |
| Unchanged | 15:51:30.527403 | 0 |
| `18s/countable, fol_one/countable, fol_zero/` | 15:51:37.708232 | 1 |
| `17,18s/typ_demo_finite_countable/typ_demo_empty_finite/g` | 15:51:38.479755 | 1 |
| `32s/by Order, TypOrderDef;/by Order;/` | 15:51:39.440278 | 1 |

The first change assigns distinct natural positions 1 and 0. The second
leaves one key and one pair because enumerations are sets. Both give
finite injective graphs on precisely the local keys with no imports, so
the two negated statements are false. The third removes the citation
needed to derive injectivity. These predictions preceded verification.
The CLI identifies no failing proof step. Stderr was empty throughout.
The exact LF-terminated stdout for success and for each refusal was

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: source.registration_position: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

A separate reconstruction selected declarations by name from five Git
blobs and checked the statement and edits by scope. It matched 32 package
files, four manifests and four unchanged compiler caches. The read-only
audit checked all 32 raw records across the four invocations. Monitoring
observed cargo-mizar and Cargo opens and no rustc open.
Entry SHA-256 is `5c689412f84c8c794d7967abf816d33a53860ac7d33a5c517a68d581ef80e21f`.
Local archive `/tmp/registration-position.1uTVVNpl.tar.gz` has 101 manifest
entries and SHA-256 `ba3c4b28810212596be53b061ecb80983db39a5264ae58e5a91b29014a280098`.

The audit shares the executable, proof and captures. Fresh reviewer
reproduction and signature remain pending. No standalone local check,
build, solver, full run, formal admission, pilot execution, R generation
or P ⇒ R validation. Pins and holds remain unchanged.

[activation]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md#L32-L47
[guards]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[sets]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#L368-L378
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
