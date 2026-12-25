# A shorter injective graph for [#39 P0](https://github.com/aabaa/mizar-evo-formal/issues/39)

[PlanEnumerationCut](enumeration_cut.miz#L15-L84) constructs the prefix
needed for [PlanEnumerationDropOne][target]. The comparison Kernel accepted
the whole new module. **The full target remains open.** The source heading
names the intended move. The checked proof ends before moving any row.

## What the proof supplies

Assume only [lib_enumerates(E, n, A)](collections.miz#L68-L76) and
[fol_successor(m, n)](../fol/syntax.miz#L206-L211). For the concrete set
P = lib_prefix_rows(E, m), the theorem proves all three claims together.

- P is a [sequence](../fol/syntax.miz#L213-L236) of length m, including m = 0.
- For every set k in m and set x, P stores x at k iff E does.
- Two retained keys storing the same x are equal.

The only added declaration besides the theorem is a private copy of
[LibPrefixRowsDef](collection_lemmas.miz#L78-L84). It bounds object membership
by E and requires set witnesses for a key in m and its actual value. The
repeated membership and the true guard x ∈ {k,x} keep the same witnesses
available for the graph shape proof. The successor law supplies naturalness
of m and inclusion in n. The old graph supplies totality and functionality.
For the forward row law, membership in E is a conjunct of the separation.
Conversely the actual k and x witness both quantifiers. This avoids any
need to invert a pair. Finally, the two retained rows are old rows at keys
in n, so the last clause of LibEnumeratesDef proves injectivity.

On paper, cutting a singleton yields an empty graph. With three identical
values, cutting to length two preserves functionality but violates
injectivity. This explains the enumeration premise. No negative comparator
case was run. The proof uses no open fact, imported theorem or replacement
existence premise. It adapts the [prefix argument](collection_lemmas.miz#L86-L113)
directly. The [open suffix and citation limits][limits] were avoided.

## Linked comparison and remaining work

Formal parent `b6d6ba5c4497986db0afda044eef17995f421cb0`, ASSURE-06/v1 over
LIB-01/v1 and FOL-01/v1. Each edition 2026 scratch package used the complete
parent fol.syntax, foundation.integers and foundation.collections sources.
The entry varied. The [probe recipe][limits] used the prebuilt processor
`6a41df21970ca98c7549e5c134069dd03f91e567`, executable SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

```sh
/usr/bin/timeout --signal=KILL 60s /data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported foundation.enumeration_cut indexed
```

Each input ran once offline on CPU with a 60 second CPU limit. Times are
UTC on 2026-12-25. All four loaded. The unsigned author evidence for
[#63](https://github.com/aabaa/mizar-evo-formal/issues/63) retains the exact
packages and streams by case.

| Case and last theorem | Start → end | Items | Exit and result |
| --- | --- | ---: | --- |
| cut · PlanEnumerationCut | 15:41:06.614771 → 15:41:07.407264 | 93 | 0, Kernel schema 1, zero release registration views |
| row · PlanRepairRow | 15:41:54.857963 → 15:41:55.516950 | 97 | 1, `kernel.theorem.unproved` |
| image · PlanEnumerationCutImage | 15:43:24.531408 → 15:43:25.243850 | 97 | 1, `kernel.theorem.unproved` |
| split · PlanEnumerationCutSplit | 15:44:44.940603 → 15:44:45.627863 | 95 | 1, `kernel.theorem.unproved` |

Only **cut** is in the submitted source, SHA-256
`ec70d830c39f55e37a2f644d38a91946267d5035323db011457feddde0fbdacc`.
Zero-based row 91 is the separation and row 92 is the proof. The steps
record both coordinate witnesses, the graph and row argument, and the
injectivity instance at definition 82. The three larger inputs each
extend cut independently. The diagnostic identifies no particular proof
step. Their suffixes receive no proof credit.

- **row** tried removing all codes at i inside P and adding the single
  code (i,z) only if i ∈ m. The exact row law is unproved. Graph shape,
  totality, functionality, injectivity and the repaired range still need proofs.
- **image** tried the last-position case using the bounded position and
  carrier descriptions. The range equivalence with A minus y remains open.
- **split** tried composing Cut with totality at m to obtain the last
  value z together with its exclusion from the prefix. This is still open.

The [position proof](enumeration_position.md) locates y. One must still
connect the two cases to the original object-level carrier and enumeration
conclusion. For example, deleting the first of two distinct values requires
moving the second one. The prefix alone retains the wrong value. The
original target already supplies the successor, so no predecessor proof is
needed here.

The [official pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 10, 13 and 16).
Its [known limitations](../assure06.md) and the [notation boundary](README.md#authority-and-reuse)
remain. No pin run, local-only check, independent audit, reusable proof
artifact, pilot execution, R generation or P ⇒ R validation. No change
to Kernel, TCB, axioms, qualifications, #188 signature wait or HOLD.

[target]: https://github.com/aabaa/mizar-evo-formal/blob/716ada15531e53087dec2e5a79ed1c0a2407c659/formal/foundation/enumeration_drop_one.miz
[limits]: ../../tests/parsing/subsettrans/offsets.md#reproduction-and-scope
