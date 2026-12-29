# An owner read outside the module set excludes a valid environment

The [bounded comparison](unknown_owner.miz#L46-L140) for
[#39](https://github.com/aabaa/mizar-evo-formal/issues/39) checked
[EnvUnknownOwnerInvalid](environment_examples.miz#L388-L391) with the
original binder order, both premises and conclusion. The original stays open.

## Selection

In the [SRC-01 examples](examples.miz#L359-L444), only
[the #369 statement](missing_root.md) assumes an empty node table.
The orphan case supplies two nodes and needs a parent argument. The
unsupported and alternatives cases already supply a stored row and
need a shape exclusion. Neither positive fixture follows from nonemptiness.
None of the [11 validation targets](../validation_lemmas.miz) binds a
SrcInput or tests a root. No distinct closed dependency emerged.

The SRC-02 owner condition is independent. The search of Git refs,
GitHub issues and PRs, and available saved cases found no prior verdict
for this read or its module-membership implication. The stopped
EnvMalformedRoleEntryInvalid needs role-pair decoding. This proof uses
the separate owner clause directly. No earlier theorem was submitted.

## Argument

[EnvEnvironmentDef](environments.miz#L229-L250) requires **every** read
of d with value m in the owner graph to give both membership of m in the
module set and a natural external key. [Fields](unknown_owner.miz#L51-L74)
specializes that entire implication and takes m itself as the home module.
The original nonmembership contradicts this witness.

[Indexed and Typed](unknown_owner.miz#L76-L140) adapt the
[#367 guarded instance](inventory_unique.md#how-the-cuts-close).
The object X identifies a single typed environment. Its eleven selectors
instantiate the complete field matrix. The three membership patterns
select E, then d, then m. Each follows from reflexivity by
[LibMembersDef](../foundation/collection_lemmas.miz#L118-L122).
Only private abbreviations were added. No assumption about a chosen
environment, exported symbol or accepted input enters the theorem.

## Bounded linked check and audit

Formal `df3ede889c47223320bcf87b3ffccd36c15d6154`, SRC-02/v2,
SRC-01/v1.1, FOL-01/v1 and LIB-01/v1. Specification
`22d63fd0673b9b00e589ef4c363f67ca350277ec`,
[predicate guards](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442),
[proof scope](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321)
and [notation caveat](environments.miz#L1-L5). Comparison processor
`b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`, existing Rust 1.99.1
[binary and lock](support_direct.md#sha-256), development policy.

Use the [manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence)
in each fresh package. Map formal/ to src/. Copy fol/syntax.miz through
244, source/syntax.miz through 593, source/environments.miz through 250
and all of foundation/{integers,collections,data}.miz. These six files
contain 198 definition blocks and no theorems. Add source/unknown_owner.miz
as supplied or apply one edit below. Ran the [bounded command and
environment](resolution_witness.md#fixed-comparison-evidence) with
`--cpu-list 4`, 55 s CPU, 59 s wall, 2 GiB address space and
`cargo-mizar mizar verify --offline --locked`.

| Entry | UTC on 2026-12-29 | Exit | Observation |
| --- | --- | ---: | --- |
| Original, template above package | 05:53:33.635–33.652 | 1 | Cargo metadata, no theorem checked |
| Original, isolated package | 05:53:44.394–50.170 | 0 | Accepted |
| `48s/E.modules/E.roots/` | 05:53:54.853–54:00.832 | 1 | An owner may be a dependency outside the roots |
| `48s/E.owners/E.roles/` | 05:54:01.163–07.399 | 1 | A role read gives no owner |
| `103s/EnvEnvironmentDef, //` | 05:54:07.731–13.457 | 1 | Missing connection to the field matrix |

The first parent manifest had no targets. The isolated copy put templates
beside the package and retained all ten package files byte for byte.
All stdout and the successful stderr were empty. Each control had just
`cargo mizar: formal: source.unknown_owner: kernel.theorem.unproved`
and LF on stderr. The reasons above are predictions, with no leaf trace
or countermodel from the CLI.

Separate read-only reconstruction checked ten original Git blobs,
the statement, reverse substitution of the eleven fields, all four
selector lists, the edits, 50 package files, five manifests and 25 raw
captures. Local archive `env-owner.sHP6QPVO.tar.gz` has 118 verified
manifest entries and SHA-256
`52a6597bd8c0479275bcc55382ce97e9944da6765fe0baed2d9a5828e7b037b4`.
The audit shared the binary and captures. Fresh reviewer reproduction
and signed approval remain pending. No standalone local check, ordinary
admission, pilot execution, R generation or P ⇒ R validation.
