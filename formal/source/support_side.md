# From a static row's side read to the declaration bound

[TrStaticSideDependencies](support_side.miz) passed an isolated linked
development comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
SRC-06/v1 and FOL-01/v1. It checks the [step left by #361](support_event.md#where-the-guards-come-from)
**inside the origin witness for a static row**. For any k in a second
side read at that event, there is a row at k. Both k and every set key
j in any such row's dependencies belong to the side support. Every set
member of that support belongs to the static row's dependencies and the
frozen static support, and precedes declaration. Neither k nor j has to
be a direct static key.

This gives the direct-key case of [TrSupportTransitive](translation_lemmas.miz#L51-L54)
at D = direct and K = side, pointwise for **sets**, plus the transfer to
the enclosing static row. The original ranges over arbitrary supported
keys and [fol_subset](../fol/syntax.miz#L179-L183) quantifies over objects.
It and [TrDefinitionDeclarationBoundary](translation_lemmas.miz#L139-L145)
remain open.

## Guard scope

The following application to the original premise is by hand.

1. Keep one [introduction tuple](conditional_obligations.miz#L174-L191).
   Take its static support and bound at 180–181. For d in static_keys,
   [TrSupportDef](proof_obligations.miz#L65-L74) gives G, A, p, deps and
   origin at d. Keep all five together. Use the [#361 domain reasoning](support_event.md#checked-construction-and-remaining-stop)
   at this d for d in U and the graph of F.side_direct on U.
2. Instantiate [the last origin clause](staged_origins.miz#L142-L156)
   with this row, including **deps**. Inside its single choice of
   S, C, W, direct, side, stage and q, use the read at d, the support
   at 150 and the equation at 155–156. The only new definition,
   [TrRowSourcesDef](support_side.miz#L4-L10), abbreviates that entire
   equation with K, k, L renamed deps, x, B. It retains the stage and
   premise alternatives and uses the original [tr_premise](staged_origins.miz#L64-L68).
3. Apply the comparison to any read E at d and any k in E. E can be
   the value obtained by graph totality in #361. The goal-ID read at
   [185–188](conditional_obligations.miz#L185-L188) has a different
   guard. If E is empty there is no k to instantiate. Discharge only
   conclusions independent of the local choices when leaving each scope.

No earlier theorem is assumed. The comparison starts with the projected
clauses. It does not extract the tuple, open the guarded ledger law or
check their composition in the original module. The [existing stops](support_event.md#checked-construction-and-remaining-stop)
remain in force. No stopped route or earlier success was run.

## Checked argument

[Functional and Same](support_side.miz#L42-L57) use [graph functionality](../fol/syntax.miz#L219-L229)
at d in U to give E = direct. Support gives a fresh row at k and includes
k by its first alternative. For **each** matching child row, [Recorded](support_side.miz#L105-L125)
takes k, H, C, q, N, child_origin to witness the second alternative at j.
No identification of separately chosen child rows is needed.

[Carry](support_side.miz#L66-L94) works for any x in side. The exact
equation puts x in deps. Now take **d, G, A, p, deps, origin** in the
second support alternative, this time for static_keys. This gives x in
stat. The original bound applies to that same x. The caller specializes
the proved local implication at F.side_direct and L.declaration_event
under both Structure guards.

The two witness steps cite four and three atoms respectively.
[TvRowDependencyDef](../validation_support.miz#L4-L10) names just the
existential arm at each Boolean step. Each support equivalence uses
three atoms and the dependency equation uses four. Quantified
specialization and graph lookup are separate from [bounded propositional
checking][limit]. The final bound stays under implication, avoiding a
[repeated quantified assumption](../validation_inclusion.md#fixed-evidence).
This is a rule reconstruction under the pinned [predicate][pred],
[quantifier][quant] and [witness][scope] rules. The CLI gives no step trace.

## Comparison and independent review

Formal `c3ec0ce0ad5b23d44bda64dc048e2e11891e3d1e` plus the linked
entry, specification `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
comparison `b909a5faba5cb31877c17e0d6f6359db3972eb55`. Used the existing
[binary and lock](support_direct.md#sha-256) and [bounded offline command](resolution_witness.md#fixed-comparison-evidence)
on CPU 6. Each fresh package used the [manifest, lock, empty lib.rs and
two dependency slices](support_direct.md#inputs-and-prior-evidence)
without the old entry. Add the following files under src, preserving
the paths relative to formal. There are 17 definition blocks including
two Structures, one theorem and no open items.

* Prefix source/staged_origins.miz with `import ..fol.syntax;` and LF,
  then use lines 10–18, 40–52 and 64–68 of the owner file in order.
* Use validation_support.miz lines 1–10 only.
* Use source/support_side.miz unchanged or with one independent edit below.

Ran `cargo-mizar mizar verify --offline --locked` once each on 2026-12-28 UTC.

| Case | Change to entry | Start–end UTC | Exit |
| --- | --- | --- | ---: |
| side | None | 22:50:42.739183911–43.658356640 | 0 |
| event | 21, read E at k instead of d | 22:50:49.472931951–50.364065573 | 1 |
| direct | 16 and 32, pass direct instead of side to tr_row_sources in the statement and matching assumption | 22:50:50.373181595–51.255841566 | 1 |
| child | 26, require j in direct instead of j in side | 22:50:51.265119812–52.151438481 | 1 |

All stdout and positive stderr were empty. Each negative stderr was
`cargo mizar: formal: source.support_side: kernel.theorem.unproved`
followed by LF. Entry SHA-256 values in order

```text
4f9cfbe1749d935bc7ae75440d09303d458a8f7e935618e7990bd02d0c667136
2c2253dfc0618e8a157296d9b3e1d645f2af9e094bb66ad8ca10f8926ccbb089
36bb0fcf83cea929c5197eab6c3106452df8f6c637c011702e8262285e32e374
47cc41181b336f0258b601084eb33e9a41047d32e101448ef045077580b832ad
```

Hand counterexamples use ordinal sets U = declaration = 3, d = 2,
k = 1, j = 0, static_keys = {2} and empty W and stage. Give O one row
per event with dependencies ∅ at 0 and {0} at 1. All other row fields
are zero. Unspecified side reads are empty.

* **event** puts {1} at 1. At 2 let deps be empty. Then direct and side
  are empty and stat = {2}, so k misses side.
* **direct** puts {1} at 2 and takes deps = {1} there. Then side = {0,1}
  but stat = {1,2}. The altered equation loses 0 from deps and stat.
* **child** keeps that read and takes deps = {0,1} at 2. Now stat = 3.
  The original guards hold but j is outside direct.

A separate reviewer recorded predictions before seeing results, checked
the substitutions and reconstructed 32/32 package inputs by named Git
blocks. They checked 52/52 capture files, 17/17 fixed sources and the
validation definition separately. Both text audits corrected a trailing
delimiter in extracting the equation. Neither changed or reran a check.
Shared binary and captures leave build and capture errors possible.
No fresh rebuild, signed reproduction, admission, standalone local or
full check, pilot execution, R generation or P ⇒ R validation.

Local handoffs with SHA-256

```text
fb62e804cc6d3dbe47d87736b0456b5120823b9a1c5972a27cfc971518676035  /tmp/static-dependencies.hR5WDpUB.tar.gz
5b31c0e0bd988402d6ea583ae6d42436e00c261cdf5e6d45d8f49fe3bc8acd4a  /tmp/static-side-review.mcBGOZgU.tar.gz
```

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L294-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5460-L5497
