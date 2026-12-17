# From a group index to the type child

[Formal #60][request] · [processor integration][integration] · [site transcript](comparison/groups.txt)

**The list lookup checks locally and through imports. The group match at
the hit remains open.** This is the strict importing SubsetTrans comparison
on `09c54809`. The [#106 inputs and results][previous] remain separate.

## Three paths to the prefix

In [pilot_terms](terms.miz#L391-L433), the guard puts i in pc_length(L).
[PcLengthDef](../../../formal/source/parsing.miz#L177-L185) cannot have
returned the empty default on this path. The sequence and the translation
of [PcGetDef](../../../formal/source/parsing.miz#L169-L176) to
[pilot_get](leaves.miz#L100-L124) are separate Algorithm obligations.

[PilotGroupRead](singleton.miz#L1110-L1179) takes only the sequence,
the bound and this lookup relation. Totality and functionality exclude
both fallback reasons. Every stored value agrees with g, so the actual
pair (i,g) belongs to L. The proof inverts that pair in each list using
the existing object-level Kuratowski code. No supplied value witness,
known length or inequality between the provider's two children is needed.

| [List](terms.miz#L11-L27) and index | Parent of g | Prefix cursor, gap and site |
| --- | --- | --- |
| [Client](whole.miz#L114-L139), 0 | Child 1 of the theorem item | Restricted body at r, pilot_lead(2), 2 |
| [Provider](whole.miz#L38-L58), 0 | Parameters, child 0 of the block | Direct prefix at d, pilot_indent, 0 |
| Provider, 1 | Child 2 of the declaration | Restricted body at r, pilot_lead(1), 1 |

Here numerals abbreviate the Formal ordinals. The two body paths use
[PilotRestrictedMatchDef](restricted.miz#L26-L36). In each case the list
selects child zero of the parent. For cursor p0 and gap G, open
[PilotPrefixMatchDef](cursor.miz#L128-L136) and keep its witness h.
Substitution of g gives the group at pilot_start(p0,G), index pc_right(p0),
keyword pilot_at(C,p0), the indicated site and end h. This keyword is
independent of the binder a at j. The inner loop writes neither i nor g.
These are the [draft steps in the Algorithm](terms.miz#L400-L432).
The [guarded sequence through prefix](comparison/groups.txt#L66-L128)
and the [hit itself](comparison/groups.txt#L129-L135) all stop at collection.

## Reads and projections

* [PilotCoordinates and PilotExactDomain](singleton.miz#L1181-L1235)
  prove the two [earlier comparison statements](inversion.miz) inside
  the strict graph. The first identifies both coordinates even on the
  diagonal. The second cuts the graph to its shaped rows using PilotRowsDef.
  A stored pair survives this cut, so its first coordinate is in the
  domain. Neither proof imports Base. No new definition was added.
* [PilotStoredNode](binding.miz#L177-L201) uses the exact domain,
  sequence, matched row and lookup to identify the returned node and
  bound its key. At g the [group match](group.miz#L91-L112) must still
  supply that row and type data at w. The [field splits](projections.miz#L136-L152)
  must recover the singleton child list. Then PilotSingleRow supplies its
  sequence and [PilotMatchedChild](binding.miz#L5-L44) identifies t with
  w given the lookup at zero.
* [PilotTypeLookup](binding.miz#L203-L263) recovers the in-range read at t
  from its matched type data, sequence, exact domain and lookup. Under the
  projection at that very row it gives object at site 1 and notation
  elsewhere. The [actual node reads, classification and const equality](comparison/groups.txt#L136-L206)
  still stop before the Kernel. Connecting the actual pc_get and field
  operations to those relations remains open.
* [Projection and limits](comparison/groups.txt#L1-L65) still lack the
  two split results and the six successors respectively. The general
  inversions now have strict mathematical proofs. The original quantified
  projection, scale, scaled membership, limits and split membership stop
  at collection. Only the two transfer equalities pass in that range.

## State and negative controls

[O §§20.1.4, 20.4.2 and 20.13.3][vc] and the [independent VC rule](../../../formal/source/algorithms.md#reference-vc-judgment)
require a fact at the relevant program point. Both normal exits must
support selection. [Insert p := s](comparison/groups.txt#L326-L361)
after it. The old selection and the write using the new p pass separately,
as does nonzero. Repeating selection immediately before the constructor
passes at the unchanged join and fails in the Kernel after reassignment.
[Reassigned](comparison/reassigned.miz) proves both memberships and
nonbinding for the object arm with distinct tags and different constructor
rows. Claiming binding instead fails in the Kernel. Distinct serials alone
are insufficient here. No site check combines those facts.

[Reset, swap and unclassified tag](comparison/groups.txt#L260-L313)
retain the [#106 distinctions](binding.md#what-the-comparison-checked).
[False prior and stale-state controls](comparison/groups.txt#L362-L414)
fail even when the false claim is repeated after the write. A read of
old row on both the prior and RHS passes. Using the new row in its place
fails. An intervening assignment stops collection. Damaging write
membership breaks that check alone. Nonzero survives independently.

The [producer edits](comparison/groups.sh) test the index and lookup,
all three positions, swapped coordinates, an empty domain cut, omitted
exactness, the wrong lookup key, missing matched data or projection,
both reversed tag claims and missing scale. All 14 reach
`kernel.theorem.unproved`. Some break a derivation of a true statement,
including omission of exactness. The [flat and nested single-citation
controls](comparison/groups.txt#L314-L325) and [original binding](comparison/groups.txt#L254-L259)
all stop at `subset.source.unsupported_or_inconsistent`. Replay in that
order when named predicate collection lands. The variable versions must
still agree before applying PilotSelectionBinding.

## Reproduction

Formal base `58de8b751b66fa52e276261871373667543d0661`, INIT-02/v1,
O `22d63fd0673b9b00e589ef4c363f67ca350277ec`, pair E
`9a1ca42bbf29c1658fd166f067527a658d2b3b9e`. Use Rust and Cargo 1.99.1,
cached dependencies, Formal history and the [owner-held comparison](binding.md#reproduction-and-counts)
`09c54809c52571c1300f9ac5ce12dcfe92014306`, tree
`3d4e7fbf96e37901f706a7129a08789c91f7b883`. No repin or #162 result.

```bash
export UPSTREAM=/path/to/comparison.git LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash tests/parsing/subsettrans/proof-checks.sh --pilot-groups
```

The [recipe](comparison/groups.sh) checks the 31-source package listing
SHA-256 `df853b9ad9406be12a6d002decc6f2f8680a3869fe84c6f5f23264cee48d5e98`.
It retains inputs, statuses and both streams under the printed directory.
Shared source intake, snapshot and Kernel can mask common errors.

| Check | Result |
| --- | --- |
| Local and linked | 322 items each for singleton, 329 each for binding. Linked scan 94. Counts overlap. Three new helpers, 131 cumulative. The two inversion statements count once. 18 historical originals in place. |
| Actual sites | 8 of 40 pass. Five applications among 74 cited helpers in 127 occurrences, two memberships and one uncited nonzero. **1/4** originals. Including mutations, 18 of 66 pass, ten fail in the Kernel and 38 stop at collection. |
| Entries | 504 / 1209 / 377 / 118 references. Selected typing stops at `algorithms.unsupported_source_types`. Imported source checks of cursor, whole and terms stop at collection. Strict package verification stops at `source.parsing: kernel.definition.existence`. |
| Assurance | Loops 0/3, normal returns 0/2, strict executions 0, independent R 0 and integrated P ⇒ R 0. M1c and G3 remain open. |

[request]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7822208934
[integration]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7822482529
[previous]: https://github.com/aabaa/mizar-evo-formal/pull/106#issuecomment-7821847276
[vc]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1670-L1722
