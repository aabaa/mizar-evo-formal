# Bad enumeration lengths ([#39 P0 D](https://github.com/aabaa/mizar-evo-formal/issues/39))

**One new comparison proof.** [PlanInjectionBadLengths](injection_bad_lengths.miz#L34-L94)
checks at index 97 of 98. The [original PlanFiniteInjectionBound](collection_lemmas.miz#L406-L410)
remains open and unchanged, including `k in n or k = n`. The attempt to
derive a member of the new set from a violation stopped in the Kernel.

## What the set contains

[PlanFailureDef and PlanBadLengthDef](injection_bad_lengths.miz#L4-L15)
name the five original hypotheses with the negated conclusion, then
quantify A, E, k, R as sets in that order. The [range](injection.miz#L5-L10)
and [injectivity](injection.miz#L70-L74) clauses apply to **all** stored
rows. For instance, a constant graph on two keys into one value would
defeat the bound if injectivity were dropped.

[PlanListedDef](injection_bad_lengths.miz#L17-L24) exposes those same
witnesses to the [membership rule][join] as in [LastExists](injection_last_exists.miz#L18-L38).
For every tuple, A belongs to {u,A}, E to {A,E}, k to {E,k} and R to
{k,R}, even if entries coincide. These four facts impose no restriction.
There is no extra graph key test. The checker sees the following directions.

- For every set u, membership in C(n) is equivalent to u ∈ n together
  with the listed witnesses. C(n) is a subset of n, including at the
  object level.
- [Recover](injection_bad_lengths.miz#L50-L79) obtains the original
  existential Bad(u) from membership. Its `take` uses A, E, k, R for B,
  F, m, P respectively.
- [Insert](injection_bad_lengths.miz#L80-L92) takes the same four
  supplied witnesses to prove membership for **every** violation with
  u ∈ n. Thus the converse for Bad(u) is checked witness by witness.
  The literal `iff` in the theorem uses `plan_listed`.

[PlanBadLengthsDef](injection_bad_lengths.miz#L26-L31) separates inside n.
For an object x the test retains a set u equal to x. For natural n,
[transitivity and set membership](../fol/syntax.miz#L172-L204) already
give such a set for x ∈ n. For set u one can use u itself. The definition
also works for arbitrary n and excludes objects with no equal set. For
empty n it gives the empty set. These boundary examples are hand checks.

All four names are fresh, private and nonrecursive. The predicates expand
in the prior vocabulary. For the functor, [description][desc] requires
the object membership equivalence with no result occurrence on its right.
The conjunct x ∈ n supplies an [independent bound][bound] since n does
not depend on x. The existing [construction rule][construction] admits
this instance of separation, and extensionality gives uniqueness. Compare
the earlier [prefix rows](injection.miz#L76-L84), drop_members and
plan_minima at indices 112, 95 and 133 of the parent ordered entry.
No assumption of set existence or induction was added.

## Linked inputs and results

ASSURE-06/v1, LIB-01/v1 and FOL-01/v1 at Formal parent
`dfbbb22accdeec89659053872cfbd6130662fbcc`, tree
`83232742d91b8f253543bb89eb779ca14fd86bcb`. Use the
[edition 2026 fixture](../../tests/parsing/subsettrans/proof-checks.sh#L145-L155)
with full parent fol.syntax, foundation.integers and foundation.collections.
The entry is `src/foundation/injection_bound.miz`. The new file is a
same-entry fragment. It was never checked standalone.

Let O be [the parent's ordered assembly](injection_bound.md#reproducing-the-source-assemblies),
75,283 bytes, SHA-256
`84a723316329ca217ebf3d743c4ae76ac1a4ebe8d66071a1cfb8e198c5a02fab`.
For the passing input join these four pieces with one additional LF
between pieces, retaining each final LF. Byte intervals are half-open.

| Source | Bytes | Content |
| --- | --- | --- |
| O | [0,184) | Lines 1–3 with the imports |
| O | [26845,27059) | injection.miz lines 5–10 |
| O | [28896,29057) | injection.miz lines 70–74 |
| [New fragment](injection_bad_lengths.miz) | [0,3388) | Definitions 93–96 and theorem 97 |

The resulting 3,950 bytes have SHA-256
`5d5deb649d4f88b42d6e9c8c3cceb8d58e47e86283046cb619e91fc4789ec17e`.
The supplied comparison probe at recorded revision
`6a41df21970ca98c7549e5c134069dd03f91e567` had SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
From each scratch package, offline with GPU visibility disabled and
60-second CPU and wall limits, the command was

```sh
/usr/bin/timeout --signal=KILL 60s /data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported foundation.injection_bound indexed
```

| UTC start on 2026-12-25 | Case | Items | Exit | Result |
| --- | --- | ---: | ---: | --- |
| 22:20:57.892053 | lengths | 98 | 1 | kernel.theorem.unproved |
| 22:21:31.479026 | matrix | 98 | 0 | Kernel schema 1, release registration views 0, empty stderr |
| 22:22:34.657269 | decrease | — | 1 | checker.definition.duplicate_label |
| 22:22:54.814117 | scoped | 155 | 1 | kernel.theorem.unproved |

The first repair kept the same failure predicate under both existential
binders. This avoids [ordering equality operands][eq] across the earlier
definition and later local witness. The probe did not identify the failed
leaf. Both decrease attempts joined O, the passing fragment and a new
suffix with one additional LF between pieces. They included the full
proof of PlanInjectionDescent at 147. The second repair renamed a
[duplicate local label][label] from Law to DescentLaw. Collection then
succeeded, but the Kernel gave no step index or release result. Comparison
runs stopped at that second repair. Failed sources and raw records are
preserved separately in the unsigned #63 author evidence.

## Remaining obligation

The failed suffix tried to use both membership witnesses from descent
to obtain the maxima and rebuild the restriction and relocation while
their witnesses were in scope. The [descent statement](injection_bound.miz#L393-L404)
exposes d ∈ n, m ∈ k and y ∈ A, but its P and F have no corresponding
membership conjunct for the guarded join. This is a limitation of a
direct elimination strategy. The last diagnostic does not localize a
cause. There is no checked proof here that a failure makes C(n) nonempty.

Informally, such nonemptiness would give a [minimal c](injection_bound.miz#L701-L781)
since the enumeration makes n natural. Recover would give a failure at c.
Another descent would put a bad d in c, hence in n since c ⊆ n. Insert
would put d in C(n), contradicting minimality. Neither that application
nor the final theorem was run. For a future same-entry use, the prior
least input needs only bytes [5082,7679) after O with an intervening LF.
Its minimum and inheritance blocks already occur in O at [47774,50658)
and [58877,60905). No old comparison was rerun or counted again.

The [language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 13, 14 and 16)
was unchanged and unrun. No processor, axiom, Kernel, TCB, trust,
qualification, #188 signature or HOLD change. No reusable proof receipt,
independent build assurance, pilot execution, R generation or P ⇒ R
validation. Independent audits of the parent and this candidate remain pending.

[desc]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L5940-L5948
[bound]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6039-L6047
[construction]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6146-L6161
[join]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6669-L6714
[eq]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6329-L6362
[label]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3221-L3227
