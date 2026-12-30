# An empty node table excludes structural input

For [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), the
[comparison proof](missing_root.miz#L47-L122) of
[SrcMissingRootInvalid](examples.miz#L436-L438) passed on its first
bounded linked check. The typed binder, guard and conclusion are verbatim.
The original example stays open. No new axiom or semantic definition.

## Selection and proof

[#264](https://github.com/aabaa/mizar-evo-formal/pull/264) records
`kernel.theorem.unproved` for both the exact and split
`PlanSelectionExcludesErrors` attempts. [The saved report](https://github.com/aabaa/mizar-evo-formal/blob/7e9324e3329192a063445b6df5c9c4b0bcdfd020/formal/source/resolution_selection.md#where-the-proof-stopped)
and [#39](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8097004008)
agree. Neither was submitted. The other two resolution and ordering
stops remain in force. A search of available Git refs, issues, PRs and
saved outcomes found no earlier verdict for the empty node table or the
equivalent requirement that every structural input have nonempty nodes.

* [Fields](missing_root.miz#L50-L69) takes N itself as the table M.
  The byte length, count and last key stay local to the same table.
  [SrcInputDef](syntax.miz#L561-L577) requires a unit sort at last.
  [SrcNodeSortDef](syntax.miz#L406-L411) supplies a stored node with
  that sort. [FolValueDef](../fol/syntax.miz#L213-L217) puts its pair
  in N, impossible for [the empty set](../fol/syntax.miz#L8-L10).
  No node, parent or length hypothesis was added.
* [Indexed and Typed](missing_root.miz#L70-L122) use the
  [#367 guard argument](inventory_unique.md#how-the-cuts-close).
  The complete guarded equivalence is matched at one owner. Fields
  applies to that owner's nine selectors. Singleton membership then
  discharges by reflexivity. The six-atom limit is unchanged.
  The two new private predicates abbreviate the call at an equal typed
  owner and table equality to zero. Lines 2–6 copy
  [LibMembersDef](../foundation/collection_lemmas.miz#L118-L122).
  Lines 7–33 copy only the [table and field definitions](https://github.com/aabaa/mizar-evo-formal/blob/ce0c49f111122498103ac70663f459ac8113160d/formal/source/child_order.miz#L359-L375)
  from lines 359–375 and 470–479 of that revision.

## Saved comparison

SRC-01/v1.1, FOL-01/v1 and LIB-01/v1 at Formal
`bfa555260881bd785b6f05d25c7d9847d333dfa3`.
[Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, [predicate guards](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442),
[proof scope](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321)
and the [existing notation caveat](syntax.miz#L1-L6).
Comparison processor `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`, existing Rust 1.99.1
[binary and lock](support_direct.md#sha-256). No rebuild.

Each fresh package used [this manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence).
Map formal/ to src/. Copy fol/syntax.miz lines 1–244, source/syntax.miz
lines 1–577 and complete foundation/{integers,collections,data}.miz.
These five dependencies contain 170 definition blocks and no theorems.
Add source/missing_root.miz as supplied or with one edit below.
Used the [bounded command and environment](resolution_witness.md#fixed-comparison-evidence)
with `--cpu-list 4` matching the assigned CPU, 55 s CPU, 59 s wall,
2 GiB address space and `cargo-mizar mizar verify --offline --locked`.

| Independent edit to the full entry | UTC on 2026-12-29 | Exit |
| --- | --- | ---: |
| None | 05:40:15.064–18.889 | 0 |
| `48s/I.nodes/I.diagnostics/` | 05:40:24.950–28.980 | 1 |
| `66s/, SrcNodeSortDef//` | 05:40:29.313–33.122 | 1 |
| `89s/SrcInputDef, //` | 05:40:33.455–37.271 | 1 |

Empty diagnostics give no empty node table. The other edits remove
the link to the stored pair or to the input fields. All stdout and the
successful stderr were empty. Each refusal had exactly
`cargo mizar: formal: source.missing_root: kernel.theorem.unproved`
and LF on stderr. No leaf location or countermodel was reported.
Entry SHA-256 values in order

```text
509b332c28f54e967b0681709aef232c4363ae72d4857d8bef07c25ad91e3aaa
70ccffd8a4d177c84f1e04212ed26e121f02276d916d10dbc2097708db875a33
fe0acb5034f54c0187c8c550abd46441631225363450227fa6803c5c322e6908
89c00c96c60c0978690341025deed18b379fde1a15efa9c381b11626e5e9aaf1
```

A separate read-only check reconstructed the inputs from eight Git
blobs and the delivered entry. It matched the header, field order,
expanded matrix, exact edits, 36 package files, four manifests and
20 raw captures. The first author text check mistakenly substituted
the recovery field for the locally bound parent r. This was corrected
before verification without changing the proof. The audit replaced
only qualified selectors in the reverse direction.

Local archive `src-missing-root.SpCzJHg7.tar.gz` has 78 manifest entries
and SHA-256 `7ecc0e6e56a4bcf33d6c78da5f07face06e4776c676e3a0b295ac5bad07daf52`.
The audit shared the binary and captures. Fresh reviewer reproduction
and signed approval remain pending. No standalone local check, ordinary
admission, pilot execution, R generation or P ⇒ R validation.
