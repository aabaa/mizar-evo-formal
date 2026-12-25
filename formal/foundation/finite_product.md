# Cartesian products with an empty or singleton factor

Unsigned author observations for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)
and [#63](https://github.com/aabaa/mizar-evo-formal/issues/63).
**[PlanFiniteProduct](collection_lemmas.miz#L412-L414) remains open.**
The linked comparison Kernel checked the exact carrier for arbitrary sets
and the finite conclusion in three cases.

| Final entry and proof rows | Result |
| --- | --- |
| [finite_product, 64–65](finite_product.miz#L32-L94) | PlanProductGrid and PlanProductCarrier give a set C with set members. For every set z, z ∈ C iff z = fol_pair(x,y) for sets x ∈ A and y ∈ B. |
| [finite_product_empty, 60](finite_product_empty.miz#L5-L22) | PlanFiniteProductEmptyFactor takes fol_zero. If both factors are finite and either is zero, that factor supplies finiteness of zero. FolZeroDef rules out both membership and a pair witness. |
| [finite_product, 71, 73–74](finite_product.miz#L129-L473) | PlanFiniteProductLeftSingleton needs A = {a} and finite B. |
| [finite_product, 77–79](finite_product.miz#L475-L827) | PlanFiniteProductRightSingleton needs finite A and B = {b}. The value at an old key carrying x is now fol_pair(x,b). |

The [private grid](finite_product.miz#L5-L24) uses the three definitions
from [#201](https://github.com/aabaa/mizar-evo-formal/pull/201)
at `4fe143850c3306aee9eb4369488fcd1f9574c4d8`. Each bounded code supplies
the actual Formal pair as a set witness, even for membership queried at
an object. The pair description also gives the reverse inclusion.
All new definitions are private. No imported theorem is cited.

For fixed a, [prod_lift](finite_product.miz#L96-L127) separates rows in
n × ({a} × B). A source listing E supplies a value x at each key k ∈ n.
Taking k as a position puts x in B. Take fol_pair(a,x) as the new value.
Two selected rows at k agree by functionality of E. Conversely each pair
in the carrier has an old position for its second coordinate. The outer
bound excludes other outputs. The [listing proof](finite_product.miz#L179-L426)
establishes row shape, sequence and exact image and takes this graph and n
in [FolFiniteDef](../fol/syntax.miz#L237-L244). The two guards used to
open E and n reduce to E = E and n = E or n = n, following
[#174](../../checker/rup_transition.miz#L10457-L10504).
No injectivity or length uniqueness is needed.

Hand checks include a repeated listing [x,x], which gives two positions
for one pair. With A = {0,1} and B = {0}, (1,0) must occur and (0,1)
must be absent. Without an empty factor, zero already fails for two
singletons. For two arbitrary finite factors, an outstanding step is
to list all pairs of positions of the source sequences, or prove finite
union and the induction needed to combine all singleton slices.

## Linked comparison

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1, Formal parent
`94a252c69d40df8a67623819ed0169b890e5fdd4`. The [probe recipe](../../tests/parsing/subsettrans/offsets.md#reproduction-and-scope)
uses processor `6a41df21970ca98c7549e5c134069dd03f91e567`.
Prebuilt imported SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each fresh formal 0.1.0 package used Cargo edition 2021, Mizar edition
2026, an empty src/lib.rs and a version 4 lock with only formal.
Copy the complete entry and the parent's fol/syntax.miz,
foundation/integers.miz and foundation/collections.miz from formal/
to the same paths under src/. Only fol.syntax is imported.
Runs were offline, CPU only, with 60 s CPU and wall limits apiece.

```sh
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" "foundation.$ENTRY" indexed
```

Starts are UTC on 2026-12-25. ENTRY was finite_product_carrier for the
first two, finite_product_empty for the third and finite_product thereafter.

| Start | Bytes | Items | Exit | New target and proof row |
| --- | ---: | ---: | ---: | --- |
| 22:02:25 | 2902 | 65 | 1 | Carrier |
| 22:02:46 | 2961 | 66 | 0 | Grid 64 and carrier 65 |
| 22:03:04 | 769 | 61 | 0 | Empty factor 60 |
| 22:03:41 | 2330 | 65 | 1 | Shape and lookup |
| 22:04:18 | 2845 | 66 | 1 | Shape and lookup correction |
| 22:04:44 | 3762 | 69 | 1 | Totality |
| 22:05:51 | 2613 | 66 | 0 | Functionality 65 |
| 22:06:12 | 4099 | 69 | 0 | Totality 68 |
| 22:06:48 | 6870 | 70 | 0 | Image 69 |
| 22:08:17 | 14024 | 74 | 0 | Listing and finiteness 73 |
| 22:08:35 | 15689 | 75 | 0 | Left singleton 74 |
| 22:09:30 | 28144 | 80 | 0 | Right functionality 77, listing 78 and singleton 79 |

Each exit 0 returned Kernel schema 1, zero release registration views
and empty stderr. Final SHA-256 for finite_product is
`810ade8994759805ab52292ee8420d8fff6d94f686ff0517609f11efc36aed50`
and for finite_product_empty is
`0cc2dbfd82745c68fade23900dfc343754fff7434bd2b8a8157e23d4c3a77480`.
Totality and image are local derivations in the final listing proof.
Repeated dependencies receive no additional credit.

All four failures returned `kernel.theorem.unproved` without a leaf.
The carrier correction named the shared existential with ProdPairDef.
The totality correction kept the output variable until specialization
to avoid reversed equality ordering under renamed binders. The row
correction separated row coordinates from the source existential.
**The combined arbitrary-key lookup equivalence remains unchecked**
after that second failure. No failed declaration or assumed lookup law
enters the proofs. The author retained the inputs and raw streams locally.

Independent audit is pending. The [official pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 13, 14 and 16)
was unchanged and unrun. The [notation limitation](README.md#authority-and-reuse)
remains. No local-only check, reusable receipt, pilot execution, R generation
or P ⇒ R validation. No change to Kernel, TCB, axioms, qualification,
approval, the #188 signature or HOLD.
