# From the three typed inventory calls to the rigidity premises

[PcInventoryProjectionCuts](inventory_projection.miz#L173-L288) passed the
bounded linked comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).
It checks the three instantiations **and** their consuming implications
at one arbitrary `I`, with exactly the premises of
[PcInventoryUnique](parsing_lemmas.miz#L6-L8). **The final applications of
those implications and the call to [PcInventoryRigidity](inventory_rigidity.miz#L600-L601)
remain open mechanically.** No parsing target is counted as closed.

## What the verifier checked

Write G for `ex J being SrcInput st J = I`. For calls P, L, R in source
order, let A, B, C be their complete defining bodies, named by private
predicates. A uses [all nine fields and all seven conjuncts](syntax.miz#L547-L577).
B and C use [the entire inventory definition](parsing.miz#L4854-L4866)
at (I,U) and (I,V), respectively. Write E(X,Y) for
`(G ⇒ (X ⇔ Y)) ∨ ¬G`. The seven output conjuncts are

```text
G
E(P,A)
E(L,B)
E(R,C)
G ⇒ ((P ∧ E(P,A)) ⇒ A)
G ⇒ ((L ∧ R ∧ E(L,B) ∧ E(R,C)) ⇒ B ∧ C)
G ⇒ ((A ∧ B ∧ C) ⇒ pc_projection(I.tokens, I.source_bytes, I.source_id, U, V))
```

The first four are produced in the same sequent by citing the original
definitions. G reduces to the binder guard. Each left disjunct matches
a [whole guarded specialization][specialize] by [structural matching][known]
after the private names expand. The proof uses the [guard form from
#267][guard] without importing that proof. The seven-clause body never
has to pass as a single Boolean atom during this match.

[Source and Inventories](inventory_projection.miz#L214-L235) check the
two eliminations separately with the complete names still opaque
(three and five atoms including G). [Project](inventory_projection.miz#L278-L288)
specializes the field proof. The closing step retains their guards and
matches [whole universal instances][instance]. This is a reading of
the rules. The CLI reports no leaf trace.

* [PcCoveredAtLengths](inventory_projection.miz#L9-L82) uses graph shape
  twice. A stored pair in U puts j in n. Its Code witness gives a pair
  in I.tokens, putting t in m. That **same t, span and payload** give a
  hit in V at some k in p. No reliance on spelling or AST anchoring.
* [PcPartitionListings](inventory_projection.miz#L84-L171) opens the
  partition length and each inventory length independently. It applies
  the preceding implication in both directions at those very lengths.
  [PcProjectionDef](inventory_projection.miz#L85-L92) retains the byte
  length, partition, token sequence, both full inventory matrices and
  the exact `pc_listings(U,n,V,p,m)` of #365. The singleton guards merely
  bind witnesses for the [membership rule][join]. No read is required
  in the empty case.
* [Fields](inventory_projection.miz#L236-L277) obtains the partition
  from the actual table witnesses in A. It preserves the same bytes,
  source ID and token table through both calls. No record reconstruction,
  shared inventory length, position equality or open theorem enters.

**Remaining cut.** By hand, use G and the first three laws with P, L, R
in the next two implications. Feed A, B and C into the last implication.
Inside that result the exact rigidity premise is available. This last
composition has no checked stand-alone conclusion here. The [proof
reader][reader] rejects a Structure `let` with a nontrivial guard.
The [citation loop][prefix] can match a whole instance but does not
install each of its consequent conjuncts as local facts. A direct Boolean
step on the original source law would already need G, P and seven
outer atoms, above the [unchanged six][limit]. No attempt at that
stopped route or at the earlier coverage or rigidity proofs was run.

## Reproduction and observations

TR-02/P0, SRC-01/v1.1, FOL-01/v1 and LIB-01/v1. Formal [#365](https://github.com/aabaa/mizar-evo-formal/pull/365)
`16e63b36b208ed057e3ebeeaa1e2263d0d7b3fd9`.
[Spec pin](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
[typed predicates][pred], [quantification][quant], [proof scope][scope]
and the existing predicate-parentheses caveat. Comparison processor
`b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`, existing Rust 1.99.1
[binary and lock digests](support_direct.md#sha-256). Used
[the exact isolated command and limits](resolution_witness.md#fixed-comparison-evidence)
on CPU 6, once per fresh package, `cargo-mizar mizar verify --offline --locked`.
No build. See the same link for the offline build recipe.

Use [the empty library, manifest and lock](support_direct.md#inputs-and-prior-evidence).
Map formal/ to src/. Take fol/syntax.miz 1–244, foundation/{integers,collections,data}.miz
in full, source/syntax.miz 1–577 and source/parsing.miz 1–5 then
4854–4867. These six dependencies contain only imports and declarations.
With C and T the original [child_order][guard] and [token_partition][tokens]
files at the linked commits, assemble src/source/inventory_projection.miz
from the repository root. S is the [new suffix](inventory_projection.miz)
or a variant below. The prefix is 148 lines, 5565 bytes.

```sh
{
  echo 'import ..fol.syntax as FolSyntax, ..foundation.data, .syntax, .parsing;'
  sed -n '115,129p;148,156p' formal/foundation/collection_lemmas.miz
  sed -n '97,104p;359,375p;470,479p' "$C"
  sed -n '84,92p;154,159p;204,218p;332,337p;451,467p' "$T"
  sed -n '3,37p' formal/source/inventory_rigidity.miz
  cat "$S"
}
```

Only PcHitDef and PcProjectionDef are new private definitions. All three
theorems are new. All stdout streams and the passing stderr were empty.
UTC on 2026-12-29, edits relative to the passing suffix.

| Case | Edit | Start–end | Exit |
| --- | --- | --- | ---: |
| Initial | Join 177–178 using `for I being SrcInput, U, V being set st` | 01:18:00.360–01:18:05.596 | 1 |
| Nested | As submitted | 01:19:13.244–01:19:18.537 | 0 |
| Crossed | `189s/I.tokens, V/I.tokens, U/` | 01:19:34.903–01:19:40.379 | 1 |
| Fields | `183s/I.diagnostics, I.recovered/I.recovered, I.diagnostics/` | 01:19:40.715–01:19:46.026 | 1 |
| Space | `69s/src_code/src_space/` | 01:19:46.363–01:19:51.755 | 1 |

Initial stderr was the first line below. Each control produced the second
line. Each stream ended in LF.

```text
cargo mizar: formal: source.inventory_projection: subset.source.unsupported_or_inconsistent
cargo mizar: formal: source.inventory_projection: kernel.theorem.unproved
```

The [collector][bind] expects one binder segment before the body.
The sole correction nested the two segments in original order, leaving
all proofs, guards and definitions intact. The controls break the
second call's own expansion, the source field order and the Code
requirement respectively. They test proof sensitivity. In particular,
a crossed conclusion could follow from uniqueness itself, so rejection
supplies no counterexample to the original statement.

Entry SHA-256 in table order

```text
fb61cdba2d03ce9bdec49a7f125bf1ea911856d98ab49546c06f2a96b8129907
0983f85b9716006825ac0e6a965cb2deb5b35941b0e1dcb003b83214e5e4ade8
6eae19b53000a1bf5a11e3951a6460b51aa58f8812e4564ccb45dfec43172bcd
b4ff4f8958319e2869a51852791a0924651211311816c7246636def8217cdb6d
6952f7be00a97840dae61e0865af8713b9aefc7f46f5b5dfa21f40c387d30a43
```

## Saved-original audit

A separate read-only script matched 11 Git blob IDs, the 17 prefix
definitions by label, all 50 package inputs, five manifests and 25
capture files. It compared both expanded inventory calls and the full
source body, then checked all seven conjuncts against the original
premises and the argument order at #365. Two audit draft errors are
preserved. A substring search matched `src_theorem` and a textual
replacement crossed the inner parent binder r. The final check matches
declaration starts and substitutes the recovery field before inserting
the table matrix. No verifier rerun.

Local [audit handoff](../../CONTRIBUTING.md#independent-audits) with
`review.py`, raw streams, inputs and both attempts

```text
ded30ad58148cac4d430d46778e6147943f0c470c14e30cb20fab085ec9bb293  /tmp/pc-bridge.ypHd7GBd.tar.gz
709dc0360740ef644acafcb8cca99b377e6dee6d850c03a2800f5ac4c6fce056  manifest.sha256 (115 files)
```

These are author checks sharing the binary and captures. They cannot
detect a common processor error. Independent reviewer sign-off and
fresh reproduction remain pending. No signed receipt, ordinary admission,
standalone local proof, pilot execution, source fidelity, R generation
or P ⇒ R validation. Existing holds and stops remain in effect.

[guard]: https://github.com/aabaa/mizar-evo-formal/blob/ce0c49f111122498103ac70663f459ac8113160d/formal/source/child_order.miz#L777-L786
[tokens]: https://github.com/aabaa/mizar-evo-formal/blob/ff742b21a8b8173e79941620d7f64e755c21cea1/formal/source/token_partition.miz
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[bind]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3362-L3398
[reader]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3564-L3580
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[prefix]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5900-L5969
[specialize]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5970-L5997
[instance]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6580-L6614
[known]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6921-L6927
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7113-L7155
