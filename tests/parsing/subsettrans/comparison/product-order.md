# Strict order for natural products

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · linked author comparison · HOLD

**[ProductOrder](product_order.miz#L550-L617) checked at row 216 of trial 10.**
For any two [actual products](../../../../formal/foundation/integers.miz#L17-L26)
with the same nonzero left factor the following equivalence holds.

```mizar
for b, q, p, t, u being set st b <> fol_zero &
  lib_nat_mul(b, q, t) & lib_nat_mul(b, p, u)
holds (q in p iff t in u)
```

The predicates supply naturalness. The graphs may be different. The
comparison checked ten new theorems and two private helpers with the
same-entry providers and the comparator's set basis. No open premise
is used. **Euclidean uniqueness remains mechanically open.**

## Checked argument

* [205–206](product_order.miz#L4-L82). For t + b = v, DifferenceOrder
  (152) gives t ≤ v. DifferenceCompare (151) translates equality by
  SumTranslate (150), so t = v would force b = 0. At m = S(q),
  [MulStepAtProduct](mul_laws.miz#L5-L74) (203) builds t + b by addition
  totality, applies MulSuccessor (181) and aligns its endpoint with
  the supplied product v by MulUniqueness (202). ProductSuccessorGrowth
  gives both t + b = v and t ∈ v at that very v.
* [207–209](product_order.miz#L84-L219). The private product_above(b,t,i)
  asks for a product b × i strictly above t. The extra doubleton
  membership is automatic. Given b × h = x with t ≤ x, MulAdvanceValue
  (185) supplies a product at S(h). It strictly exceeds x. Equality or
  transitivity puts t below it. This covers h = q with x = t and
  propagates every strict witness.
* [210–211](product_order.miz#L221-L386). Separate the indices i in S(p)
  with q ∈ i and no such witness. Zero cannot fail. If i fails and h
  is its greatest member, AddMember and AddPredecessor (82–83) put h
  within the bound and give i = S(h). Maximality gives q ≤ h. The
  initial step excludes q = h. A witness at h would extend to i, so h
  fails too. AddInduction (85) empties this private separation.
* [212–216](product_order.miz#L388-L617). MulUniqueness identifies the
  witness at p with u. The equal-index case yields weak monotonicity.
  If t ∈ u, trichotomy (167) leaves q ∈ p or p ≤ q. The latter gives
  u ≤ t, hence t ∈ t by StrictThenWeak, impossible by AddMember.

## Euclidean uniqueness, informal proof and stopping point

Use exactly the following hypotheses and goal with the original
[natural sum and product](../../../../formal/foundation/integers.miz#L6-L26).

```mizar
for a, b, q, p, t, u, r, s being set st
  lib_nat_mul(b, q, t) & lib_nat_mul(b, p, u) &
  lib_nat_add(t, r, a) & lib_nat_add(u, s, a) & r in b & s in b
holds q = p & r = s & t = u
```

Here b ≠ 0 follows from r ∈ b. Suppose q ∈ p.
[RemainderBoundary](euclidean_nat.miz#L5-L61) (204), applied to q and p,
gives S(q) ≤ p. Choose v with b × S(q) = v by MulExistence (191).
ProductSuccessorGrowth gives t + b = v. SumOrderLeft (149) translates
r ∈ b into a ∈ v. ProductWeak (213) gives v ≤ u, including the adjacent
case S(q) = p. DifferenceOrder gives u ≤ a from u + s = a. Thus

```text
a = t + r < t + b = b × S(q) ≤ u ≤ u + s = a.
```

This contradicts StrictExcludesReturn (215) applied to a ∈ u and u ≤ a.
If p ∈ q, exchange (p,u,s) with (q,t,r) and use s ∈ b instead.
BalanceTrichotomy gives q = p. MulUniqueness gives t = u and
SumCancelLeft (140) gives r = s. Both strict bounds matter. Allowing
r = b would admit (q,t,r) = (0,0,1) and (p,u,s) = (1,1,0) at a = b = 1.
Exchanging the tuples shows why s = b must also be excluded.

Trials 11–12 attempted BlockBoundary and EuclideanBlockOrder together
through a ∈ u. Trial 12 explicitly derived b ≠ 0 by transporting r ∈ b
to the empty set under b = 0. Both collected 219 and returned
`kernel.theorem.unproved`. Neither row receives separate credit.
Trials 13–14 omitted those drafts and independently attempted equality
cancellation for products and common sums, then the equivalences
(q = p iff t = u) and (t = u iff r = s) without bounds. Trial 14 made
the self-membership assumption, swapped inputs and equality witnesses
explicit. Both stopped at `subset.source.unsupported_or_inconsistent`.
Each branch stopped on the repeated diagnostic. No failing substep was
identified. The full uniqueness statement above was never submitted.
[Existence](euclidean-nat.md) remains a separate prior result.

## Reproduction

Formal parent `0f39f51ad6327a15fcf3cee4fc0bf99f100c8d9d`.
[Specification](../../../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` §§10.3, 13.4, 16.2–5
with [comparison predicate notation](../../../../formal/foundation/README.md#authority-and-reuse)
outside pinned A.9. The supplied fixed/vocab07 record identifies
processor `8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt
fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Copy fixed/vocab07/package unchanged, including src/fol/syntax.miz
(Formal lines 1–351). Under src/foundation add integers.miz from
formal/foundation/integers.miz lines 1–26. Assemble product_order.miz
by concatenation without separators. Start with bytes [0,117776) of
the [difference assembly](nat-difference.md#reproduction) through
add_cancel.miz. Append these slices from this directory. Lines are
one-based inclusive and output bytes zero-based with exclusive ends.

| Entry bytes | Source | Lines |
| --- | --- | --- |
| 117776–122057 | nat_difference.miz | 1–129 |
| 122057–137839 | signed_balance.miz | 133–664 |
| 137839–139754 | nat_add.miz | 320–325, 505–538, 664–690 |
| 139754–174194 | nat_mul.miz | 1–1088 |
| 174194–176639 | mul_laws.miz | 1–75 |
| 176639–178451 | euclidean_nat.miz | 1–61 |
| 178451–196867 | product_order.miz | 1–617, whole fragment in trial 10 |

```text
4bd19b8ea240b4e3c64284e674672966c17f47ab8b5af9e3493ff367ee4e254c  integers.miz
28deeadce52188eb0496faa54910b8da6a9703418aad5f1d8029bd65f8b4b320  product_order.miz
```

On dev-linux3 from each trial package, FIXED the absolute supplied
directory, vocab07 environment with `$HOME/.cargo/bin` prefixed to PATH,
offline Cargo, GPUs disabled and one thread, the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.product_order indexed </dev/null
```

| Trials | Collected | Outcome |
| --- | --- | --- |
| 03, 05, 06, 08, 10 | 207, 210, 212, 215, 217 | Overlapping linked passes |
| 01, 09, 13, 14 | No count | Intake refusal |
| 02, 04, 07, 11, 12 | 207, 210, 215, 219, 219 | Theorem unproved |
| 15–22 | 217 each | Invalid controls, theorem unproved |

Passes exited 0 with kernel 1, registration views 0 and empty stderr.
Refusals exited 1 with the respective diagnostics above. Trial 02
bound the endpoints explicitly after 01. Trials 03, 05 and 08 separated
full theorem instances from their projections. Trial 10 bound the upper
endpoint explicitly in StrictExcludesReturn after 09. Exact trial
fragments, source maps, edits, packages, raw streams, invocations and
scientific manifest are under evidence/author.

Controls 15–17 allow a zero addend, a stationary index and the diagonal
in the strict descent. Zero distinguishes each with unit factor in 16–17.
Trial 18 reverses weak order at 1 × 0 and 1 × 1. Trial 19 allows factor
zero at q = 0, p = 1. Trial 20 compares 2 × 1 to 1 × 2. Trial 21 reverses
strict output order at factor one and indices 0,1. Trial 22 admits equal
indices on the left at 1 × 0. The witnesses are informal. Refusals
alone establish no counterexample.

Linked author comparison only. No separate local or ordinary acceptance
verdict, independent audit, original target closure, arithmetic or pilot
execution, R generation or P ⇒ R validation. Foundation consistency and
MML correspondence remain open. No original definition, representation,
axiom, signature, Kernel, TCB, pin or qualification change. All prior
STOP and HOLD decisions remain in force.
