# Two graph lemmas for [#39 P0](https://github.com/aabaa/mizar-evo-formal/issues/39)

[PlanFiniteInjectionBound](collection_lemmas.miz#L406-L410) remains **open**.
Neither proof assumes induction, successor monotonicity or a shorter
enumeration of the target after deleting one value. These obligations
remain outstanding. The named predicates
[`lib_values_in`](injection.miz#L5-L10) and [`lib_injective`](injection.miz#L70-L74) abbreviate
the original clauses at lines 408–409, with no additional key guards.

## Empty target

[PlanInjectionEmptyTarget](injection.miz#L13-L68) holds for any graph
domain k. The [enumeration](collections.miz#L68-L76) of length zero has no
index for a set in A. Every object in A equals a set, so A is empty.
For any set key in k, [graph totality](../fol/syntax.miz#L218-L230)
provides a stored value x. The proof uses that x to witness membership
in A, a contradiction. The graph also supplies the set-member condition
on k, so k is empty. Neither naturalness nor injectivity is needed.

For example, with k = {0} and A empty, an empty relation would satisfy
the range condition without totality. The one-row graph mapping 0 to 0
would satisfy totality without the range condition.

## Restriction to the predecessor

[PlanInjectionRestrict](injection.miz#L86-L164) assumes a successor k of m
and an injective graph on k with values in A. It constructs a subgraph P
on m with the same values at every retained key. The private
[separation](collection_lemmas.miz#L78-L84) bounds P by R. Each retained
row has both set coordinates, and every old row at a key in m supplies
those witnesses. Inclusion of m in k transfers totality and functionality.
Membership in R transfers the original range and injectivity conditions
to every row of P. This adapts the [Cut argument](enumeration_cut.miz)
without importing it or requiring an enumeration of A.

Cutting a singleton domain gives the empty graph. Without injectivity,
a constant graph on three keys would retain a collision on the first two.
These examples and the empty-target cases above are hand checks.

## Linked comparison scope

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1, Formal parent
`bd4d4103d0c4f0f3ced82ec2760ca1592e350555`. Each new proof ran once
in an edition 2026 [comparison package](../../tests/parsing/subsettrans/offsets.md#reproduction-and-scope)
with complete parent fol.syntax, foundation.integers and foundation.collections.
The entries below concatenate the indicated lines verbatim. **The combined
module was assembled after these checks and was not run as a whole.**

| Entry lines | UTC on 2026-12-25 | Collected | Proof index | Exit |
| --- | --- | ---: | ---: | ---: |
| 1–68 | 15:56:15.400113 → 15:56:16.139327 | 93 | 92 | 0 |
| 1–10 and 69–164 | 15:56:55.224448 → 15:56:56.068999 | 95 | 94 | 0 |

Both entries passed comparison Kernel schema 1 with zero release registration
views and empty stderr. The prebuilt probe at recorded revision
`6a41df21970ca98c7549e5c134069dd03f91e567` had SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each invocation ran offline on CPU with 60-second elapsed and CPU limits.

```sh
/usr/bin/timeout --signal=KILL 60s /data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported foundation.injection indexed
```

Unsigned author evidence for [#63](https://github.com/aabaa/mizar-evo-formal/issues/63).
The [official pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 13, 14 and 16).
The [notation limits](README.md#authority-and-reuse) and [pin observations](../assure06.md)
stand. No local-only check, pin run, independent audit, reusable proof
receipt, pilot execution, R generation or P ⇒ R validation. Kernel, TCB,
axioms, qualification, #188 signature wait and HOLD are unchanged.
