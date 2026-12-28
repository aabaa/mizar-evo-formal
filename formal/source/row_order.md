# Excluding a dependency at the same event

[TrSameEventRowOrder](row_order.miz#L9-L79) passed a bounded linked development
check for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), SRC-06/v1
and FOL-01/v1. Given a graph O on U and two reads **of O at i**, the
dependency sets and origins agree. If U is a context and each set key
in the second dependency set L precedes i, then **i ∉ K** for the first
read. No extra domain, distinct-field or nonempty-row premise is needed.

[TrLedgerNoSelfDependency](translation_lemmas.miz#L47-L49) remains open.
The comparison starts **inside** a supplied witness. It does not derive
these premises from [TrLedgerDef](proof_obligations.miz#L49-L62).

## Existing results and new inference

* [Formal #266][coordinates] already proves all five coordinates for
  [TrRowDef](proof_obligations.miz#L13-L17). Its singleton transport gives
  equality of the actual pair codes. Four applications of
  [PlanPairInjective](../foundation/collection_lemmas.miz#L115-L146)
  recover G, A, p, K and origin in order, even for coincident fields.
  [#359](../validation_reflection.miz#L30-L54) already used this at a
  reference read. The new input includes the owner proofs verbatim.
  No previous comparison verdict enters as a premise.
* [Lookup through Tail](row_order.miz#L19-L43) specializes
  [PlanGraphLookup](../foundation/collection_lemmas.miz#L148-L188).
  The first read puts i in U. Functionality identifies the two codes.
  Decode uses the full five-field implication, then keeps K = L and
  origin = provenance together. Here H, C, t, L and provenance name the
  **second read at i**, never a child read at j.
* [Transfer](row_order.miz#L44-L53) takes K itself as X with X = L and
  i ∈ X under i ∈ K. [Strict](row_order.miz#L54-L67) obtains naturalness
  from [FolContextDef](../fol/syntax.miz#L246-L250) at the derived key.
  As in [PcSupportMakeSuccessor](parsing.miz#L349-L363), if i ∈ i then
  [FolNaturalDef](../fol/syntax.miz#L192-L204) applied to that member
  gives i ∉ i. This proves irreflexivity for this key without a general
  regularity axiom.
* The only new definition, [TrEarlierKeysDef](row_order.miz#L3-L7),
  names the set-key order projection at [line 59](proof_obligations.miz#L59).
  [Earlier](row_order.miz#L68-L77) checks its instance at i with an
  explicit membership assumption. Together these implications exclude
  i ∈ K. See the pinned [predicate][pred], [quantifier][quant] and
  [witness][scope] rules.

The connection to [processor #328](https://github.com/aabaa/mizar-evo/pull/328)
is by hand. Inside its existential, the written equality identifies
the queried value with the witness row. Substitution into the queried
read would supply the second read. Keep the same witnesses, including
the sequent witness q, while projecting the order clause for that row.
No fresh row may provide the order in its place. This fragment does
not check that substitution, the existential elimination, the sequent
or the child witnesses. The graph and context also require separate
projections. The seven-atom guarded ledger law (#701) remains stopped.
No #362, #701 or #328 case was run.

## Fixed comparison and controls

Formal `673ea5d60fc8c5e04afbcdacbc7f9e67088fe797` plus row_order.miz
(SHA-256 `46ddeb8ca89ce117516e3953b78618d28533b810dba0c28d816a86f96cb26b6e`).
[Specification](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
Existing comparator `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
[build and exact bounded command](resolution_witness.md#fixed-comparison-evidence),
[binary and lock digests](support_direct.md#sha-256). Used the same
[manifest, lock and empty src/lib.rs](support_direct.md#inputs-and-prior-evidence)
in each fresh package. From the Formal root, with P the package and
ROWS the [#266 file][coordinates] at `510c3c9df9fb26b0475097f6a3427be2a0b47b72`
(blob `0caec77c77b46ab4005656c5ce008bf2ed7d40b8`), the linked input is

```sh
mkdir -p "$P/src/fol" "$P/src/source"
sed -n '8,10p;24,27p;172,204p;213,250p' formal/fol/syntax.miz > "$P/src/fol/syntax.miz"
{ echo 'import ..fol.syntax;'; sed -n '13,17p' formal/source/proof_obligations.miz; } > "$P/src/source/proof_obligations.miz"
{
  echo 'import ..fol.syntax, .proof_obligations;'
  echo
  sed -n '115,188p' formal/foundation/collection_lemmas.miz
  echo
  sed -n '3,75p' "$ROWS"
  echo
  cat formal/source/row_order.miz
} > "$P/src/source/row_order.miz"
```

The accepted package has 16 definition blocks and four theorems by source
count. Ran `cargo-mizar mizar verify --offline --locked` once per input
on CPU 6 with 55 s CPU, 59 s wall and 2 GiB address space. Times are UTC
on 2026-12-28. Edits use fragment line numbers and are independent.

| Input | Change | Start–end | Exit |
| --- | --- | --- | ---: |
| order | First attempt below, retained only | 23:40:19.028703565–19.563182920 | 1 |
| earlier | As linked | 23:41:27.470356789–28.039942916 | 0 |
| key | 12 and 18, read the second value at t instead of i | 23:41:42.887922958–43.434892873 | 1 |
| origin | 13, replace origin = provenance with origin = L | 23:41:43.460053444–43.997652850 | 1 |
| bound | 14, use U instead of i in tr_earlier_keys | 23:41:44.022826205–44.565341084 | 1 |
| natural | 64, omit `, FolNaturalDef` | 23:41:44.590464735–45.130739597 | 1 |

All stdout and successful stderr were empty. Each exit 1 gave only
`cargo mizar: formal: source.row_order: kernel.theorem.unproved` and LF.
Assembled entry SHA-256 values in table order

```text
274138e6704ee07d135cfe67a6ca4eb4df6142ee22c9d824ed418c11d45eeb9e
55ebab18534b45db10c8f0af59bf4a9125c38f49050cdb81e42a50a662a7fb31
cb370599eb10b7278b7e880c8a9c566920bc5d6ddaf33a67c7e6d07236a76455
b7194717642af85d4227a7ee2ccb7f294e2f89b99ef07c3096c3c4d82f10f0dd
2c3d5b53ac6338c6fa17a7dcbf396936627b6e08cd4913192412f4209417d954
2ef080025b74d9baec26ea470aac4699c7f6c36cf3bc211227b2efe6039b9eda
```

For preservation only, `order` omitted lines 3–8 and replaced line 14 with

```text
    (fol_context(U) implies
      ((for j being set st j in L holds j in i) implies not i in K))
```

Lines 68–77 were instead

```text
  Exclude: (fol_context(U) implies
    ((for j being set st j in L holds j in i) implies not i in K))
  proof
    thus thesis by Transfer, Strict;
  end;
```

The [guarded specialization rule][join] needs established membership.
Transfer supplies an implication only. The [Boolean step][boolean] cannot
instantiate the universal. The repair names that same order projection
and proves the instance before combining implications. This diagnosis is
from the rules. The CLI does not identify a failing line or issue receipts.

For **key**, use ordinal U = 2, i = 0, t = 1, dependencies {0} at 0 and
empty at 1. The second order guard holds while the first row depends on
itself. For **origin**, take one row at 0 on U = 1 with empty dependencies
and origin 1. For **bound**, use that singleton domain with dependencies
{0}. Its key belongs to U but does not precede 0. Other fields may be zero.
**Natural** tests the proof citation alone. Its rejection supplies no
counterexample to irreflexivity.

## Separate audit

A second reviewer recorded predictions before seeing the new inputs
and results. They retrieved #266 independently, reconstructed 36/36
input files by named Git blocks and checked all 72 package files,
including manifests, timestamps, exits and both streams. They confirmed
the bounded command and comparator digest. No findings on the fragment
or controls. Shared captures and binary leave invocation, capture and
build errors possible. No fresh rebuild, signed reproduction, standalone
local check, original source admission, pilot execution, R generation
or P ⇒ R validation. No change to the pin or trusted components.

Local handoffs with SHA-256

```text
c41a675e540e63e3387d9ad6394f5620255be375d7ded2f45ad3242f1da7ed04  /tmp/row-order.V331x2vo.tar.gz
5f8bc97c157578e636f48c814f5f4f4ed8464050638c263020c06b7a3dc10b0f  /tmp/row-identity-audit.aKhSmAyY.tar.gz
```

[coordinates]: https://github.com/aabaa/mizar-evo-formal/blob/510c3c9df9fb26b0475097f6a3427be2a0b47b72/formal/validation_rows.miz#L3-L75
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L294-L321
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7125-L7156
[boolean]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5460-L5497
