# Descent for the finite injection bound ([#39 P0 D](https://github.com/aabaa/mizar-evo-formal/issues/39))

**The comparison Kernel checked [PlanInjectionDescent](injection_bound.miz#L393-L699).
The [original bound](collection_lemmas.miz#L406-L410) remains open and byte-for-byte unchanged.**
A violation at length n yields a violation at a strictly smaller length d.
There is no induction, positivity, choice of predecessors or deletion premise.
[PlanNaturalMinimalLength](injection_bound.miz#L701-L781) separately supplies a
minimal member of any nonempty subset of a natural. The missing step is
forming and using the subset of lengths that actually have counterexamples.

## What decreases

Write Bad(n) informally for existence of A, E, k, R satisfying all five
premises of the original statement and neither k ∈ n nor k = n. The
[range and injectivity predicates](injection.miz#L5-L74) quantify over
**every** stored row. An enumeration has its own key guards. Those guards
never restrict the injection clauses.

1. [EmptyTarget](injection.miz#L13-L68) rules out n = 0. The length of E
   is natural by LibEnumeratesDef and FolSequenceDef. For nonzero n,
   [ZeroMember](injection_bound.miz#L5-L93) uses the minimum of n itself.
   A set member x of that minimum would force self-membership by equality
   or transitivity. The set-member condition covers arbitrary objects, so
   the minimum is empty. Thus k = 0 is also impossible.
2. [The two maxima](injection_bound.miz#L465-L603) give d ∈ n and m ∈ k,
   with both successor laws, using [#195's construction](natural_predecessor.md).
   [Successor monotonicity](injection_bound.miz#L599-L607) now rules out
   m ∈ d or m = d, since either would imply the forbidden comparison.
3. [PrefixStructure](injection_bound.miz#L95-L155) keeps the actual
   restriction P on m from #199, including graph, inclusion in R and
   injectivity. [LastExists](injection_last_exists.miz) gives one y stored
   at m and belonging to A. [PrefixRange](injection_bound.miz#L307-L391)
   uses [Shrink's pair inversion](injection_shrink.miz#L36-L59) on each
   P row and [#200's exclusion](injection_exclusion.miz) at the recovered
   key. All its values belong to the deletion of this y.
4. [DropAtPosition](injection_bound.miz#L157-L305) exposes DropOne's
   relocation at any actual position of y in E. [Carriers](injection_bound.miz#L652-L695)
   obtains a position from the enumeration, then takes that relocation
   for F. The **same** B has, for every object x, x ∈ B iff x ∈ A and x ≠ y.
   P has range in B and F enumerates B at d. Together with naturalness
   of m and failure of its comparison with d this gives Bad(d).

The proof uses the constructive parts of Restrict, Shrink, DropOne and
Predecessor before they hide the witnesses. Their final existential or
general statements are not cited as black boxes. Row 147 cites EmptyTarget
110, ZeroMember 146, the maximum, member and successor laws 140, 143 and
142, Monotone 137, PrefixStructure 116, LastExists 115, PrefixRange 117 and
DropAtPosition 108. Row 117 cites exclusion 114. No additional credit for
old results. As hand controls, a constant graph on two keys defeats
exclusion without injectivity. Deleting the first value of a two-key
identity graph loses the surviving row. At length one deleting the only
value leaves an empty enumeration. No mutation run was made.

## Remaining proof obligation

Informally, start with Bad(n). Descent already supplies a bad d ∈ n.
Separate C inside n by actual Bad(u), with fresh A, E, k, R quantified
for each u. Then C contains d. MinimalLength gives c ∈ C with c ⊆ n
and no member in C. Descent at c gives a bad member of c, hence a
member of C, a contradiction. This also handles the outer endpoint
without assuming n ∈ n. Neither existence of C nor induction has been
assumed in a checked theorem. No universal induction hypothesis has
been mechanically discharged.

In the [comparison term collector][terms] I found no inline separation
term for this formula. The [proof block][block] has no induction step.
Its assumption check compares expressions structurally, while [quantified
variables][bind] get occurrence-specific identifiers. Repeating a raw
universal induction hypothesis in an assumption would thus change its
binders. These are static observations about this entry point. A next
step would need a supported construction of the exact bounded separation
and elimination of its witnesses, or a checked induction rule. No new
definition or processor change was authorized.

## Reproducing the source assemblies

ASSURE-06/v1, LIB-01/v1, FOL-01/v1. Formal parent
`4a18af145fadd9cefa83f4959dce9c4d82222f40`, tree
`11019a7da6dd142059d57e42342b91c1f0e8290c`. The [new file](injection_bound.miz)
contains only same-entry fragments. Its standalone form was never run.
Each check used the complete parent fol.syntax. The two collection
entries (position and descent, including repairs) also used complete
foundation.integers and foundation.collections. Use the [edition 2026
fixture](../../tests/parsing/subsettrans/proof-checks.sh#L145-L155)
with these paths under src and the assembled entry at
`src/foundation/injection_bound.miz`.

The following names denote exact prior package sources. Lines are
one-based and inclusive, with final LF. All byte ranges are half-open.

- D is enumeration_drop_one.miz at the local DropOne commit
  `e6f1d4b36fd4f2470b720eadc99e51f8bc509408`,
  tree `02e5cd9f15f1e42cb55901aa1b68cf4d2a3af1aa`. The supplied original
  statement matches after removing the open marker and terminator. The
  combined package matches the committed source, SHA-256
  `f332803328d00f035344ac35191ff91e6cf628781137c8e1075847dbaeab493f`.
  Its recorded invocation exited 0, row 108 of 109 items. That row in the
  **prior** package is DropOne. In this descent entry row 108 is the new
  fixed-position theorem. Independent audit of DropOne and the parent's
  LastExists and Shrink is pending.
- M is [#202](https://github.com/aabaa/mizar-evo-formal/pull/202) at
  `97ccc1832ad08119cf3efb27e66540755130b25d`, tree
  `de8490c35047cd956bad1062b60c6e632ae7ab4e`, independent PASS per owner.
  Concatenate successor_cut.miz, one LF, natural_extrema.miz bytes
  [183,1335) at `002eee9c3eb36565c5fd97983bd76acdce6e29cb`, then
  successor_monotone.miz bytes [0,3735) and [4726,EOF). The resulting
  19,142 bytes match the accepted package at SHA-256
  `1e57a810b01ba98ae3d6cb6ee25038838c50478edc2e6970abb923dcd08371f1`.
- N is [#195 integration](natural_predecessor.md#exact-comparison-scope),
  SHA-256 `2dc0f928939470a369247c73f0cfad9797b611c714d090c98df8c58d0896ddcc`.
  I, X and L are the parent injection.miz, injection_exclusion.miz and
  injection_last_exists.miz. I lines 70–83 are restriction entry lines
  12–25. H is injection_bound.miz. M and N share the identical extrema
  block. D's two pair constructors match Shrink's exactly. No renaming.

Join these pieces in order with one additional LF between pieces.
Each last piece is the sole new theorem of that comparison.

| Entry | Pieces |
| --- | --- |
| zero | M 1–3, M 403–489, H 5–93 |
| prefix | X 1–3, I 70–83, H 95–155 |
| position | D 1–636, H 157–305 |
| range | X all, I 5–10, I 70–83, D 5–16, D 35–40, H 95–155, H 307–391 |
| ordered | D 1–636, H 157–305, I 5–10, I 12–68, I 70–83, X 5–42, L 5–38, H 95–155, H 307–391, M 5–646, N 38–217, N 225–237, H 5–93, H 393–699 |
| least | M 1–3, M 403–489, N 149–217, H 701–781 |

## Recorded linked comparisons

The supplied prebuilt probe at recorded revision
`6a41df21970ca98c7549e5c134069dd03f91e567` had SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Every distinct package ran once offline with GPU visibility disabled,
60 s CPU and wall limits. From each package root the command was

```sh
/usr/bin/timeout --signal=KILL 60s /data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported foundation.injection_bound indexed
```

| UTC start on 2026-12-25 | Case | Items | Exit | New proof index |
| --- | --- | ---: | ---: | ---: |
| 22:05:27 | zero | 69 | 0 | 68 |
| 22:05:54 | prefix | 63 | 0 | 62 |
| 22:05:55 | position | 109 | 0 | 108 |
| 22:06:21 | range | 70 | 0 | 69 |
| 22:08:12 | descent | 148 | 1 | — |
| 22:08:37 | carrier | 148 | 1 | — |
| 22:09:56 | ordered | 148 | 0 | 147 |
| 22:10:33 | least | 70 | 0 | 69 |

All successes reported Kernel schema 1, zero release registration views
and empty stderr. The 75,283-byte ordered entry hashes to
`84a723316329ca217ebf3d743c4ae76ac1a4ebe8d66071a1cfb8e198c5a02fab`.
Both failed entries returned `kernel.theorem.unproved` without a step
index. The first repair unfolded DropMembersDef at SmallerTarget. The
second specialized the membership law at a later binder as in #195 before
applying the resulting shape at r. This addresses [equality ordering][norm]
during specialization. Only the final combination passed. Both failures
are preserved outside the repository. No old entry was rerun.

Unsigned [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
author comparison. The [language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 13, 14
and 16) was unchanged and unrun. No local-only check, authenticated build,
reusable receipt, pilot execution, R generation or P ⇒ R validation.
No definition, axiom, Kernel, TCB, qualification, #188 signature or HOLD
change. Independent review of this candidate remains pending.

[terms]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L2517-L2689
[block]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3166-L3269
[bind]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L2809-L2861
[norm]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6309-L6354
