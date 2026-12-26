# Associativity of functional graphs for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**Trial 10 checked the existence of both composites and their equality**
in a linked source comparison. [PlanGraphAssociativity](graph_associativity.miz#L168-L337)
assumes only [graphs](../fol/syntax.miz#L213-L229) R on A, S on B and U
on C, with range(R) ⊆ B and range(S) ⊆ C. The four witnesses use the
existing [grid separation](graph_composition.md#candidate-excerpt).
Write D for [ec_image(U)](../../checker/rup_transition.miz#L4999-L5003).

| Set | Construction in traversal order | Grid | Exact domain |
| --- | --- | --- | --- |
| P | R then S | A × C | A |
| Q | S then U | B × D | B |
| L | P then U | A × D | A |
| H | R then Q | A × D | A |

The conclusion includes **L = H** and, for every x ∈ A, every first
edge R(x,y) and every set w, **H(x,w) iff term_path(S,U,y,w)**.
Here R(x,y) denotes fol_value(R,x,y), and term_path means there is
a set z with S(y,z) and U(z,w). No finiteness, injectivity, supplied
composite, or additional bound on w is required.

## Proof and scope

* **Conditional transfer, row 109.** [PlanAssociationTransfer](graph_associativity.miz#L4-L164)
  takes any D and assumes graph status of the specific cut P. It only
  needs R and S to be graphs among the three factors. For a row L(x,w)
  with x ∈ A, totality gives R(x,y). Its image puts y in B, so totality
  gives S(y,z). Its image puts z in C. The grid therefore keeps P(x,z).
  By functionality of P, [ModelCompositionPath](graph_composition.md#candidate-excerpt)
  forces U(z,w) from the L path. Use z to form Q(y,w) and y to form
  H(x,w), keeping w in D throughout. This implication alone gives no
  totality of L or H.
* **Actual construction, row 110.** Four applications of
  [PlanCompositionGraph](graph_composition.miz#L113-L194) establish all
  four graph claims. The grids give the object-wise bounds
  range(P) ⊆ C and range(Q) ⊆ D. D can contain values missed by Q.
  Both final graphs have the exact domain A. Apply row 109 at D and
  [PlanGraphEquality](https://github.com/aabaa/mizar-evo-formal/blob/1813c8f2d6a44496e953a1aa2c1809c8872811c6/formal/foundation/map_remove.miz#L410-L563)
  to obtain equality of sets. Its forward inclusion uses pair shape
  for **every object** in L. For the reverse, totality of L at a key
  of H and functionality of H recover the same value. Shape rules out
  extra objects. No open extensionality or product theorem enters.
* **Path on A.** The [last conjunct](graph_associativity.miz#L283-L337)
  uses functionality of R to fix y. The last edge itself puts w in D.
  To obtain the following expanded form by hand, choose y by totality
  of R for the forward implication and use the proposed y for the
  reverse. Substitute L = H for the left grouping.

      H(x,w) ⇔ ∃ y,z. R(x,y) ∧ S(y,z) ∧ U(z,w)     (x ∈ A)

  Thus at every key there is such a path, since H is total. The checker
  accepted the fixed-first-edge law with term_path. The expanded
  existential statement was not separately checked successfully.

Empty A gives empty L and H. Several keys may share y, z or w.
[Base relation composition](https://github.com/aabaa/mizar-evo-base/blob/e419910f8a58f92c0c7420d4f590928d734a0b76/foundation/src/relation_composition.miz)
gives edge and uniqueness results for supplied composition laws and
constructs a fibre at one object. This proof builds whole Formal graphs
with set coordinates. There is no Base import or correspondence claim.

## Trial 10 source map

ASSURE-06/v1 Q/X-DATA over FOL-01/v1 and LIB-01/v1, following
[#37](../proof-plan.md). Formal parent
`08a1d63a1328989dec3dcd338f0211f9ef26da8f` (order 173).
[Language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3 and 13.4,
Chapters 14 and 16, with the [A.9 notation caveat](README.md#authority-and-reuse).

Use fixed/vocab07/package unchanged, including [syntax](../fol/syntax.miz)
lines 1–351. Add the complete parent [integers](integers.miz) and
[collections](collections.miz) under src/foundation. Concatenate the
following bytes there as graph_associativity.miz without separators.
Lines are inclusive and byte spans are zero-based with exclusive ends.

| Input | Lines | Input bytes | Entry bytes |
| --- | --- | --- | --- |
| [Order 167 trial 08](graph_composition.md#trial-08-source-map), all ten slices through PlanCompositionRange | complete assembly | 0–20278 | 0–20278 |
| [graph_associativity.miz](graph_associativity.miz) | 1–337 | 0–13275 | 20278–33553 |

Prefix SHA-256 `562a92b198bab6574236b9fcd46a831774eb4b218aedd260aed3db7ee4d034c4`.
Entry SHA-256 `0aab82c292db50b64f8a96bba0e7553e8e465c68446649be2c1502c4ea89e6b8`.
The prefix includes the [uncommitted case 49 excerpt](graph_composition.md#candidate-excerpt).
All dependencies enter from source. The individual maps preserve the
ten original slices and the exact suffix and edits for each trial.
The trace for row 110 includes four takes of term_composition (101)
and citations of 105 four times, 109 and 93. Only 109–110 count here.

## Unsigned author checks

The fixture identifies comparison processor
`8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Each fresh package on dev-linux3 used the fixture environment with
Cargo bin prepended to PATH, offline Cargo, one build job, one thread
and GPUs disabled. With FIXED the absolute fixed directory, run from
the package directory.

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.graph_associativity indexed </dev/null
```

| Trials | Observation |
| --- | --- |
| 01–02 | Standalone read and closure, then closure alone, stopped at intake. Branch stopped. |
| 03–04 | Supplied intermediate row step unproved, then checked with smaller projections (110 items). |
| 05–06 | Transfer using the separate step unproved (111). Inlining the witness argument checked (110). |
| 07 | Actual existence and equality checked (111). |
| 08–10 | Expanded path stopped at intake. Fixed first edge with expanded tail unproved (111). Separating the reads and retaining term_path checked with the construction (111). |
| 11–22 | All twelve invalid variants collected 111 each and were unproved. |

Passes exited 0 with Kernel schema 1, zero registration views and
empty stderr. Intake means exit 1 with
`subset.source.unsupported_or_inconsistent` before a collection count.
Unproved means exit 1 with `kernel.theorem.unproved`. Neither diagnostic
identifies a failed step. The outer evidence/author record retains the
scientific manifest, all distinct packages, invocations and raw streams.

Hand counterexamples use A = {0}, B = {1}, C = {2} and the chain
0 ↦ 1 ↦ 2 ↦ 3 with distinct set codes, unless varied below.

* 11 removes the first bound. Set B and S empty. There is no P row at 0.
* 12 removes the second bound. Set C and U empty. There is no Q row at 1.
* 13 drops graph status of U. Empty U misses 2 even with C = {2}.
* 14 reverses the first two factors. S has no row at 0.
* 15 requires Q on C. Its only key is 1.
* 16 bounds L by C. The required output 3 lies outside C.
* 17 puts Q first in H. It has no row at 0.
* 18 requires unequal outputs. Both graphs are {0 ↦ 3}.
* 19 requires the empty set as an extra member. Every pair is nonempty.
* 20 starts the tail at x. S has no row at 0.
* 21 frees y from the R edge. Taking y = 0 again loses the path to 3.
* 22 cuts the inner right graph to C in row 109. With D = {3}, the
  left row survives and the required Q row is removed.

No standalone local or normal package check, original target closure,
independent audit, processor adoption, qualification, Algorithm or pilot
execution, R generation or P ⇒ R validation. No original definition,
representation, signature, axiom, Kernel, TCB, pin or HOLD changes.
Foundation consistency, MML correspondence and #39 remain open.
