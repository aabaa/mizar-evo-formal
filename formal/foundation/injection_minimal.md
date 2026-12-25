# Finite injection bound by a least counterexample

[Formal #208](https://github.com/aabaa/mizar-evo-formal/issues/208) · ASSURE-06/v1,
LIB-01/v1 and FOL-01/v1. **The linked comparator checked the entire
[original formula](collection_lemmas.miz#L406-L410) as the first conjunct of
[PlanFiniteInjectionBoundForms](injection_minimal.miz#L474-L501)** at index
164 of 165. The second conjunct identifies both all-row predicates for
arbitrary R and A. It supplies no hypothesis. This is one mathematical
bound. The original declaration remains open in its file. Neither that
file nor the new fragment on its own was checked.

## Proof

Write C(q) for [plan_bad_lengths(q)](injection_bad_lengths.miz#L4-L31).
Its members are lengths in q with a witnessed failure of the bound.
The one new private definition [plan_first_lengths(q,C)](injection_minimal.miz#L4-L13)
separates inside C. For a set c its test is precisely the conclusion
matrix of [PlanNaturalMinimalLength](injection_bound.miz#L701-L781).
It requires c in C and q, naturalness, c ⊆ q and no d in c belonging to C.
Each set witness in the object test equals the same x. The guard x in C
bounds the construction independently of x. The result is absent from
the test, so [bounded separation][sep] provides existence and
extensionality gives uniqueness. No induction principle is assumed.

1. [Inclusive](injection_minimal.miz#L15-L92) uses the parent’s
   [successor construction](../source/parsing.miz#L314-L521) at n.
   For q = n ∪ {n}, insert n in C(q) with A, E, k, R themselves.
   The enumeration makes n natural. Thus q is natural, C(q) is a
   nonempty subset of q and the minimum lemma supplies a first length.
2. [ExcludeFirst](injection_minimal.miz#L94-L398) rules out a first
   length c for any supplied failure at c. It reuses the
   [concrete descent argument](injection_bound.miz#L409-L644) through
   the nonzero cases, greatest members d of c and m of k, and successor
   monotonicity. In particular neither m ∈ d nor m = d is possible.
   [Minimality](injection_minimal.miz#L247-L275) gives d ∉ C(q), but
   d ∈ c ⊆ q. The last row at m supplies y in A. At its position i in E,
   [the four witnesses](injection_minimal.miz#L331-L390) are the deletion
   B = A ∖ {y}, the relocation of E at d and i into B, m, and the
   restriction of R to m. The restriction has its whole range in B and
   remains injective. The relocation enumerates B at d. These terms put
   d in **the same C(q)** before leaving the position block. No
   existential conclusion of PlanInjectionDescent occurs in this entry.
3. [Comparison](injection_minimal.miz#L400-L472) opens the four
   [listing guards](injection_bad_lengths.md#what-the-set-contains) at c
   and applies ExcludeFirst. This contradicts Inclusive at q = succ(n).
   [Forms](injection_minimal.miz#L474-L501) unfolds just the two predicates
   at the closed formula. This avoids repeating quantified premises in
   an assumption, where the collector compares [binder identifiers][bind]
   [structurally][assume]. The original conclusion is still k ∈ n or k = n.

As hand checks, zero belongs to its successor, and equal lengths satisfy
the equality branch. At length one deleting the sole value leaves an
empty carrier. Dropping injectivity would allow a constant graph on
two keys into a singleton. Dropping range containment would allow two
distinct values with one outside it. No altered statement was run.

## Reproduction and limits

Formal parent `1289c9f78120e5679ca401be2bdc3220837232c6`, tree
`a0b2145d50796bcc022e4852d6f05402459ad95d`. Use the
[edition 2026 fixture](../../tests/parsing/subsettrans/proof-checks.sh#L145-L155)
with the complete parent fol.syntax, foundation.integers and
foundation.collections. For the final entry at
`src/foundation/injection_bound.miz`, join these pieces with an extra
LF between pieces, retaining their final LFs. Lines are one-based and
inclusive. Byte intervals are half-open.

| Piece | Selection |
| --- | --- |
| [Ordered assembly O](injection_bound.md#reproducing-the-source-assemblies) | Bytes [0,63994), through ZeroMember, before the descent comments |
| [injection_bound.miz](injection_bound.miz#L701-L781) | Lines 701–781, also bytes [5082,7679) of least |
| [injection_bad_lengths.miz](injection_bad_lengths.miz) | Entire file |
| [parsing.miz](../source/parsing.miz#L314-L521) | Lines 314–521 only, including PcSupportMakeSuccessor |
| [injection_minimal.miz](injection_minimal.miz) | Entire file |

O has SHA-256 `84a723316329ca217ebf3d743c4ae76ac1a4ebe8d66071a1cfb8e198c5a02fab`.
The final entry is 95,658 bytes with SHA-256
`5915e639c80657f293155c14da823c7833e89fad15c1302dae06f5f0274b04bd`.
The [comparison processor][processor] revision record is
`6a41df21970ca98c7549e5c134069dd03f91e567`. The prebuilt imported probe
has SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
From each package root with Cargo offline, GPUs hidden, one Rayon and
OpenMP thread and soft and hard CPU limits of 60 seconds, the command was

```sh
/usr/bin/taskset -c 2 /usr/bin/timeout --signal=KILL 60s "$imported" foundation.injection_bound indexed
```

| UTC start, 2026-12-25 | Case | Collected | Exit | New result |
| --- | --- | ---: | ---: | --- |
| 23:19:38.769118 | inclusive | 162 | 0 | Definition 160, Inclusive 161 |
| 23:20:25.489542 | exclude | 163 | 0 | ExcludeFirst 162 |
| 23:21:57.982569 | comparison | 164 | 1 | kernel.theorem.unproved |
| 23:22:21.647990 | split | 164 | 0 | Comparison 163 |
| 23:22:55.264810 | forms | 165 | 0 | Forms 164 |

Every success returned Kernel schema 1, zero release registration views
and empty stderr. The failure supplied no leaf index. The original
Result step combined seven atoms, exceeding the [six-atom limit][six].
The only correction first [builds the failure conjunction](injection_minimal.miz#L461-L470)
under the denied conclusion. Each conjunct follows separately.
The [previous two attempts](injection_bad_lengths.md#remaining-obligation)
remain stopped. No earlier input was rerun.

Unsigned [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
author evidence. The [language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 13, 14
and 16) remains unchanged and unverified here. Independent audit and
source-to-binary assurance remain outstanding. No local-only verdict,
reusable receipt, pilot execution, R generation or P ⇒ R validation.
No change to public definitions, axioms, Kernel, TCB, authority, #188 or HOLD.

[processor]: https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567
[sep]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6039-L6047
[bind]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L2829-L2837
[assume]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3220-L3237
[six]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L4963-L5005
