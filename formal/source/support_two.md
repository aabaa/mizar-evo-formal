# Two-row support in SRC-06/v1

**STOP at converse coverage.** Two linked development comparisons passed
for [#39 C](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8202519213).
Neither [original theorem](translation_examples.miz#L61-L65) was submitted.
The [original table](translation_examples.miz#L39-L44) and
[TrSupportDef](proof_obligations.miz#L65-L74) are unchanged.

| Obligation for D = {1}, K = 2 | Result |
| --- | --- |
| Both stored rows and a five-field read for every direct key | [TrDemoTwoRequired](support_two.miz#L17-L48) passed |
| Each k in 2 is direct or contributed by a direct row | [Cover](support_two.miz#L49-L77) passed |
| Every proposed support satisfying the original predicate contains both keys | [Required](support_two.miz#L78-L92) passed |
| Finiteness of D and K | [TrDemoTwoFinite](support_finite.miz) passed |
| Every direct or contributed key belongs to 2 | [TrDemoTwoBound](#preserved-converse-input) unproved on first comparison |

At key 1 the row is (0, {false}, false, {0}, 1). Its premise and
dependency are distinct fields. The proof supplies **1, 0, {false},
false, {0}, 1** for [the six existential slots](../validation_support.miz#L5-L10)
at k = 0. At k = 1 the direct disjunct suffices. Instantiating the
complete equivalence forces both memberships in any proposed support.
This gives a hand derivation of `TrNoInventedSupport` since 0 ∉ {1}.
[#357's STOP](../validation_support.md#stopped-original-proof-body) and
its singleton exclusion were not retried.

The [finite witnesses](support_finite.miz#L174-L338) use
[the actual two-slot sequence](syntax.miz#L269-L273) twice, with values
(1,1) and (0,1). The proof checks naturalness of length 2, graph shape,
totality, functionality and both range directions. Repeated values are
allowed by [FolFiniteDef](../fol/syntax.miz#L237-L244). Private predicates
name the extrema, slot, read and range witnesses. No extra premise,
Structure or ledger enters either proof.

**Open step for TrDirectSupport.** By hand, a contributing d must be 1.
Pair injectivity rules out the first pair and identifies the fourth field
of the second as {0}. Thus k = 0. The stopped input attempts to apply
`Each` to the entire `Witness` with the same k. The [bounded join][join]
handles a variable membership guard. It does not directly instantiate
this six-variable implication with a conjunction as guard. The [block
reader][block] provides no `consider` step. These are static observations.
The package diagnostic identifies no failing line and gives no separate
verdict on `Each`. No assumed tuple, retry or downstream comparison.

Screening covered issue and PR history, all local Git refs and available
saved cases. [#378](support_key.md) concerns one absent row,
[#354](support_direct.md) direct inclusion, and [#363](row_order.md)
same-event order. None was replayed. The seven-atom ledger STOP and the
[six-atom bound][limit] remain in force. No prior theorem was packaged.

## Reproduction and audit

Fixed Formal `a1abe71a84fd2935a11c2f41c9f151070a8e7152` matched
[#379](https://github.com/aabaa/mizar-evo-formal/pull/379)
`7deb5121b60bd9f212274acf1f57a574209ad820` byte-for-byte on the six
input files below and foundation/examples.miz (screening only).
FOL-01/v1, SRC-01/v1.1 and SRC-06/v1 use the [existing pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See [predicate guards][pred],
[enumerations][sets], [proof scope][proof] and the
[notation limitation](syntax.miz#L1-L5).
Development comparator `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`, build ID
`70ab2d00e6d30c48ab3fd6327c20e947309faa63`. The [binary and lock](support_direct.md#sha-256)
matched before and after.

Use [these manifest, lock and empty library bytes](support_direct.md#inputs-and-prior-evidence)
in a fresh package per case. Map formal/ to src/. Concatenate the following
inclusive ranges with original LF. Each entry has just one theorem.

* For support_two.miz and support_bound.miz use fol/syntax.miz 8–18,
  24–27, 29–51, 161–163, 172–204, 213–244. Use source/proof_obligations.miz
  with one line `import ..fol.syntax;` then 13–17 and 65–74. Include
  validation_support.miz 1–10. The entries copy source/translation_examples.miz
  39–44 and foundation/collection_lemmas.miz 118–122 or 118–128 respectively.
* For support_finite.miz use fol/syntax.miz 8–18, 24–27, 172–204,
  213–244. Use source/syntax.miz with one line `import ..fol.syntax;`
  then 269–273. The entry copies foundation/collection_lemmas.miz 118–128.
* Put the corresponding complete entry under src/source/. The last input
  below is preserved for inspection only. Edits are independent sed commands.

Ran `cargo-mizar mizar verify --locked --offline --message-format json`
with [these isolated directories, Rust 1.99.1 metadata and limits](coe_identity.md#reproduction-and-audit)
on CPU 4, 55 s CPU, 59 s wall, 2 GiB address space. UTC in 2026.

| Entry | Edit | Start | Exit |
| --- | --- | --- | ---: |
| support_two | unchanged | Dec 29 23:56:50.901621 | 0 |
| support_two | `19s/{fol_zero}/fol_zero/` | Dec 29 23:57:08.260649 | 1 |
| support_two | `19s/{fol_false}/fol_zero/` | Dec 29 23:57:08.788805 | 1 |
| support_two | `88s/TrSupportDef, //` | Dec 29 23:57:09.306926 | 1 |
| support_finite | unchanged | Dec 30 00:00:39.799294 | 0 |
| support_finite | `180s/SrcSeq2Def, //` | Dec 30 00:00:45.375788 | 1 |
| support_finite | `231s/fol_one/fol_zero/` | Dec 30 00:00:45.881650 | 1 |
| support_bound | unchanged, STOP | Dec 30 00:02:09.586489 | 1 |

The two altered reads replace a nonempty field with ∅ in the claim only.
The two citation deletions remove the support equivalence or the sequence
equation. The changed listing witness loses position 1. All five reached
the expected refusal. Stderr was empty. Exact stdout lines follow.

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: source.support_two: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
{"command":"verify","error":"formal: source.support_finite: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
{"command":"verify","error":"formal: source.support_bound: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

Independent reconstruction by declaration name and scope matched seven Git
blobs, 53 package files, eight manifests and eight unchanged metadata caches.
Preflight corrected a parenthesis boundary and restricted the audit's
dependency mutation to the claim. No comparison was repeated. A separate
read-only check matched 64 raw records including commands, times, status,
streams, resource usage and file opens. The system-wide watch saw two
rustc opens during the citation control for support_two. It cannot attribute
them to a process. Only the unchanged metadata file remained in each target.

The local archive `/tmp/tr-two.7PYUWQFH.tar.gz` has 175 checked entries,
SHA-256 `f162af73fd4f923db5378aa16b1a1ae6d43841426d865cd3e919e7f9d5e000e1`.
This author audit shares the binary, proof sources and captures. Separate
specialist review and signature remain pending. No standalone local check,
build command, full run, solver, admission, pilot execution, R generation
or P ⇒ R validation. Pins, holds and prior stops are unchanged.

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[sets]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#L368-L378
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7113-L7155
[block]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3543-L3632

## Preserved converse input

`src/source/support_bound.miz`, SHA-256
`07460515431e86ea96812b282774d6bcc3fc193928ac05da494a8be7e86e5343`.

```mizar
:: SRC-06/v1, #39. Converse coverage for the original two-row table.
import ..fol.syntax, .proof_obligations, ..validation_support;

definition
  let p be set;
  func TrDemoTwoDef: tr_demo_two(p) -> set equals
    {fol_pair(fol_zero, tr_row(fol_zero, fol_zero, p, fol_zero, fol_zero)),
     fol_pair(fol_one, tr_row(fol_zero, {p}, p, {fol_zero}, fol_one))};
end;

definition
  let a, b be object;
  private func LibMembersDef: lib_members(a, b) -> set means
    for t being object holds t in it iff t = a or t = b;
end;

definition
  let a, b be object;
  private func LibCodeDef: lib_code(a, b) -> set equals
    lib_members(lib_members(a, b), lib_members(a, a));
end;

theorem TrDemoTwoBound:
  for k being set st k in {fol_one} or tv_row_dependency(tr_demo_two(fol_false), {fol_one}, k)
    holds k in fol_two
proof
  let k be set;
  assume Source: k in {fol_one} or tv_row_dependency(tr_demo_two(fol_false), {fol_one}, k);
  Positions: (fol_zero in fol_two & fol_one in fol_two)
  proof
    Both: (ex X being set st X = fol_two & fol_zero in X & fol_one in X)
    proof
      take {fol_zero, fol_one};
      thus thesis by FolTwoDef;
    end;
    thus thesis by Both;
  end;
  Domain: (for d being set st d in {fol_one} holds d = fol_one)
  proof
    let d be set;
    assume Key: d in {fol_one};
    Singleton: ({fol_one} = lib_members(fol_one, fol_one))
    proof thus thesis by LibMembersDef; end;
    Member: (d in lib_members(fol_one, fol_one))
    proof thus thesis by Key, Singleton; end;
    thus thesis by Member, LibMembersDef;
  end;
  Direct: (k in {fol_one} implies k in fol_two)
  proof
    assume Key: k in {fol_one};
    Index: (k = fol_one)
    proof thus thesis by Key, Domain; end;
    thus thesis by Index, Positions;
  end;
  Distinct: (fol_zero <> fol_one)
  proof
    Less: (ex X being set st X = fol_one & fol_zero in X)
    proof
      take {fol_zero};
      thus thesis by FolOneDef;
    end;
    Same: (fol_zero = fol_one implies fol_zero in fol_zero)
    proof thus thesis by Less; end;
    thus thesis by Same, FolZeroDef;
  end;
  :: Eliminate the key-zero pair before decoding the five fields.
  Each: (for d, G, A, p, L, origin being set st d in {fol_one} &
    fol_value(tr_demo_two(fol_false), d, tr_row(G, A, p, L, origin)) & k in L
    holds k in fol_two)
  proof
    let d, G, A, p, L, origin be set;
    assume Data: d in {fol_one} &
      fol_value(tr_demo_two(fol_false), d, tr_row(G, A, p, L, origin)) & k in L;
    Index: (d = fol_one)
    proof thus thesis by Data, Domain; end;
    Table: (tr_demo_two(fol_false) = lib_members(
      fol_pair(fol_zero, tr_row(fol_zero, fol_zero, fol_false, fol_zero, fol_zero)),
      fol_pair(fol_one, tr_row(fol_zero, {fol_false}, fol_false, {fol_zero}, fol_one))))
    proof thus thesis by TrDemoTwoDef, LibMembersDef; end;
    Code: (lib_code(d, tr_row(G, A, p, L, origin)) in tr_demo_two(fol_false))
    proof thus thesis by Data, FolValueDef, FolPairDef, LibMembersDef, LibCodeDef; end;
    Stored: (lib_code(fol_one, tr_row(G, A, p, L, origin)) in lib_members(
      fol_pair(fol_zero, tr_row(fol_zero, fol_zero, fol_false, fol_zero, fol_zero)),
      fol_pair(fol_one, tr_row(fol_zero, {fol_false}, fol_false, {fol_zero}, fol_one))))
    proof thus thesis by Code, Index, Table; end;
    Row: (tr_row(G, A, p, L, origin) =
      tr_row(fol_zero, {fol_false}, fol_false, {fol_zero}, fol_one))
    proof thus thesis by Stored, Distinct, LibCodeDef, LibMembersDef, FolPairDef; end;
    First: (tr_row(G, A, p, L, origin) in lib_members(
      fol_pair(G, fol_pair(A, fol_pair(p, fol_pair(L, origin)))),
      fol_pair(G, fol_pair(A, fol_pair(p, fol_pair(L, origin))))))
    proof thus thesis by TrRowDef, LibMembersDef; end;
    Other: (tr_row(fol_zero, {fol_false}, fol_false, {fol_zero}, fol_one) in lib_members(
      fol_pair(G, fol_pair(A, fol_pair(p, fol_pair(L, origin)))),
      fol_pair(G, fol_pair(A, fol_pair(p, fol_pair(L, origin))))))
    proof thus thesis by Row, First; end;
    Outer: (fol_pair(fol_zero, fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one)))) in
      lib_members(fol_pair(G, fol_pair(A, fol_pair(p, fol_pair(L, origin)))),
                  fol_pair(G, fol_pair(A, fol_pair(p, fol_pair(L, origin))))))
    proof thus thesis by Other, TrRowDef; end;
    Payload: (fol_pair(G, fol_pair(A, fol_pair(p, fol_pair(L, origin)))) =
      fol_pair(fol_zero, fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one)))))
    proof thus thesis by Outer, LibMembersDef; end;
    ContextCode: (fol_pair(fol_zero, fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one)))) in
      lib_members(lib_code(fol_zero, fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one)))),
                  lib_code(fol_zero, fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one))))))
    proof thus thesis by FolPairDef, LibCodeDef, LibMembersDef; end;
    ContextStored: (fol_pair(G, fol_pair(A, fol_pair(p, fol_pair(L, origin)))) in
      lib_members(lib_code(fol_zero, fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one)))),
                  lib_code(fol_zero, fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one))))))
    proof thus thesis by Payload, ContextCode; end;
    Context: (fol_pair(A, fol_pair(p, fol_pair(L, origin))) = fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one))))
    proof thus thesis by ContextStored, LibMembersDef, LibCodeDef, FolPairDef; end;
    PremiseCode: (fol_pair({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one))) in
      lib_members(lib_code({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one))),
                  lib_code({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one)))))
    proof thus thesis by FolPairDef, LibCodeDef, LibMembersDef; end;
    PremiseStored: (fol_pair(A, fol_pair(p, fol_pair(L, origin))) in
      lib_members(lib_code({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one))),
                  lib_code({fol_false}, fol_pair(fol_false, fol_pair({fol_zero}, fol_one)))))
    proof thus thesis by Context, PremiseCode; end;
    Premise: (fol_pair(p, fol_pair(L, origin)) = fol_pair(fol_false, fol_pair({fol_zero}, fol_one)))
    proof thus thesis by PremiseStored, LibMembersDef, LibCodeDef, FolPairDef; end;
    GoalCode: (fol_pair(fol_false, fol_pair({fol_zero}, fol_one)) in
      lib_members(lib_code(fol_false, fol_pair({fol_zero}, fol_one)),
                  lib_code(fol_false, fol_pair({fol_zero}, fol_one))))
    proof thus thesis by FolPairDef, LibCodeDef, LibMembersDef; end;
    GoalStored: (fol_pair(p, fol_pair(L, origin)) in
      lib_members(lib_code(fol_false, fol_pair({fol_zero}, fol_one)),
                  lib_code(fol_false, fol_pair({fol_zero}, fol_one))))
    proof thus thesis by Premise, GoalCode; end;
    Goal: (fol_pair(L, origin) = fol_pair({fol_zero}, fol_one))
    proof thus thesis by GoalStored, LibMembersDef, LibCodeDef, FolPairDef; end;
    DependencyCode: (fol_pair({fol_zero}, fol_one) in
      lib_members(lib_code({fol_zero}, fol_one),
                  lib_code({fol_zero}, fol_one)))
    proof thus thesis by FolPairDef, LibCodeDef, LibMembersDef; end;
    DependencyStored: (fol_pair(L, origin) in
      lib_members(lib_code({fol_zero}, fol_one),
                  lib_code({fol_zero}, fol_one)))
    proof thus thesis by Goal, DependencyCode; end;
    Dependency: (L = {fol_zero})
    proof thus thesis by DependencyStored, LibMembersDef, LibCodeDef, FolPairDef; end;
    Singleton: ({fol_zero} = lib_members(fol_zero, fol_zero))
    proof thus thesis by LibMembersDef; end;
    Hit: (k in {fol_zero})
    proof thus thesis by Data, Dependency; end;
    Member: (k in lib_members(fol_zero, fol_zero))
    proof thus thesis by Hit, Singleton; end;
    Zero: (k = fol_zero)
    proof thus thesis by Member, LibMembersDef; end;
    thus thesis by Zero, Positions;
  end;
  ThroughRow: (tv_row_dependency(tr_demo_two(fol_false), {fol_one}, k) implies k in fol_two)
  proof
    assume Contribution: tv_row_dependency(tr_demo_two(fol_false), {fol_one}, k);
    Witness: (ex d, G, A, p, L, origin being set st d in {fol_one} &
      fol_value(tr_demo_two(fol_false), d, tr_row(G, A, p, L, origin)) & k in L)
    proof thus thesis by Contribution, TvRowDependencyDef; end;
    thus thesis by Witness, Each;
  end;
  thus thesis by Source, Direct, ThroughRow;
end;
```
