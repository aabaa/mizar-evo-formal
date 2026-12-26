# Base and Formal set operations · [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**HOLD. Five comparison theorems passed together in a 215-item linked
source check.** The two equalities apply to arbitrary sets. The two
result tests retain all three finiteness guards. The last proof supplies
both exact Base witnesses from finite inputs alone. No original target
count changes.

## The checked correspondence

The [comparison suffix](base_boolean.miz) follows the closed prefix of
[collection_lemmas](collection_lemmas.miz#L3692-L3789). This keeps both
private Formal witnesses in their original scope. The suffix alone is
incomplete. The table uses zero-based linked rows from trial 04.

| Row | Proof | Conclusion |
| ---: | --- | --- |
| 210 | [BaseIntersectionCut](base_boolean.miz#L21-L32) | `set_intersection(A,B) = sub_inside(A, B)` |
| 211 | [BaseDifferenceCut](base_boolean.miz#L34-L45) | `difference_cut(A,B) = sub_outside(A, B)` |
| 212 | [BaseIntersectionResult](base_boolean.miz#L48-L73) | `lib_intersection(A, B, C)` iff A, B and C are finite and C equals the Base intersection |
| 213 | [BaseDifferenceResult](base_boolean.miz#L75-L100) | `lib_difference(A, B, C)` iff A, B and C are finite and C equals the Base relative complement |
| 214 | [BaseFiniteCuts](base_boolean.miz#L103-L138) | For finite A and B, take exactly those Base sets as I and D satisfying both Formal predicates |

The equality proofs compare membership for **every object** and apply
extensionality. The result tests compare an arbitrary C to the corresponding
Base set in the forward direction. In reverse, equality gives the object
membership law, and the three guards give the rest of the
[original predicates](collections.miz#L127-L139). The last proof places
each Base set inside A and applies [PlanFiniteSubset](collection_lemmas.miz#L2152-L2213)
twice to derive output finiteness. B can extend outside A. When A is
empty, both outputs are empty, but both predicates still require finite B.
[PlanFiniteSetOperations](collection_lemmas.miz#L3712-L3788) already proves
existence with Formal witnesses. These proofs identify the Base sets and
characterize every proposed output.

## Source boundary

The package uses Formal parent `4fdabf8f26ad7076f0ab78ce95a8a97755337ad9`.
[AB order 246](collection_lemmas.md) at
`d1f29c6f4587799c774905586107bf1d607dbdbd` supplies the first 122,577
bytes of its 392,523-byte, 461-item entry. The complete syntax, integers
and collections dependencies give rows 0–90. The original cuts at
[lines 3693–3703](collection_lemmas.miz#L3693-L3703) are rows 204–205.
The prefix ends after row 207. No open declaration enters the package.

* Row 208 copies [Base relations](https://github.com/aabaa/mizar-evo-base/blob/ca3074d17cee8fbc40600fc5a8e624cb906375c1/foundation/src/relations.miz#L1-L7)
  lines 1–7 verbatim, including the two properties. The source blob is
  `e14586db5a9e0d86b2cb027e4375e1c38188bb7b`. The same bytes occur at
  [AG order 253](base_correspondence.miz#L6-L12) row 60 of 76 at
  `c9af60a66016ae311bcc9c94814d1a673a264c36`.
* Row 209 copies [relative_complement.miz](https://github.com/aabaa/mizar-evo-base/blob/1273f579204f42d63d8f2c67558b2b1c5a478113/foundation/src/relative_complement.miz#L8-L12)
  lines 8–12 at `1273f579204f42d63d8f2c67558b2b1c5a478113`.
  This is the private witness taken on line 32 of the candidate.
* Only the stopped trials use [symmetric_difference.miz](https://github.com/aabaa/mizar-evo-base/blob/193821e43ac88bf6de2633ed85edf13b62d1d3b5/foundation/src/symmetric_difference.miz)
  at `193821e43ac88bf6de2633ed85edf13b62d1d3b5`. Trials 05–06 use
  lines 27–32. Trials 07–08 use lines 7–19, including the carrier test.

The supplied Base declarations have local identities in each temporary
entry. Neither candidate is treated as merged or integrated. No Base
theorem, import or proof receipt is used. Base excerpts are copyright
(c) 2026 Kazuhisa Nakasho under the [MIT license](../../LICENSE).

## Linked checks and stops

The [language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13–16,
with the [predicate notation limitation](README.md#authority-and-reuse).
The supplied [indexed comparator](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
is attributed to `8e2656332727cea9d1db689732bab06e8b6cd202`, SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

To construct trial 04, use the [edition 2026 package shell](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
with empty src/lib.rs. Copy formal/fol/syntax.miz and the complete
formal/foundation/{integers,collections}.miz under src with their relative
paths. From the package root with Formal at $repo, the entry and check are

```sh
head -n 3789 "$repo/formal/foundation/collection_lemmas.miz" > src/foundation/collection_lemmas.miz
cat "$repo/formal/foundation/base_boolean.miz" >> src/foundation/collection_lemmas.miz
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$comparator" foundation.collection_lemmas indexed </dev/null
```

Trial 04 used offline Cargo 1.100.1 on dev-linux2 with one thread. Its
127,176-byte entry has SHA-256
`eeb16bed895fab01bb6fb90a83ad0db393b1a8634f978160e58a0aee9597abb7`.
Kernel schema 1, 54 explicit proof blocks, zero release registration views,
empty stderr and exit 0. The unsigned [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
author handoff retains all 13 packages, streams and maps.

| Trial | Collected | Observation |
| --- | ---: | --- |
| 01–02 | 212, 213 | Both equalities passed, then the intersection test passed |
| 03 | — | Direct joint conclusion stopped at source intake |
| 04 | 215 | Separate predicate proofs and explicit takes passed |
| 05–06 | — | Partition equivalence and its correction stopped at source intake. STOP |
| 07–08 | 218 each | Bounded disagreement and its pointwise correction reached `kernel.theorem.unproved`. STOP |
| 09–13 | 215 each | All five altered statements reached `kernel.theorem.unproved` as expected |

Intake returned `subset.source.unsupported_or_inconsistent` without a
span. The partition attempts asked whether, given a Formal intersection I,
the Base disjoint cover test on A, I, V characterizes the Formal difference
V. The separate disagreement attempts bounded both inputs by a supplied
carrier and compared the Base cut with a proposed finite union of the two
Formal differences. Neither claim has a checked proof here. The supplied
Base sources contain no union functor. No new union operation or general
existence claim was introduced.

Controls substitute the outside cut for the inside cut, reverse the difference,
drop the left or right input guard, or use I for D. Respectively take
A = B = {0}, A = {0} with B empty, infinite A with B and C empty, infinite B
with A and C empty, or A = B = {0}. These counterexamples are by hand.
The diagnostics alone identify no failing proof step.

This unsigned ASSURE-06/v1 comparison over LIB-01/v1 and FOL-01/v1 depends
on the supplied processor and foundation. No standalone or official-pin
check, independent audit, qualification, normal acceptance, pilot execution,
R generation or P ⇒ R validation. AB's eleven results and injection-bound
STOP stand. No inverse, domain or composition retry. All holds remain.
