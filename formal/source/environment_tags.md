# SRC-02/v2 module identities and conflicting role reads

For [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), one bounded
linked comparison checked two original formulas and one new lemma.
The [original file](environment_examples.miz) remains open and unchanged.

* [EnvLocalExternalSeparated](environment_tags.miz#L578-L613) preserves
  [all four unrestricted sets](environment_examples.miz#L261-L263).
  Equality of the codes would identify the first coordinates of the
  [outer pairs](environments.miz#L17-L37). Even equal source/module
  and occurrence/key values cannot identify the tags.
* [EnvCoreRolesAreSingleValued](environment_tags.miz#L651-L721) keeps the
  [original typed guard and read](environment_examples.miz#L383-L386).
  [Functionality](environments.miz#L245-L249) at the same key would
  identify Object and Eq. The proof instantiates the complete environment
  definition on one typed owner using the [field technique](unknown_owner.md#argument).
  It uses neither the stopped malformed-row argument nor an assumed
  signature interpretation. Different keys may still share a role.

[EnvTagDistinctions](environment_tags.miz#L28-L576) derives both inequalities.
Starting with the empty Free tag, singleton formation preserves inequality
because equal singletons have the same member. Lift tracks distances one
and three through Object (28) and Eq (31). Shift continues the adjacent
pair through Local (68) and External (69). The 69 links use the actual
[FOL](../fol/syntax.miz#L29-L87), [source](syntax.miz#L8-L261) and
[environment](environments.miz#L7-L25) constructors. No induction,
regularity premise or prior comparison theorem enters the check.
All seven auxiliary definitions are private. See the [identity and roles
contract](environments.md#identity-and-explicit-environment), its pinned
[authority and limits](environments.md#authority-and-supported-constructs)
and [proof scope][proof].

## Screening after [#374](dependency_order.md)

The four order cases and both order lemmas, the earlier local identity
and scope results [#263](https://github.com/aabaa/mizar-evo-formal/pull/263),
the [owner](unknown_owner.md) and [root](missing_root.md) results and
[malformed role STOP](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8171912202)
were excluded. Git refs, issue and PR searches and available reports
yielded no earlier verdict for the two selected statements.

[EnvNoImplicitRootWidening](environment_examples.miz#L215-L216) would
require a root reaching A despite empty roots. Its exact named fixture
stopped before proof. The [reference check][result] requests a
[primitive result][primitive] for a functor, whereas
[EnvExtraExampleDef](environment_examples.miz#L113-L126) returns
SrcEnvironment. The CLI supplies no failing location. The same boundary
applies to the named wrong-order, duplicate-namespace, missing-dependency
and undeclared-re-export cases. None was retried or replaced by a field
hypothesis.

[Exact closure](environment_examples.miz#L243-L250) needs actual finite
enumerations and positive paths. Excluding unrelated C needs an argument
about the last edge of every possible path, including the zero-edge case.
No supplied order proves either. The [two-owner resolution
boundary](resolution_witness.md#connection-to-the-original-statement-by-hand)
also remains. No premise or verdict was added for these branches.

## Reproduction and audit

Formal `76e579a4c363466b63375184ce57508593ef818e`, SRC-02/v2, SRC-01/v1.1,
FOL-01/v1 and LIB-01/v1. Specification `22d63fd0673b9b00e589ef4c363f67ca350277ec`
with the [notation caveat](environments.md). Development comparison
`b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`. Existing Rust 1.99.1
[binary and lock](support_direct.md#sha-256) matched before and after.
Build ID `70ab2d00e6d30c48ab3fd6327c20e947309faa63`.

Use the [manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence)
per isolated package. Map formal/ to src/. Copy fol/syntax.miz through
244, source/syntax.miz through 593, source/environments.miz through 250
and all of foundation/{integers,collections,data}.miz, inclusive with LF.
These are 198 definition blocks and zero theorems. Add only
[source/environment_tags.miz](environment_tags.miz), SHA-256
`fea7d6b081495fc18dc6b00bfd4069f7d1f171439f532386b2bb400eb63961ce`,
with at most one change below. For the separate failed fixture use the
archived empty.miz as source/empty_roots.miz instead, plus source/examples.miz
lines 1–3 and 17–20. The fixture copies environment_examples.miz lines
5–14, 20–29 and 113–127 with its exact theorem.

Ran the [isolated command](coe_identity.md#reproduction-and-audit) with
CPU 5, 55 s CPU, 59 s wall, 2 GiB address space and cached compiler metadata.
Invocation was `cargo-mizar mizar verify --locked --offline --message-format json`.

| Case | Start UTC on 2026-12-29 | Exit | Result |
| --- | --- | ---: | --- |
| Empty roots | 14:52:26.799 | 1 | Unsupported application |
| Initial tag proof | 14:56:34.736 | 1 | Unproved |
| Supplied tag proof | 14:57:22.548 | 0 | Accepted |
| `580s/env_external_id/env_local_id/` | 14:57:48.487 | 1 | Unproved, identical coordinates allowed |
| `654s/src_eq/src_object/` | 14:57:55.089 | 1 | Unproved, repeated identical read allowed |
| `694s/EnvEnvironmentDef, //` | 14:58:01.872 | 1 | Unproved, missing field law |
| `567s/, EnvExternalTagDef//` | 14:58:08.271 | 1 | Unproved, missing last tag link |

Initially lines 46–49 were just
`    thus thesis by Given, Carry, LibMembersDef, EnvApartDef;`.
Three wrap predicates and four equality atoms exceed the [six-atom
bound][limit]. The single correction first projects the two inequalities
as Before. The CLI identifies no proof step or countermodel. All stderr
streams were empty. Exact stdout forms with final LF follow.

```jsonl
{"command":"verify","error":"formal: source.empty_roots: checker.unsupported-application","kind":"command_finished","schema_version":1,"success":false}
{"command":"verify","error":"formal: source.environment_tags: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
```

Read-only reconstruction checked nine Git files, three original statements,
the singleton chain, all eleven fields and four selector lists, 71 package
inputs, seven manifests, seven unchanged target metadata files and 56 raw
records. Monitoring saw Cargo and cargo-mizar opens and no rustc open.
It cannot attribute concurrent opens. Local archive
`src02-screen.KYcWG09Z.tar.gz` has 201 manifest entries and SHA-256
`887dd4668f33bf36cc3264327036cf53dd42206386ea6fdc6e539fb8eac62e42`.

This author audit shares the executable, metadata and captures.
Fresh reviewer reproduction and signature remain pending. No standalone
local check, build, solver, full run, ordinary admission, pilot execution,
R generation or P ⇒ R validation. All pins and holds remain unchanged.

[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[primitive]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L521-L526
[result]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L655-L680
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
