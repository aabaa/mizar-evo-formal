# Images after removal and Put for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**Trial 08 checked five new linked proof rows.** Given a finite map R
on A, a key k and a value v, construct the removal T on B and the write
U on C. The [joint witness](map_image.miz#L451-L540) needs only
`lib_map(R,A)`. Its conclusion includes both original operation contracts
and the set equality

    ec_image(U) = lib_adjoin(ec_image(T), v).

The equality also holds for **any** two results of those operations on
the same input and key. General restriction to an arbitrary subset has
a hand argument below. Its separate linked attempt stopped at intake.

## Exact output tests

Write R(i,y) for [fol_value](../fol/syntax.miz#L207-L229) and L(D,y)
for [ec_listed(R,D,y)](../../checker/rup_transition.miz#L4231-L4235),
meaning some set i in D satisfies R(i,y). All images use the original
[second projection](../../checker/rup_transition.miz#L4999-L5003).
For any set y, with B = A ∖ {k}, the tests are

| Effect | Necessary and sufficient condition |
| --- | --- |
| y belongs to the removal image | L(B,y) |
| y belongs to the Put image | y = v or L(B,y) |
| Removal loses y from the old image | R(k,y) and no L(B,y) |
| Put loses y from the old image | R(k,y), y ≠ v and no L(B,y) |

For example, removing one of two keys storing y leaves y in the image.
Writing y back also preserves it when k was its sole preimage. For an
absent k neither operation loses any value. Put can introduce v even
on the empty map. No distinctness or nonempty-domain hypothesis enters.

## How the checks fit together

* **157 [PlanKeyImage](map_image.miz#L2-L74).** If A ⊆ B ∪ {k}, every
  output of a graph on A occurs at k or at a key in B. Use
  [PlanGraphImageRange](finite_image.miz#L1-L52) to obtain an actual
  key in A. Keep it as the listing witness when it lies in B. Conversely
  either row gives membership by unfolding the original pair codes.
  B may overlap {k}. This lemma only requires the displayed cover.
* **158 [PlanRemoveImage](map_image.miz#L76-L189).** The
  [Remove contract](collections.miz#L111-L118) gives exactly B, hence
  the cover in 157. Apply the graph range law on T and transport the
  **same key and value** in each direction between T and R on B. The
  split for R now gives the loss equivalence.
* **159 [PlanPutImage](map_image.miz#L191-L341).** The
  [Put contract](collections.miz#L101-L109) covers C by B ∪ {k}.
  [PlanGraphLookup](collection_lemmas.miz#L157-L188) and the written
  row force U(k,y) iff y = v. Away from k, use PlanPutRetained twice,
  once for each direction. Apply 157 to U and R with the same B.
  This result needs no removal as input.
* **160 [PlanPutRemoveImages](map_image.miz#L343-L449).** Identify
  the actual removal domain with lib_without(A,k) by testing every
  object. Rows 158 and 159 give a common listing by U on C of both
  ec_image(U) and the removal image with v adjoined.
  [PlanListingUnique](finite_image.miz#L171-L250) lifts agreement on
  set values to equality of the sets, including all object members.
* **161 [PlanMapImageWitnesses](map_image.miz#L451-L540).** Take
  B = lib_without(A,k), T = lib_prefix_rows(R,B), C = lib_adjoin(A,k)
  and U = lib_write(R,A,k,v). The original removal existence statement
  hides these terms. Keep the concrete cut in scope through finite
  subset closure (140), use PlanPutWrite (128) for the same R,k,v
  and instantiate 160. This does not assume either output exists.
  Rows 129 and 146 also check both prior existence and uniqueness
  proofs in this entry. They add no new credit.

### General restriction, hand argument only

For [#298](graph_restriction.miz#L56-L135) take its witness T on an
arbitrary B ⊆ A, without a finiteness assumption. For a set y in
ec_image(T), [#305](finite_image.miz#L4-L52) gives a key i in B
with T(i,y). The transfer from T to R gives L(B,y). Conversely a
witness i for L(B,y) transfers to T(i,y), giving y in ec_image(T).
The graph also gives set members of its image. This proves the desired
range law informally. Trials 01–02 stopped before collection. Neither
gives a checked general restriction result. The deletion case above
uses its own exact domain and contract. No standalone fibre, injective
specialization, #220 bound, open theorem or proof receipt was used.

## Trial 08 source map

ASSURE-06/v1 K/Q X-DATA over FOL-01/v1 and LIB-01/v1, following
[#37](../proof-plan.md). Parent `2a6f8f21f9ea4f25f8e2caac5403ef2bf3969cb4`.
[Language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3 and 13.4,
Chapters 14 and 16. The [pinned A.9 notation limitation](README.md#authority-and-reuse)
remains.

Leave fixed/vocab07/package intact, including [syntax](../fol/syntax.miz)
lines 1–351. Add complete [integers](integers.miz) and
[collections](collections.miz) under src/foundation. In the same directory
create map_image.miz by concatenation without separators. Source lines
are inclusive. Bytes start at zero and exclude the upper endpoint.

| Source | Lines | Source bytes | Entry bytes |
| --- | --- | --- | --- |
| [#216 map_put_full](https://github.com/aabaa/mizar-evo-formal/blob/dafff4973e197a1d7206656768884482082cc28b/formal/foundation/map_put_full.miz) | 1–1855 | 0–60078 | 0–60078 |
| [#213 map_remove](https://github.com/aabaa/mizar-evo-formal/blob/1813c8f2d6a44496e953a1aa2c1809c8872811c6/formal/foundation/map_remove.miz) | 19–409 | 605–13559 | 60078–73032 |
| Same | 564–726 | 18520–23971 | 73032–78483 |
| [checker/rup_transition.miz](../../checker/rup_transition.miz) | 3645–3656 | 113869–114160 | 78483–78774 |
| Same | 4999–5004 | 154289–154461 | 78774–78946 |
| [#262 model_table](https://github.com/aabaa/mizar-evo-formal/blob/3f6049c38bcc1c53996f08cbd461dde7bcb62a5f/formal/fol/model_table.miz) | 324–329 | 10651–10792 | 78946–79087 |
| [collection_lemmas.miz](collection_lemmas.miz) | 150–188 | 6447–7656 | 79087–80296 |
| checker/rup_transition.miz | 4231–4236 | 131264–131399 | 80296–80431 |
| Same | 10451–10456 | 313513–313654 | 80431–80572 |
| [#305 finite_image](finite_image.miz) | 1–53 | 0–1861 | 80572–82433 |
| Same | 171–251 | 5976–8020 | 82433–84477 |
| [map_image.miz](map_image.miz) | 1–540 | 0–17685 | 84477–102162 |

Entry SHA-256 `7b7bc10da44d65c2ca16390c719d413e0a7eda6eafc641039213ff564a66585f`.
The shared pair and graph equality blocks in #213 lines 7–18 and
411–562 match #216 lines 1144–1155 and 6–157 byte for byte.
Suffix lines 464–516 copy #213 lines 662–714 unchanged. All prior
bodies used here check in the same entry with the fixture's shorter
syntax module.

## Unsigned author observations

Fixture processor `8e2656332727cea9d1db689732bab06e8b6cd202`,
prebuilt fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Each fresh package on dev-linux3 used the fixture environment with
`$HOME/.cargo/bin` prepended to PATH, Cargo 1.100.1 offline, one
build job, one thread and GPUs hidden. With FIXED the absolute
fixed directory, the command from each package was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.map_image indexed </dev/null
```

| Trials | Linked comparison outcome |
| --- | --- |
| 01–02 | General restriction via row transfers, then with a narrower dependency prefix. Both stopped at intake. Branch stopped. |
| 03 | Projection split checked (157 items). |
| 04–05 | Removal unproved (158). Citing the row at each transfer and proving the domain cover object by object checked (158). |
| 06 | Put and exact loss checked (159). |
| 07 | Added #305 listing uniqueness and checked equality for both operations (161). |
| 08 | Joint construction and all five new proofs checked (162). |
| 09–20 | Twelve invalid changes to 08 collected 162 each and were unproved. |

Passes exited 0 with Kernel schema 1, zero registration views and
empty stderr. Intake means exit 1 with
`subset.source.unsupported_or_inconsistent`. Both restriction entries
lack an explicit take in PlanRestrictionImage, required by the
[comparison collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4017-L4025).
Unproved means exit 1 with `kernel.theorem.unproved`. The diagnostics
do not identify a failing step. The entries were all distinct.
Only trial 08 counts for the final rows.

Hand counterexamples use k = 0, v = 2, R = {0 ↦ 1} unless varied.

* 09 omits the k case with B empty. 10 tests the whole old domain
  after removal. Both misclassify 1.
* 11 drops the other-key test. Add 3 ↦ 1 and 1 survives. 12 drops the
  old row requirement, so even absent 3 would count as lost.
* 13 omits the new value 2. 14 retains stale 1. 15 allows loss after
  writing 1 back. 16 allows loss with 3 ↦ 1 still present.
* 17 adjoins 0 in place of 2. 18 adjoins 2 to the old image,
  retaining 1. 19 keeps the deleted key in the removal domain.
  20 changes only the proof witness, offering R for U despite R(0,1).

The outer evidence/author record retains exact packages, maps, edits,
invocations, timings and raw streams. No separate local or official-pin
check, normal package acceptance, independent audit, qualification,
original declaration closure, pilot execution, R generation or P ⇒ R
validation. Foundation consistency, MML correspondence, specialist
review and #39 remain open. No changes to original definitions,
representations, axioms, Kernel, TCB, pins, signatures or acceptance.
All prior STOP and HOLD decisions remain.
