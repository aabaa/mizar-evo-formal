# Finite image of a graph for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

[PlanFiniteImage](finite_image.miz#L365-L418) passed the linked source
comparison in trial 08 with just these hypotheses and conclusion.

    fol_graph(R, A) & fol_finite(A)  ⇒  fol_finite(ec_image(R))

The image is the [actual second projection](../../checker/rup_transition.miz#L4999-L5003).
No finite codomain, injectivity, ordering or nonempty domain is assumed.
The proof constructs a sequence of the **same length** as any given
listing of A. Its entries may repeat.

## Checked argument

| Row | Result in the [proof suffix](finite_image.miz) |
| --- | --- |
| 113 | [PlanGraphImageRange](finite_image.miz#L4-L52) gives set membership and the exact range on the graph domain. |
| 114 | [PlanImageListing](finite_image.miz#L56-L169) proves the two directions of the composite listing law. It needs only the range clause for L and graph status for R. |
| 115 | [PlanListingUnique](finite_image.miz#L172-L250) lifts agreement on set values to equality of the two sets by transferring arbitrary objects in both directions. |
| 116 | [PlanImageSequence](finite_image.miz#L254-L361) constructs T, proves it is a sequence on n listing the image, and proves ec_image(T) = ec_image(R). |
| 117 | [PlanFiniteImage](finite_image.miz#L365-L418) takes L and n from finiteness of A and supplies T and n to the original finiteness test. |

Write R(x,y) for fol_value(R,x,y). The [graph and sequence definitions](../fol/syntax.miz#L207-L235)
require exact domains. In particular, a row R(x,y) recovered from the
[object pair code](../../checker/rup_transition.miz#L3645-L3655) has x in A
by [PlanGraphLookup](collection_lemmas.miz#L157-L188). Conversely any such
row puts y in the projection. Rows 113 and 115 give ec_image(L) = A for a
sequence L on n listing A. This supplies the middle bound for
[PlanCompositionGraph](graph_composition.miz#L113-L194). The last bound
is ec_image(R) ⊆ ec_image(R). Hence the [existing separation](graph_composition.md#candidate-excerpt)

    T = term_composition(n, ec_image(R), L, R)

is a graph on n. Naturalness of n comes from the same input sequence.

* Given y in ec_image(R), take x in A with R(x,y). The listing gives
  i in n with L(i,x). Use x as the intermediate witness and i as the
  output position. ModelCompositionCell gives T(i,y).
* Given i in n with T(i,y), the same cell law gives term_path(L,R,i,y).
  Its last row R(x,y) witnesses membership in ec_image(R).

This is exactly [ec_range](../../checker/rup_transition.miz#L10451-L10455)
with [ec_listed](../../checker/rup_transition.miz#L4231-L4235). Apply
113 and 115 again to identify the projection of T. Row 117 unfolds
both predicates in the witness for [FolFiniteDef](../fol/syntax.miz#L237-L244).
The guards L in model_holder(L) and n in ec_bits(L,n) hold by reflexivity.
For empty A there are no rows to lift. Repeated keys in the listing and
different keys of R with a common output both permit repeated outputs.

## Relation to earlier work

* [#174](https://github.com/aabaa/mizar-evo-formal/pull/174) opens the
  same two witnesses in [EcEnumerationExists](../../checker/rup_transition.miz#L10457-L10503).
  Here no conversion to [distinct enumeration](collections.miz#L68-L76)
  is needed. Row 115 adapts the object argument of
  [EcCursorEnd](../../checker/rup_transition.miz#L7299-L7383).
* [#254](https://github.com/aabaa/mizar-evo-formal/pull/254) proves
  finiteness of a selected image cut inside a finite carrier via
  [#210](https://github.com/aabaa/mizar-evo-formal/pull/210). That
  subset argument would first need a finite bound here.
* [#220](https://github.com/aabaa/mizar-evo-formal/pull/220) checked
  PlanFiniteInjectionBoundForms as a conjunction. Its standalone bound
  remains open. Neither form enters here. A listing with repetitions can
  be longer than a distinct enumeration. No cardinal inequality is claimed.
* The [#300 inverse work](graph_inverse.md) also recovers preimages.
  Only the [composition prefix](graph_composition.md#trial-08-source-map)
  and the original lookup proof are needed from that construction.
  No inverse, associativity, open theorem or proof receipt is a premise.

## Trial 08 source map

ASSURE-06/v1 Q/X-DATA over FOL-01/v1 and LIB-01/v1, following
[#37](../proof-plan.md). Formal parent
`7ddd74a8a44ee7ca654f3baf43555877e8daac91`.
[Language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3 and 13.4,
Chapters 14 and 16, with the [A.9 notation caveat](README.md#authority-and-reuse).

Keep fixed/vocab07/package unchanged, including [syntax](../fol/syntax.miz)
lines 1–351. Add complete parent [integers](integers.miz) and
[collections](collections.miz) under src/foundation. Concatenate the
following slices without separators there as finite_image.miz. Lines are
inclusive and byte spans are zero-based with exclusive ends.

| Source | Lines | Input bytes | Entry bytes |
| --- | --- | --- | --- |
| [Order 167 trial 08](graph_composition.md#trial-08-source-map), all ten slices including the [case 49 excerpt](graph_composition.md#candidate-excerpt) | complete | 0–20278 | 0–20278 |
| [collection_lemmas.miz](collection_lemmas.miz#L150-L188) | 150–188 | 6447–7656 | 20278–21487 |
| checker/rup_transition.miz | 4231–4236 | 131264–131399 | 21487–21622 |
| checker/rup_transition.miz | 10451–10456 | 313513–313654 | 21622–21763 |
| [finite_image.miz](finite_image.miz) | 1–418 | 0–13873 | 21763–35636 |

Composition prefix SHA-256 `562a92b198bab6574236b9fcd46a831774eb4b218aedd260aed3db7ee4d034c4`.
Entry SHA-256 `eae02684fcc2e6ca6f23c6aefe6d7aa09465227a129611bde241e343cac643ad`.
Rows 109–112 are lib_rows, PlanGraphLookup, ec_listed and ec_range.
Only 113–117 count as new. The trace for 116 cites 105 and 114 and
uses 115 twice. Row 117 cites 116, takes the application of 101 and
its first argument n, and uses 44 for FolFiniteDef.

## Unsigned author observations

The fixture identifies comparison processor
`8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
No rebuild. Each fresh package on dev-linux3 used the fixture environment
with `$HOME/.cargo/bin` prepended to PATH, Cargo offline, one build job,
one thread and GPUs disabled. Cargo on PATH reported 1.100.1.
With FIXED the absolute fixed directory, the command from each package was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.finite_image indexed </dev/null
```

| Trials | Outcome |
| --- | --- |
| 01–02 | Domain range and lifted listing checked (114, 115 items). |
| 03–05 | Direct projection equality stopped at intake. General uniqueness with a short object argument was unproved (116). Explicit set witnesses in both directions checked (116). |
| 06–07 | Direct sequence conjunction stopped at intake. Giving the composite as an existential witness with its defining equality checked (117). |
| 08 | Full proof checked (118). Exit 0, Kernel schema 1, zero registration views, empty stderr. |
| 09–20 | Twelve negative controls each collected 118 and were unproved. |

Intake means exit 1 with `subset.source.unsupported_or_inconsistent`
before a collection count. Unproved means exit 1 with
`kernel.theorem.unproved`. Neither diagnostic locates a step. The
scientific manifest under evidence/author covers all 20 distinct inputs,
source maps, edits, invocations and raw streams. No old comparison rerun.

Hand checks for the controls use n = 1, L = {0 ↦ 1}, A = {1} and
R = {1 ↦ 2} unless varied. Trials 11 and 20 change proof witnesses only.

* 09 restricts the range test to zero positions, losing 2.
* 10 replaces coverage of A with sequence status. An empty sequence
  on zero misses 1 and therefore 2.
* 11 offers i = 0 as the intermediate key. L stores 1 there.
* 12 drops the listing of B. Take B empty.
* 13 reverses the composition. R has no row at 0.
* 14 cuts outputs to A, which excludes 2.
* 15 requires length zero despite the row at 0.
* 16 identifies the output image with {1} instead of {2}.
* 17 requires distinctness. Let L list 1 twice on n = 2. T lists 2 twice.
* 18 drops the graph guard. An infinite identity relation can have
  infinite image independently of finite A.
* 19 drops finiteness. Take the identity on the natural numbers.
* 20 offers L itself for the output listing. It misses 2.

No standalone local or normal package check, original target closure,
independent audit, qualification, Algorithm or pilot execution, R generation
or P ⇒ R validation. No definition, axiom, signature, Kernel, TCB, pin or
normal acceptance change. Foundation consistency, MML correspondence,
specialist review and #39 remain open. All prior stops and HOLD remain.
