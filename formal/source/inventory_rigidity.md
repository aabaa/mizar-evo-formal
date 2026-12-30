# Ordered inventories with the same token IDs

[PcInventoryRigidity](inventory_rigidity.miz#L600-L748) passed a linked
development comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)
at Formal [#364](https://github.com/aabaa/mizar-evo-formal/pull/364)
`a5ee5c1144c95efc38ef7d38938b7c9371551cd9`. Two strictly increasing
sequences covering the same token IDs below a finite ordinal **are equal
as graphs**. Neither a common length nor a common position is supplied.
This resolves the position gap in the [earlier coverage argument][coverage]
for the projected premises. **[PcInventoryUnique](parsing_lemmas.miz#L6-L8)
remains open** at its original typed signature.

## Connection to the original

TR-02/P0, SRC-01/v1.1, FOL-01/v1 and LIB-01/v1. The following projection
is by hand. Preserve the same I throughout.

1. From [SrcInputDef](syntax.miz#L561-L577) retain the byte length and
   the partition of I.tokens. [SrcTokensDef](syntax.miz#L386-L404)
   supplies a single token length m. Its sequence gives naturalness of m.
   Layout positions belong to this domain too.
2. Open the two [PcInventoryDef](parsing.miz#L4854-L4866) witnesses
   independently as n and p. Retain their sequences and exact final
   order clauses in [pc_orders](inventory_rigidity.miz#L4-L16).
3. For any read U[j] = t, [graph lookup](../foundation/collection_lemmas.miz#L148-L188)
   gives j ∈ n. The first inventory clause gives a Code occurrence with
   a particular span and bytes. [SrcTokenAtDef](syntax.miz#L374-L378)
   makes it a read at t of I.tokens, hence t ∈ m. Apply V's coverage
   clause to that same occurrence to get k ∈ p with V[k] = t.
   Exchange the inventories for the converse. These are exactly
   [the two coverage guards](inventory_rigidity.miz#L18-L36).
   This argument uses no spelling uniqueness, anchors or open lemma.

The checked entry starts with those projected facts. It does not import
the typed declarations or the [earlier token proofs][tokens]. In particular
the token bound uses `src_input`, which [PcInventoryNoReuse](parsing_lemmas.miz#L10-L13)
does not assume. The guarded [SrcInputDef](syntax.miz#L563-L576) already
has seven outer conjuncts before counting the predicate and guard. This
comparison makes no attempt at that [six-atom boundary][limit].

## Checked argument

* [PcEarlierSlot through PcSlotEquality](inventory_rigidity.miz#L56-L300).
  Suppose both lists store t, at j and k respectively. If k ∈ j,
  transitivity puts k in U's domain. Totality supplies U[k] = s.
  Strict order gives s ∈ t. Agreement for smaller IDs puts s in V at
  k, forcing s = t by functionality. This contradicts t ∉ t.
  Reversing the lists excludes j ∈ k. AddMember makes both positions
  natural, so [BalanceTrichotomy][order] leaves j = k.
* [PcKeepSlot and PcTokenStep](inventory_rigidity.miz#L302-L421) obtain
  the partner from coverage in each direction and irreflexivity from
  [FolNaturalDef](../fol/syntax.miz#L192-L204) at t ∈ m. The result
  equates the read tests at **every** slot, including for absent IDs.
* [PcDifferenceAt through PcNoDifference](inventory_rigidity.miz#L423-L598)
  separate the IDs with differing slot tests inside m. A least such
  t would have agreement at every s ∈ t, contradicting the step.
  The induction hypothesis is discharged here. The empty domain
  requires no chosen token.
* [PcInventoryRigidity](inventory_rigidity.miz#L600-L748) uses the bounds
  to extend agreement to every read. [PlanGraphForward][forward] applies
  once per graph on its own domain. Shape excludes junk objects.
  The two inclusions give equality by extensionality.

The cut is on **token IDs**. No order reflection, predecessor transfer,
exclusion of two later partners, common image construction or subgraph
retention from the [stopped attempts][coverage] was retried. Screening
also covered the [child-order stop][child], #39 issue reports, the
[other plan signatures](proof_plan_lemmas.miz) and #364. The checked
suffix contains eight private predicates, one private separation and
nine theorems. Only the final theorem is counted as the grouped result.

## Exact comparison inputs

[Specification pin](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
[proof scope][scope] and the existing predicate-parentheses caveat.
Comparison processor `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`, existing Rust 1.99.1
build, [binary and lock SHA-256](support_direct.md#sha-256).
Each fresh package used [the manifest, lock and empty src/lib.rs](support_direct.md#inputs-and-prior-evidence)
and [the exact bounded command and rebuild recipe](resolution_witness.md#fixed-comparison-evidence)
on CPU 6, 55 s CPU, 59 s wall, 2 GiB address space. No rebuild here.

* `src/fol/syntax.miz` is lines 1–244 at #364.
* For `src/foundation/integers.miz` and the initial entry bytes use the
  [signed balance assembly table][assembly] at
  `4cf768184823566efefc0f1f4f66b48d11d6adb1`. Keep its literal import
  and all listed entry slices in order through line **664** of
  `signed_balance.miz` inclusive. This leaves 155505 bytes.
* Append [graph_extensional.miz lines 5–61][forward] at
  `c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69`, then the entire
  [suffix](inventory_rigidity.miz) including its leading LF. No inserted
  separators. Save as `src/foundation/inventory_rigidity.miz`.
  The 4993-line prefix is 157471 bytes with SHA-256
  `affbe3271d1f85dbb011b61cdb431eab7cbfa49e495f970471831fc9cbd261bb`.
  Earlier proofs enter only as same-entry source dependencies.

For the initial failed input only, recover the earlier suffix with
this sed program against the final suffix. Preserve the spaces after
each backslash. No replay.

```sed
105,109c\    thus thesis by Bound, FolNaturalDef, FolTransitiveDef;
336,340c\    thus thesis by Natural, Bound, FolNaturalDef;
450,466c\    thus thesis by Input, Key, FolNaturalDef, FolTransitiveDef;
148,150d;152,153d;180,182d;184,185d;294,296d;298,299d;368,370d;372,373d
415,417d;419,420d;501,503d;505,506d;592,594d;596,597d;742,744d;746,747d
151s/^  //;183s/^  //;297s/^  //;371s/^  //;418s/^  //;504s/^  //;595s/^  //;745s/^  //
```

## Captures and controls

Ran `cargo-mizar mizar verify --offline --locked` once per entry.
Times are UTC on 2026-12-29. Each edit applies separately to the suffix.

| Case | Source or sed edit | Start–end | Exit |
| --- | --- | --- | ---: |
| Initial | Earlier suffix | 01:02:53.277185402–01:02:58.953150543 | 1 |
| Proof | Unchanged final suffix | 01:04:40.797459618–01:04:46.540952916 | 0 |
| Weak | `9s/a in b/a in b or a = b/` | 01:04:51.288065562–01:04:57.059861161 | 1 |
| One way | `35s/pc_covered(V, p, U, n, m)/pc_covered(U, n, V, p, m)/` | 01:04:57.376577978–01:05:03.090041693 | 1 |
| Loop | `21s/fol_value(V, k, t)/fol_value(V, k, k)/` | 01:05:03.407647183–01:05:09.025656132 | 1 |

Every stdout and the successful stderr were empty. The first stderr
was the first line below. Each negative stderr was the second line.
All had a single trailing LF.

```text
cargo mizar: formal: foundation.inventory_rigidity: subset.source.unsupported_or_inconsistent
cargo mizar: formal: foundation.inventory_rigidity: kernel.theorem.unproved
```

The [collector][take] requires an explicit witness in each theorem proof
block. All eight initially lacked one. The only correction introduced
witnesses and separated natural guard projections. All nine theorem
headers and all definitions were byte-identical. The CLI gives no
failing leaf. Entry SHA-256 in table order

```text
56fd0326bf2cd09a62853305c167d9c38f306b4f4e474a1515949bdec14cf879
4f7e7e2ad61f626383928a958b4d528f8fd7321d6e1a0af406e0c199fcceeae5
969dcebb0e6cdc2d62fb5c1ca8cb59b62e14480716e6d02406c1ea8d283a4676
db83b3af35f125b6a6c5e48af76d3f21cd4f6f3f44bf9579d3353ff4c43d82f9
e27d294748ec66f5b28d3c594e5993ad5e8250cd552b8a157a74ecf5f24ad7dc
```

Weak permits [0,0] and [0] at m = 1. One way permits [] and [0] at
m = 1. Loop permits [0,1] and [0,2] at m = 3 because both store 0 at
0. These are counterexamples to the changed projections only.
A separate finite check enumerated all 6376 ordered pairs of
nondecreasing sequences of lengths 0–4 over IDs below each m = 0–4.
The original guards admitted 31 pairs, all equal. The controls admitted
480, 90 and 70 unequal pairs respectively. This check carries no proof credit.

## Audit status

A second construction using Git and sed matched all 30 inputs, five
manifests and 25 capture files. The initial static order-clause comparison
had included indentation. Ignoring whitespace resolved that mismatch
before any run. These are author checks sharing the binary and captures.
Independent read-only review, fresh reproduction and a signed receipt
remain pending. The local [audit](../../CONTRIBUTING.md#independent-audits)
handoff includes both attempts, controls, commands and 99 file hashes.

```text
cf369e6314b4e328d9daa05769f630192e9b356e232a6d7754395bb59e3f85e7  /tmp/pc-rigidity.uZLRpne2.tar.gz
ed47cbeab8384e974b9720a4a46bc407d8b2dfa0c397b84bed63079857f262d6  manifest.sha256
```

No standalone local check, ordinary admission, pilot execution, source
fidelity, R generation or P ⇒ R validation. The five original parsing
targets, existing holds, pin and trusted rules are unchanged.

[coverage]: https://github.com/aabaa/mizar-evo-formal/blob/c029800895af02757df749064703715a3de63f6d/formal/source/inventory_agreement.md
[tokens]: https://github.com/aabaa/mizar-evo-formal/blob/ff742b21a8b8173e79941620d7f64e755c21cea1/formal/source/token_partition.md
[child]: https://github.com/aabaa/mizar-evo-formal/blob/ce0c49f111122498103ac70663f459ac8113160d/formal/source/child_order.md
[order]: https://github.com/aabaa/mizar-evo-formal/blob/4cf768184823566efefc0f1f4f66b48d11d6adb1/tests/parsing/subsettrans/comparison/signed_balance.miz#L636-L664
[assembly]: https://github.com/aabaa/mizar-evo-formal/blob/4cf768184823566efefc0f1f4f66b48d11d6adb1/tests/parsing/subsettrans/comparison/signed-balance.md#exact-linked-comparison
[forward]: https://github.com/aabaa/mizar-evo-formal/blob/c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69/formal/foundation/graph_extensional.miz#L5-L61
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4990-L5006
[take]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3996-L4007
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
