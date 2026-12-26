# Inverses and composition identities for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**Trial 14 checked four new theorem rows in a linked comparison.**
For a graph R on A let B be its actual range. The reversed set I exists
and is unique even if two keys have the same value. It is a graph on B
exactly when R is injective on A. Following I then R gives the identity
on B in either case. Following R then I gives the identity on A in the
injective case.

Specializing the rectangle criterion to B uses rows 112 and 114 together by hand.
The checker did not discharge a single combined inverse theorem. The
precise split matters for the domain identity.

| Row | Checked conclusion in [graph_inverse.miz](graph_inverse.miz) |
| --- | --- |
| 112 | [PlanInverseRows](graph_inverse.miz#L3-L135) constructs I from R and A. It proves the object law, value equivalence on B, totality, coverage from A, output bound, shape, lookup at each value with a unique preimage, and equality to every set satisfying the object law. |
| 113 | [PlanRangeIdentity](graph_inverse.miz#L139-L283) constructs I and the actual composite in B × B. It proves graph status on B and the diagonal value law without injectivity. |
| 114 | [PlanRectangleCriterion](graph_inverse.miz#L287-L327) constructs the reversed cut for **any** R, A and B. It proves an equivalence between graph status on B and exactly one preimage in A for each y in B. |
| 115 | [PlanDomainIdentity](graph_inverse.miz#L331-L425) constructs I and the actual composite in A × A. Every x in A returns to x. Graph status and the exclusive diagonal law use the explicit condition that I is a graph on B. |

## How the results fit together

Use [ec_image](../../checker/rup_transition.miz#L4999-L5003) for B, with
the [pair code](../../checker/rup_transition.miz#L3645-L3655) and
[PlanCompositionImage](graph_composition.miz#L279-L282). For every object p
the common witness law is

    p ∈ I  ⇔  p ∈ lib_grid(B,A) ∧ ∃ sets y,x. p = lib_code(y,x) ∧ fol_value(R,x,y).

The grid supplies both set coordinates. The bound excludes junk objects.
For every y in B and **every** set x, the resulting law is
`fol_value(I,y,x) iff fol_value(R,x,y)`.
[PlanGraphLookup](collection_lemmas.miz#L157-L188) puts the original
key in A. Hence the grid loses no preimage. The image supplies at least
one such key, and the cut uses every one. No choice, finiteness or
separately supplied inverse enters the construction.

To specialize 114, set B to ec_image(R). The existence clause is exactly
[112's coverage](graph_inverse.miz#L73-L79). Its other clause says that
two keys in A storing the same y in B are equal. Every stored y belongs
to B by projection, so this is precisely injectivity on A. Row 112's
object uniqueness identifies the witnesses of 113–115 with this I.
These substitutions and the application of 114 to the premise in 115
are the informal steps. No result assumes that an arbitrary inverse
relation is already functional.

For 113, a path from y through x to z uses R(x,y) and R(x,z).
Functionality of R forces z = y. Each y in B has a path back, giving
totality. For 115, a row R(x,y) gives a path from x back to x.
[PlanCompositionGraph](graph_composition.miz#L113-L194) gives functionality
of that composite when I is functional on B. The proof checks both range
bounds. If keys 0 and 1 both map to 2, the composite on A includes
(0,1) as well as (0,0). The direction on B still has only (2,2).
Empty A gives empty range and both empty composites.

## Scope and overlap

[Base relation_inverse](https://github.com/aabaa/mizar-evo-base/blob/e419910f8a58f92c0c7420d4f590928d734a0b76/foundation/src/relation_inverse.miz)
proves exchange and uniqueness given the inverse law, and exhibits
the inverse of a full product. Its
[composition](https://github.com/aabaa/mizar-evo-base/blob/e419910f8a58f92c0c7420d4f590928d734a0b76/foundation/src/relation_composition.miz)
uses supplied relations or a single fibre. Its
[product and range](https://github.com/aabaa/mizar-evo-base/blob/e419910f8a58f92c0c7420d4f590928d734a0b76/foundation/src/relations.miz)
use object coordinates. No Base imports or Base correspondence claim.
Formal uses the existing [exact graph](../fol/syntax.miz#L213-L229)
and [actual composition](graph_composition.md). The earlier
[restriction](graph_restriction.md) retains original coordinates.
No open theorem, including PlanGraphExtensional or PlanFiniteProduct,
enters this comparison.

ASSURE-06/v1 Q/X-DATA over FOL-01/v1 and LIB-01/v1, following
[#37](../proof-plan.md) and the [#39 handoff](../assure06.md).
Formal parent `ea82319ff6ed97c71a664b7381fb5165b40cf976`.
[Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3 and 13.4,
Chapters 14 and 16, with the [A.9 notation caveat](README.md#authority-and-reuse).
This offline author check uses the saved issue context and owner dispatch.

## Trial 14 source map

Use fixed/vocab07/package unchanged, including [syntax](../fol/syntax.miz)
lines 1–351. Add the complete parent [integers](integers.miz) and
[collections](collections.miz) under src/foundation. Concatenate the
following slices there as graph_inverse.miz without separators. Lines
are inclusive. Byte offsets are zero-based with exclusive ends.

| Input | Lines | Input bytes | Entry bytes |
| --- | --- | --- | --- |
| [Order 167 trial 08 assembly](graph_composition.md#trial-08-source-map), all ten slices including the [case 49 excerpt](graph_composition.md#candidate-excerpt) | complete | 0–20278 | 0–20278 |
| [collection_lemmas.miz](collection_lemmas.miz#L150-L188) | 150–188 | 6447–7656 | 20278–21487 |
| evidence/author/cut.miz | 1–8 | 0–291 | 21487–21778 |
| [graph_inverse.miz](graph_inverse.miz) | 1–425 | 0–17089 | 21778–38867 |

The first 109 items use the unchanged order 167 source bytes, SHA-256
`562a92b198bab6574236b9fcd46a831774eb4b218aedd260aed3db7ee4d034c4`.
Rows 109–110 add lib_rows and the complete lookup proof. The private
comparison witness at 111 is a bounded separation, SHA-256
`015bb436ccf6db4b8371df5e8669547cc89a74923503b06d444541329d1b9318`.
It names the displayed object law with the supplied set G in place of
the grid. Each use supplies the actual grid. This scratch declaration
is required to assemble the proof suffix. It occurs only in the evidence
package. The suffix uses its name only in proof bodies. All
four statements spell out the cut in existing vocabulary. No original
definition, representation or public signature changes.

Final entry SHA-256
`9daf2578cdc1b1cf1077cbce515b820befeaac9ceed8138a3c9af9cd8011e44b`.
The individual maps retain all 13 source slices for this entry.
The prior candidate excerpt is byte-identical to the one in the parent
report. All included dependencies are checked from source.

## Unsigned author checks

Fixture comparison processor `8e2656332727cea9d1db689732bab06e8b6cd202`,
fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
On dev-linux3 each fresh package used the fixture environment with
Cargo bin prepended to PATH, offline Cargo, one job, one thread and
GPUs disabled. With FIXED the absolute fixed directory, the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.graph_inverse indexed </dev/null
```

| Trial | Result |
| --- | --- |
| 01 | Direct existence by citations unproved (112 items). |
| 02–03 | General return-path implication and its pointwise version stopped at intake. Branch stopped. |
| 04–05 | Reversed rows unproved, then checked with the projection unfolded at the witness (113). |
| 06–07 | Separate and combined attempts to package global functionality unproved (114, 113). Branch stopped. |
| 08–09 | Object uniqueness, then shape and single-fibre lookup checked (113). |
| 10–12 | Actual range identity (114), arbitrary rectangle equivalence (115), then explicit coverage (115) checked. |
| 13–14 | Actual domain composite, then all four statements with the object law and unconditional domain diagonal checked (116). Only 14 counts. |
| 15–26 | Twelve invalid statement mutations collected 116 each and were unproved. |

Checked trials exited 0 with Kernel schema 1, zero registration views
and empty stderr. Intake means exit 1 with
`subset.source.unsupported_or_inconsistent` before collection.
Unproved means exit 1 with `kernel.theorem.unproved`. Diagnostics do
not locate failed steps. All 26 distinct packages, exact edits, raw streams,
invocations, maps and the scientific manifest are in evidence/author.

Hand counterexamples use distinct set codes 0, 1 and 2. Unless specified,
A = {0}, R = {0 ↦ 1} and B = {1}.

* 15–17 keep the original coordinate order, demand totality at 0,
  or put the inverse output 0 in B. Only 1 ↦ 0 is stored in I.
* 18 changes the rival cut to a union. With A = B = {0,1} and R
  the identity, the whole grid contains extra off-diagonal pairs.
* 19 and 23 make the collision test vacuous. Use 0 ↦ 2 and 1 ↦ 2
  on A = {0,1} with B = {2}. Lookup at 2 has two answers.
* 20 gives the range composite domain A. Its only key is 1.
* 21 and 25 swap the factors while keeping the grid. Both cuts become
  empty instead of containing the required diagonal.
* 22 drops coverage. With R empty and B = {1}, there are no collisions
  and no preimage of 1.
* 24 uses functionality of R alone for the domain composite. The example
  for 19 gives two outputs at 0.
* 26 demands inequality at the diagonal. The composite stores 0 ↦ 0.

No standalone local check, normal package acceptance, processor adoption,
qualification, original target closure or independent audit. No Algorithm
or pilot execution, R generation or P ⇒ R validation. No axiom, Kernel,
TCB, pin or HOLD changes. Foundation consistency, representation
correspondence and #39 remain open.
