# PcInventoryUnique at the original typed guard

The [final equality](inventory_unique.miz#L11-L137) passed the bounded
linked development comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).
The [original statement](parsing_lemmas.miz#L6-L8) uses a mixed binder
segment. As in [#366](inventory_projection.md), the checked statement
nests the set binders inside the SrcInput binder, in the same order.
It assumes exactly `src_input(I) & pc_inventory(I, U) & pc_inventory(I, V)`
and concludes **U = V**. The original file remains open and unchanged.

## How the cuts close

* [Fields](inventory_unique.miz#L16-L54) checks the projection implication
  and applies it to Data to get Joint. Lengths retains the entire
  projection at the byte length d, token length m and independent lengths
  n and p. The four singleton memberships bind these witnesses.
  Compare specializes [rigidity](inventory_rigidity.miz#L600-L601)
  in the order A, n, B, p, m. At U and V its required
  `pc_listings(U, n, V, p, m)` is present in Lengths. Same proves the
  equality with U as witness. No length equality is assumed.
* [Indexed](inventory_unique.miz#L56-L127) uses an object X. The only new
  private predicate [pc_inventory_calls](inventory_unique.miz#L3-L9)
  requires a **single** SrcInput equal to X with all three original
  calls. Every selector is applied to a typed owner. No conversion of a
  Structure into a set or reconstruction from fields is required.
  By [equality elimination][elim], `ex I being SrcInput st I = X & F(I)`
  retains both the owner guard G(X) and F(X).
* SourceLaw and InventoryLaw check the original [guarded definition
  instances][specialize]. The [whole instances][whole] in SourceAt and
  InventoryAt still have implications. **Source and Inventories apply
  them** using Calls and the guard. With the field and inventory
  predicates folded, these two Boolean checks involve respectively
  five and six atoms including the unused calls. All seven conjuncts
  of [SrcInputDef](syntax.miz#L561-L577) and both complete
  [inventory matrices](parsing.miz#L4854-L4866) enter the defining
  matches. Apply instantiates Fields at the nine selectors and U,V.
  Line 126 uses both proved antecedents to conclude equality.
* [Typed](inventory_unique.miz#L128-L137) uses the [membership rule][join]
  at I to obtain a two-variable universal from Indexed. The
  [guarded equality rule][equal] can now check each of G(I) and the
  three original calls in this sequent. Finally LibMembersDef reduces
  membership in `lib_members(I, I)` to reflexivity. [Whole universal
  matching][prefix] retains the original SrcInput guard. The
  [six-atom bound][limit] is unchanged.

This is a reading of the accepted rules. The CLI supplies no leaf trace.
The construction uses no Structure proof `let` or assumed consequence of
PcInventoryProjectionCuts.

## Exact comparison

TR-02/P0, SRC-01/v1.1, FOL-01/v1 and LIB-01/v1 at Formal
`916a951206cd1f262c9f66f5dd2728288cc6465d`. [Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, [predicate guards][pred],
[quantification][quant], [proof scope][scope] and the [existing notation
caveat](syntax.miz#L1-L6). Processor `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`, existing Rust 1.99.1
[binary and lock digests](support_direct.md#sha-256). No rebuild.
Used the [exact command, environment and limits](resolution_witness.md#fixed-comparison-evidence)
once per fresh package, CPU 6, 55 s CPU, 59 s wall, 2 GiB address space,
`cargo-mizar mizar verify --offline --locked`.

Keep the manifest, lock, empty library and six dependency inputs of
[#366](inventory_projection.md#reproduction-and-observations). Let R and P
be the reconstructed **source files** of [#365](inventory_rigidity.md#exact-comparison-inputs)
and #366 respectively, with entry SHA-256 beginning `4f7e7e2a` and
`0983f85b`. Neither old package needs a run. R contributes the arithmetic
and graph proofs, with SrcSeq1Def now imported from syntax. P contributes
the remaining definitions, using LibMembersDef already in R. Promote
the local Fields claim to PcFieldsProjection with the same proof.
From the repo root assemble `src/source/inventory_unique.miz` with S
the [new suffix](inventory_unique.miz) or a control below.

```sh
{
  echo 'import ..fol.syntax as FolSyntax, ..foundation.integers, ..foundation.data, .syntax, .parsing;'
  sed -n '7,4993p' "$R"
  cat formal/source/inventory_rigidity.miz
  sed -n '11,113p' "$P"
  sed -n '1,171p' formal/source/inventory_projection.miz
  sed -n '236,277{236s/  Fields: (/theorem PcFieldsProjection:\n  /;238s/)$//;239,277s/^  //;p;}' formal/source/inventory_projection.miz
  cat "$S"
}
```

The 6053-line prefix has 190907 bytes and SHA-256
`0e8c3a210655909b847fc4ba2a7100800cd14d36512d6d11abc1ae9f10c40eaf`.
Times are UTC on 2026-12-29. Edits are independent sed commands on S.

| Case | Edit | Start–end | Exit |
| --- | --- | --- | ---: |
| Equality | None | 01:42:04.834–01:42:15.960 | 0 |
| Source | `90s/, SourceAt//` | 01:42:28.071–01:42:39.552 | 1 |
| Crossed | `131s/pc_inventory(I, V)/pc_inventory(I, U)/` | 01:42:39.588–01:42:50.482 | 1 |
| Rigidity | `46s/ by PcInventoryRigidity//` | 01:42:50.519–01:43:01.563 | 1 |

All stdout and passing stderr were empty. Each negative stderr was
`cargo mizar: formal: source.inventory_unique: kernel.theorem.unproved`
followed by LF. The edits remove the link from the source call to its
fields, lose the premise about V, and leave the opaque listings without
the equality theorem, respectively. These test proof sensitivity.
Entry SHA-256 in table order

```text
5b77d8da04d7211688bbcc10ae7d5c0ab3117726e2a70c3771e53fcb585eaf30
6a9449de52afdb516ae613eea7c756b0870a3aeba799abaea7ab29778a637ebc
8bd57d59617bea3d891d56edb72e2baf30420e9556663200b296e4dcd9759d50
727673d2eaa42c4c17fc959da890b2d6219e997a58d5022a3ccfd9287f901f55
```

## Saved-input audit

A separate read-only reconstruction from 28 Git blobs matched the
target modulo binder nesting, nine ordered selectors, expanded source
and inventory bodies, rigidity arguments, 40 package inputs, four
manifests and 20 capture files. The first audit draft included the
inventory declaration delimiters in the body comparison. The second
sorted src/lib.rs with the modules instead of before them. Both drafts
are retained. Shell checks also matched the manifests and raw streams.
No verifier rerun. Local [audit handoff](../../CONTRIBUTING.md#independent-audits)
with saved_inputs.py and 81 hashed files

```text
91c720acde034ae356b64528a50aa68f553bda2a060acc5f1b1e90bb9fa2ecdf  /tmp/pc-final.HlgZmDM6.tar.gz
cc97b6ca35e673e17d275276e7514e1ae9ed4e669171e8e7f560539cdebe8594  manifest.sha256
```

These author checks share the binary and captures and cannot exclude
a common processor error. Fresh independent reproduction and signed
review remain pending. No standalone local or ordinary acceptance,
pilot execution, source fidelity, R generation or P ⇒ R validation.
No change to pins, trusted rules, holds or stops.

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[elim]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6843-L6870
[specialize]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5970-L5997
[whole]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6921-L6954
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7113-L7155
[equal]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6972-L6993
[prefix]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5933-L5962
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
