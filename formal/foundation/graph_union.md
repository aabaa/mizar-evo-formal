# Actual row and domain unions for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**Partial result.** Trial 11 checked four new linked proof rows. Given
graphs R on A and S on B, [PlanUnionCoverageRows](graph_union.miz#L150-L332)
takes T = trc_union(R,S) and D = trc_union(A,B). It proves both membership
tests for every object, that all keys are sets, pair shape, totality
and the finite union contract on D when A and B are finite. A separate
proof identifies the second projection of this same T. The disjoint-key
functionality branch **stopped**. There is no checked conclusion here
that T is a graph or a finite map.

## Checked argument

| Index | Proof | Reason |
| --- | --- | --- |
| 167 | [PlanFiniteDomainUnion](graph_union.miz#L1-L65) | Open the possibly repeating listing of B supplied by [FolFiniteDef](../fol/syntax.miz#L237-L244). Apply #219's PlanUnionAtLength at that actual length. Its [lib_union](collections.miz#L120-L125) gives exactly the object test of [trc_union](../../tracer/values.miz#L8-L12). Extensionality identifies the two sets. |
| 168 | [PlanUnionSide](graph_union.miz#L67-L148) | Enlarging the key bound preserves the coordinates of every old pair. Enlarging the row set preserves a witness at every old key by [EcValueIncluded](../../checker/rup_transition.miz#L821-L841). |
| 169 | [PlanUnionCoverageRows](graph_union.miz#L150-L332) | Prove all four inclusions in the two unions. Apply 168 to each side. Every object of T comes from one side, so [EcRowsProject](../../checker/rup_sequence.miz#L104-L139) gives a pair with key in D. Every key of D comes from one side and has an output. Apply 167 to D. |
| 170 | [PlanUnionImageProjection](graph_union.miz#L334-L463) | For arbitrary R and S, a witness t to [ec_image](../../checker/rup_transition.miz#L4999-L5003) membership for x gives the object ec_literal(t,x) on one side. Keep t going forward and from either side going back. Extensionality gives ec_image(trc_union(R,S)) = trc_union(ec_image(R),ec_image(S)). |

These results allow empty inputs and repeated outputs. They need no
compatibility premise because [ec_total](../../checker/rup_sequence.miz#L146-L150)
only asserts existence. For instance, at a common key with two distinct
outputs both pairs survive. No supplied merged result enters row 169.

## Disjoint case, hand argument only

Test row 169's all-object law at fol_pair(i,y). By
[FolValueDef](../fol/syntax.miz#L213-L217), T(i,y) iff R(i,y) or S(i,y),
even outside D. If T(i,y) and T(i,z) come from opposite sides,
[PlanGraphLookup](collection_lemmas.miz#L157-L188) puts i in A and B,
contradicting disjointness. On either single side the same lookup theorem
gives y = z. With row 169 this would give [fol_graph(T,D)](../fol/syntax.miz#L219-L229)
and, for finite A and B, [lib_map(T,D)](collections.miz#L87-L91).
For A empty, T and D reduce to S and B. For two empty domains there are
no pairs. Two distinct keys storing the same value still contribute only
one image member. These are mathematical consequences by hand.

Trials 05–07 attempted PlanUnionValue and PlanDisjointSingle together.
The last two collected both but returned no successful indexed rows.
The diagnostic identifies neither theorem nor proof step. Both remain
uncredited. The second repair ended that branch. No dependent graph,
map or compatible-overlap proof was attempted. The independent construction
uses only the successful prefix of 04. No #312 fibre or #317 arbitrary
restriction trial was reopened.

## Prior results and scope

[ASSURE-06/v1](../assure06.md) K/Q X-DATA, following [#37](../proof-plan.md).
The parent and Formal PR searches for union, disjoint, graph, map and
merge yielded no prior general disjoint-key graph construction.
[#182](https://github.com/aabaa/mizar-evo-formal/pull/182) extends by one
fresh row. [#216](https://github.com/aabaa/mizar-evo-formal/pull/216)
writes a single key, [#298](graph_restriction.md) cuts one graph,
[#301](https://github.com/aabaa/mizar-evo-formal/pull/301) concerns
signature extension and [#317](map_image.md) compares removal and Put
images. [#305](finite_image.md) proves image finiteness.

The sources at the following PR heads matched the recorded SHA-256
values in the [#222 assembly](https://github.com/aabaa/mizar-evo-formal/blob/c6b60daecfc618afef4bb0891dd7003d979027d9/formal/foundation/finite_set_operations.md).
These are prior linked comparison results. No old input was run.

* [#210](https://github.com/aabaa/mizar-evo-formal/blob/33903ba4d8d6bad8ea13ecf586cf420ce8e8602e/formal/foundation/finite_subset.miz#L317-L378)
  proves finite subset closure given a finite bound. It supplies no
  binary union bound and is unnecessary here.
* [#219](https://github.com/aabaa/mizar-evo-formal/blob/45f2474b99a9a1d241c8aca143507176841d5270/formal/foundation/finite_union_full.miz#L2223-L2326)
  supplies the endpoint and existential union proofs. Both bodies checked
  here at 149 and 151. Row 167 uses 149, adapting the listing introduction
  in 151. The conditional #214 result is absent.
* [#222](https://github.com/aabaa/mizar-evo-formal/blob/c6b60daecfc618afef4bb0891dd7003d979027d9/formal/foundation/finite_set_operations.miz#L2758-L2834)
  gives joint set operations. Its first 73,819 bytes equal #219 and the
  next 14,030 equal #210 from line 4. Only #219 is needed here.

## Trial 11 source map

Formal parent `af4cf6a4e171f628cc26b7bef2491eb774e848d1`.
[Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3, 13.4 and
Chapters 14 and 16. The [A.9 notation caveat](README.md#authority-and-reuse)
remains. Keep fixed/vocab07/package intact, including [FOL-01 syntax](../fol/syntax.miz)
lines 1–351. Under src/foundation add the complete LIB-01 [integers](integers.miz)
and [collections](collections.miz) files. Concatenate the following slices
without separators there as graph_union.miz. Lines are inclusive and bytes
are zero-based with exclusive ends.

| Source | Lines | Source bytes | Entry bytes |
| --- | --- | --- | --- |
| [#219 finite_union_full.miz](https://github.com/aabaa/mizar-evo-formal/blob/45f2474b99a9a1d241c8aca143507176841d5270/formal/foundation/finite_union_full.miz) | 1–2326 | 0–73819 | 0–73819 |
| [tracer/values.miz](../../tracer/values.miz) | 8–13 | 438–584 | 73819–73965 |
| [collection_lemmas.miz](collection_lemmas.miz) | 118–129 | 5421–5728 | 73965–74272 |
| Same | 150–189 | 6447–7657 | 74272–75482 |
| [checker/rup_transition.miz](../../checker/rup_transition.miz) | 3645–3656 | 113869–114160 | 75482–75773 |
| Same | 4999–5004 | 154289–154461 | 75773–75945 |
| [checker/rup_sequence.miz](../../checker/rup_sequence.miz) | 8–20 | 334–629 | 75945–76240 |
| Same | 104–150 | 3150–4482 | 76240–77572 |
| checker/rup_transition.miz | 821–842 | 25944–26509 | 77572–78137 |
| [graph_union.miz](graph_union.miz) | 1–463 | 0–15238 | 78137–93375 |

Entry SHA-256 `659e609247eac57655bcc78fd528c3e164d762cd42e284a769d2e00b441da52e`.
The original lookup proof checks at 156. It supplies no new proof credit.

## Unsigned observations

Fixture processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
Prebuilt fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Each new package on dev-linux3 used the fixture environment with Cargo
1.100.1 offline, one job, one thread, GPUs hidden and the Cargo bin
directory prepended to PATH. From each package with FIXED absolute

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.graph_union indexed </dev/null
```

| Trials | Linked comparison |
| --- | --- |
| 01–02 | Eliminating the existential union directly was unproved. Keeping the listing endpoint in scope passed (161 each). |
| 03–04 | Side inclusion unproved (168). Separate projections, EcValueIncluded and pointwise totality passed (169). |
| 05–07 | Quantified disjointness stopped at intake. Pointwise disjointness with an explicit pair, then specialized membership and separated mixed cases, both unproved (172). STOP. |
| 08–09 | Independent coverage unproved, then passed with explicit inclusions and separate side projections (170 each). |
| 10–11 | Projection unproved, then passed with separate preimages for the two reverse cases and an explicit equality witness (171 each). |
| 12–21 | Ten invalid variants of 11 each collected 171 and were unproved. |

Passes exited 0 with Kernel schema 1, zero registration views and empty
stderr. Only 11 counts for final proofs. Intake means exit 1 with
`subset.source.unsupported_or_inconsistent` before collection. Unproved
means exit 1 with `kernel.theorem.unproved`. Each entry was distinct.

Hand counterexamples for the controls use a single row 0 ↦ 1 on the
nonempty side. In 12 take A empty and B a singleton to expose omission
of B. In 13 take R = T with one row and D empty. Reversing inclusion
loses the key bound. In 14 take A = D a singleton and T empty. Reversing
the row inclusion loses coverage. With R empty and S nonempty, 15
requires intersection, 16 omits B, 18 requires R total on D, 19 takes
R as T and 20 repeats the left image. With S empty and R nonempty, 17
bounds pairs by B and 21 repeats the right image. Rejection alone
establishes no counterexample.

Exact packages, maps, edits, invocations, timings and streams are in
evidence/author. Shared tool and fixture errors remain possible. No
separate local or official-pin check, normal package acceptance, reusable
receipt, independent audit, original target closure, pilot execution,
R generation or P ⇒ R validation. No definition, representation, axiom,
Kernel, TCB, pin, signature or qualification changes. Foundation consistency,
MML correspondence, specialist review and #39 remain open. All HOLD.
