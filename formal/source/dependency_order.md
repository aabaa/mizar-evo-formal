# Four invalid dependency orders in SRC-02/v2

The bounded linked comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)
accepted all four [original statements](environment_examples.miz#L227-L241).
The comparison entries retain the exact formulas and module constructors.
The originals remain open in their file.

[EnvDependencyOrderDef](environments.miz#L217-L227) uses edges from importer
to dependency. Its [independent specification](environments.md#identity-and-explicit-environment)
draws on pinned [§12.1–3][modules] and [§23.3][packages]. The check concerns
the supplied order only. It does not establish artifact authenticity, visibility
or the existence of an order for every acyclic input.

* [EnvDependencyPrecedes](dependency_order.miz#L15-L39) projects the strict
  edge rule without assuming a length. In [the cycle](dependency_order.miz#L41-L69),
  B imports A but B is at 0 and A at 1. This requires 1 ∈ 0.
  [The self-edge](dependency_order.miz#L71-L94) requires 0 ∈ 0.
* [The omitted module](dependency_order.miz#L96-L115) belongs to the singleton
  module set. Exact coverage would require a pair in the empty order.
* [EnvOrderPositionUnique](order_position.miz#L51-L102) opens one length
  witness with its full matrix. Both reads are in the sequence graph, so
  both keys lie in that same length by the [graph shape and pair code](../foundation/collection_lemmas.miz#L115-L175).
  Only then can injectivity equate the positions. [Repeated A](order_position.miz#L104-L141)
  would give 0 = 1, contradicted by membership of 0 in 1.

The two general rules are additional lemmas. No old theorem was submitted.
Git history, issue and PR searches and saved reports yielded no earlier
verdict on these four. Screening excluded #367, #369–370, #373 and the
typed alpha result, the #371 certificate projection stop, #372's open
substitution and template histories, CoeCannotNarrow and SpcReflexive.

## Reproduction

Formal `a1abe71a84fd2935a11c2f41c9f151070a8e7152`, SRC-02/v2, SRC-01/v1.1,
FOL-01/v1 and LIB-01/v1. Specification `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
[proof scope][proof] and [notation caveat](environments.md#environments-and-resolution-src-02v2).
Comparison `b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`, development policy,
[six atoms][limit]. The [existing binary and lock](support_direct.md#sha-256)
matched. Build ID `70ab2d00e6d30c48ab3fd6327c20e947309faa63`.

Use the [manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence)
in a fresh isolated formal/ package per case. Map formal/ to src/. Copy
fol/syntax.miz lines 1–244, all of foundation/{integers,collections,data}.miz,
source/syntax.miz lines 1–6 and 263–273, source/environments.miz lines
1–5, 192–197 and 217–227 in order, inclusive with LF. These 93 definition
blocks contain no theorem. Add only the indicated entry under source/.
Run the [isolated offline command](coe_identity.md#reproduction-and-audit)
with CPU 5 in place of 4, including its unchanged Rust 1.99.1 metadata,
55 s CPU, 59 s wall and 2 GiB address space. The invocation was
`cargo-mizar mizar verify --locked --offline --message-format json`.

| Entry and independent edit | 2026-12-29 UTC start | Exit | Result |
| --- | --- | ---: | --- |
| dependency_order.miz before correction below | 14:43:14.654 | 1 | Source intake |
| dependency_order.miz as supplied | 14:43:34.236 | 0 | Three originals and edge rule |
| Remove `, fol_pair(env_module_b, env_module_a)` throughout | 14:43:43.607 | 1 | Unproved, only A imports B |
| Replace `{fol_pair(env_module_a, env_module_a)}` throughout with `fol_zero` | 14:43:46.569 | 1 | Unproved, no self-edge |
| From line 96 replace every `{env_module_a}` with `fol_zero` | 14:43:49.328 | 1 | Unproved, no module omitted |
| order_position.miz as supplied | 14:44:47.592 | 0 | Duplicate original and position rule |
| Only in lines 105–106 use `{env_module_a, env_module_b}` and `src_seq2(env_module_a, env_module_b)` | 14:44:57.716 | 1 | Unproved, distinct positions carry distinct modules |

The initial Valid claim was `(env_dependency_order(M, D, O))` and Present
was `(env_module_a in {env_module_a})`, without the two corresponding
`take` lines. The [collector][take] requires explicit witness introduction
in each proof block. The sole correction binds O and the singleton as
witnesses in those claims. The CLI gives no failing line or countermodel.

Stderr was empty. Stdout was one LF-terminated JSON line per case.
Replace UNIT with the entry stem for each control.

```jsonl
{"command":"verify","error":"formal: source.dependency_order: subset.source.unsupported_or_inconsistent","kind":"command_finished","schema_version":1,"success":false}
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: source.UNIT: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

## Audit boundary

A separate read-only reconstruction checked eight fixed Git blobs, all four
statements, both rule guards, the length matrix, 70 package inputs, seven
manifests, seven unchanged target metadata files and 56 raw records.
Preflight detected 12 statement mutations. File monitoring saw Cargo and
cargo-mizar, with two open events for each during the duplicate case and
one each otherwise. It cannot attribute concurrent opens to a process.
No rustc open was observed. Local archive `env-order.ZbwFijd1.tar.gz`
has 187 manifest entries and SHA-256
`6ee9f302f49b1eaf576f64f31e74b559d2e063499022d8befd8b77a85e360c69`.

The author audit shares the executable, metadata and captures. A fresh
reviewer reproduction and signed approval remain pending. No standalone
local check, build, solver, full run, formal admission, pilot execution,
R generation or P ⇒ R validation. All existing holds and pins remain.

[modules]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md
[packages]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/23.package_management_and_build_system.md
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[take]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3996-L4007
