# Binding at the first hit

[Issue #60][request] · [processor handoff][handoff] · [actual assertions](terms.miz#L438-L486) · [release transcript](comparison/binding.txt)

**The original binding assertion remains open.** On comparison processor
`09c54809` the first new obligation, [recovering the matched group at g](comparison/binding.txt#L25-L32),
stops at collection. The two memberships and post-write nonzero pass
individually. The [final predicate](comparison/binding.txt#L126-L131) at
bytes [28795,28904) never reaches the Kernel. This leaves **1/4** original
assertions accepted. The formula at [#105 lines 461–462][original] is
unchanged. Its justification now cites PilotMatchedBinding.

## Where the premises come from

[O §20.4.2][assert] requires an assertion to hold at its own program
point. Under [§20.13.3][vc] the match precondition, the loop cutpoints
and the reaching branch must support the following argument. It is a
draft in the Algorithm. The [four separate proofs](binding.miz) check
locally and through imports with their stated hypotheses.

1. At the hit, the scan has read g from L at i. The [provider](whole.miz#L38-L58)
   lists its parameter group and the group in its restricted body, in
   that order. The [client](whole.miz#L114-L135) lists only the group in
   its restricted body. The sites are respectively 0, 1 and 2.
   [PilotPrefixMatchDef](cursor.miz#L128-L136) supplies a group match
   at child zero of the corresponding parent. Its keyword token need
   not be the binder a at this hit. Recovery of this match needs the
   actual list lookup and inversion of [the one- and two-element lists](terms.miz#L11-L27).
   The [Base comparison](slots.miz#L105-L155) supplies no strict premise.
2. The [group match](group.miz#L91-L112) gives a row for g with children
   `src_seq1(w)` and [type data](leaves.miz#L14-L21) at w. Projecting
   that list from the actual read of g, showing it is a sequence of
   length one and establishing the child lookup remain obligations.
   [PilotMatchedChild](binding.miz#L5-L44) uses those inputs, exhibits
   the pair at zero and applies PilotGetRow to identify t with w.
   It transfers the same type data to t.
3. Write z for `pc_get(I.nodes, t)` and k for `pc_tag(z)`.
   [PilotTypeReadDef and PilotTypeProjectionDef](binding.miz#L46-L60)
   require a sequence, an in-range row at t and the two field implications
   specialized from [the earlier node projection](terms.miz#L250-L252).
   The implications alone can both be vacuous. [PilotMatchedTag](binding.miz#L62-L103)
   uses functionality at t to identify z with the actual type row.
   Site 1 forces the object row. The other sites force the notation
   row with detail pilot_set. Only then does projection give the disjunction.
4. The immutable declaration fixes tag = k. No write changes I or t.
   On the object exit p is o. On the other exit p remains s, even for a
   third tag. No write changes p before the constructor reads it.
   [O §20.1.4][write] and the [independent assignment rule][scalar]
   give the new row r the constructor value at that p.
   [PilotMatchedBinding](binding.miz#L105-L146) requires tag = k, uses
   p as the common witness for both memberships and applies
   [PilotSelectionBinding](tables.miz#L385-L408) at k. It requires
   neither tag separation nor the old value of row.

## What the comparison checked

The release API selects a complete assertion by starting byte. In
`crates/mizar-checker/src/source_sequent.rs` at the comparison revision,
`check_assertion_instance` (lines 3830–4054) first requires a binary
built-in predicate. The existential group goal and the final named
predicate fail this test. The uncited equality for tag follows a const
declaration. The supported uncited transfer requires an assignment
and prior evidence. The API also lacks general nested term and field
lowering here. [Direct citation of PilotSelectionBinding](comparison/binding.txt#L198-L209),
even with the fourth argument reduced to tag, stops at the same diagnostic
`subset.source.unsupported_or_inconsistent`. No refutation follows.

| Program sites | Result on this graph |
| --- | --- |
| [Match through tag equality](comparison/binding.txt#L25-L78) | All eight stop at collection. The scan invariants, earlier lookup, candidate and zero-row assertions are unproved inputs to the draft. |
| [Selection through nonzero](comparison/binding.txt#L79-L108) | All five pass separately. Two definition checks, two theorem applications and one uncited original. |
| [Separation and chosen membership](comparison/binding.txt#L109-L118) | Both stop at collection. These remain obligations of the older serial route. |
| [Binding equality and original predicate](comparison/binding.txt#L119-L131) | The candidate-set equality passes even without a member. The binding predicate stops at collection. |

The Kernel checks one producer and one selected goal at a time
(`crates/mizar-kernel/src/checker.rs`, lines 5704–5726).
The uncited nonzero proof skips write membership and the write equality.
No accepted sequence here joins selection, write and tag evidence or
discharges all intervening assertions.

* [Reset and swap](comparison/binding.txt#L132-L179). A zero write fails
  membership and nonzero in the Kernel. Exchanging initializer and overwrite
  fails selection. Selection with the reversed arguments, write membership
  and nonzero pass. Both mutated binding sites stop at collection.
* [PilotSwappedBinding](binding.miz#L148-L175) proves the consequence
  of that reversed selection and actual write for distinct, recognized
  tags. The row is nonzero. It binds exactly when the two constructor
  rows coincide. [Fixed-arm controls](comparison/serials.miz) prove
  nonbinding for different rows on each arm and binding for equal rows.
  Claiming binding on either unequal arm fails in the Kernel. No inference
  from distinct serials to distinct rows is assumed. Equal rows are a
  conditional boundary case. The [older #161 cases](state.md#which-serial-was-written)
  copy supplied values in extracted Algorithms and retain separate credit.
* [Changing the tag initializer to zero](comparison/binding.txt#L180-L185)
  leaves the selection proof intact. OtherTag proves that for any tag
  outside the two choices, s belongs but its row cannot bind.
  [Damaging the write membership](comparison/binding.txt#L186-L197)
  fails that check while nonzero survives. [Inserting p := s after
  selection](comparison/binding.txt#L210-L233) leaves both isolated
  memberships and nonzero intact. For an object hit with different
  rows this loses the binding. A proof across sites must check the
  version of p.
* [Eight premise omissions](comparison/binding.sh) each collect 241
  items then fail at `kernel.theorem.unproved` in the linked producer.
  They remove the singleton equation, child read, matched type data,
  node read, field projection, tag equality, selection or write, one
  at a time. These are failures of the supplied derivations.

## Reproduction and counts

Formal base `82844ae99f36e9546b9def73f66afcd759033818`. The [#105 replay](assignment.md)
now restores that revision from Git. Its [signed evidence][receipt] and
the #104 and #161 inputs stay unchanged. O remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` and pair E remains
`9a1ca42bbf29c1658fd166f067527a658d2b3b9e`.

Use Rust and Cargo 1.99.1, cached dependencies and Formal history. Set
UPSTREAM to a repository containing the [local comparison][candidate]
`09c54809c52571c1300f9ac5ce12dcfe92014306`, tree
`3d4e7fbf96e37901f706a7129a08789c91f7b883`. [Recovery instructions][recovery]
use the owner-held bundle on #160 `5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97`.
The public Formal branch alone cannot supply the candidate.

```bash
export UPSTREAM=/path/to/comparison.git LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash tests/parsing/subsettrans/proof-checks.sh --pilot-binding
```

The [recipe](comparison/binding.sh) checks the 30-source package listing
(SHA-256 `7d880c5f1b53591eb7f781f4817b2408ed1b596ec158b1f543dbe1d07a0aea7d`)
and retains stdout, stderr and exit codes in the printed directory.
Shared sources, parser, loader, fixture snapshot, checker and Kernel can
mask common errors. No reusable proof artifact was issued.

For the two collection stops alone, set W to that printed directory
and run the following from the reconstructed package. Each call must
print the complete source assertion and 1132 resolved references before
exiting 1. Neither should print a producer or a candidate.

```bash
cd "$W/matched"
"$W/target/debug/application" tests.parsing.subsettrans.terms 25951
"$W/target/debug/application" tests.parsing.subsettrans.terms 28795
```

| Stage | Observation |
| --- | --- |
| Local and linked mathematics | 241 items each. Four new helpers bring the cumulative total to 128. The 18 existing in-place originals are unchanged. |
| References | 504, 1132, 377 and 118 for whole, terms, reference and check. |
| Helper applications | The same five pass. #105 had 5/66 in 119 citation occurrences. The draft replaces PilotSelectedRow with three new helpers, giving **5/68** in 125 occurrences. |
| Selected assertions | 38 calls including controls. 16 accepted, four Kernel failures and 18 collection stops. Only eight successes on the unmodified entry count. Projection and limits remain open. |
| Whole entry and ordinary package | Selected typing stops at `algorithms.unsupported_source_types`. Strict `cargo mizar verify --locked --offline` stops at `source.parsing: kernel.definition.existence`. |
| Loops and normal returns | **0/3** and **0/2**. |
| Strict execution, independent R and integrated P ⇒ R | **0**, **0**, **0**. M1c and G3 remain unmet. |

[request]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7820993755
[handoff]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7820986694
[original]: https://github.com/aabaa/mizar-evo-formal/blob/82844ae99f36e9546b9def73f66afcd759033818/tests/parsing/subsettrans/terms.miz#L444-L463
[receipt]: https://github.com/aabaa/mizar-evo-formal/pull/105#issuecomment-7812236383
[candidate]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7811916642
[recovery]: https://github.com/aabaa/mizar-evo-formal/pull/105
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L640-L649
[vc]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1670-L1722
[write]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L249-L276
[scalar]: ../../../formal/source/algorithms.md#reference-vc-judgment
