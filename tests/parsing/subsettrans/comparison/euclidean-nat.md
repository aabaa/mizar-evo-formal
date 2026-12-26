# Natural Euclidean division

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · linked author comparison · HOLD

[**NaturalEuclideanDivision**](euclidean_nat.miz#L409-L453) checked at
row 188 in trial 06 and row 219 in trial 10. Both use the original
[natural relations](../../../../formal/foundation/integers.miz#L6-L26).

```mizar
for a, b being set st fol_natural(a) & fol_natural(b) & b <> fol_zero
holds ex q, r, t being set st fol_natural(q) & fol_natural(r) & fol_natural(t) &
  lib_nat_mul(b, q, t) & lib_nat_add(t, r, a) & r in b
```

**The integer equations check at the same witnesses.** The original
[lib_divmod](../../../../formal/foundation/integers.miz#L111-L122)
conclusion remains open. Rows below are zero-based in trial 10.

## Construction

* [RemainderBoundary](euclidean_nat.miz#L5-L61) (210) compares S(r)
  and b by [BalanceTrichotomy](signed_balance.miz#L636-L664) (174),
  which uses witnessed differences and DifferenceOrder (159).
  AddMember (89) gives natural r and r ∉ r. If b ∈ S(r), then b = r
  or b ∈ r. Either would give r ∈ r by r ∈ b and transitivity.
* [DivisionStart through DivisionAdvance](euclidean_nat.miz#L63-L251)
  (211–215) carry one product t with q and r. The doubletons in the
  private division_row contain their witnesses automatically. At zero
  take all three zero by MulRightZero (183) and SumRightZero (123).
  ConcatSumStep (122) gives t + S(r) = S(a). If S(r) ∈ b, retain q,t
  and use S(r). If S(r) = b, MulSuccessor (191) gives b × S(q) = S(a).
  Take S(q), product S(a) and remainder zero. This includes b = 1.
* [DivisionConstruct](euclidean_nat.miz#L253-L399) (216–217) obtains
  0 ∈ b by trichotomy and b ≠ 0. Separate missing dividends inside
  S(a) by the private division_missing. Zero is absent. For a missing
  i with greatest member h, AddMember and AddPredecessor (89–90)
  put h in the bound and give i = S(h). DivisionAdvance forces h
  to be missing too. AddInduction (92) empties the separation.
  Rows 218–219 drop the doubletons via the private division_exists
  and recover naturalness from the product and sum.
* [NaturalSumAsInteger](euclidean_nat.miz#L455-L511) (220) uses parts
  (t,0), (r,0), (a,0) and sums a,0 with common endpoint a in
  [LibIntAddDef](../../../../formal/foundation/integers.miz#L76-L84).
  [NaturalReconstruction](euclidean_nat.miz#L513-L552) (221) combines
  this with [ProductSigns](product_signs.miz#L6-L177) (209). For any
  natural product and sum as above it proves
  `ex z being set st z = t & lib_int_mul(b,q,z) & lib_int_add(z,r,a)`.

**Stopped transfer.** Informally the natural guards give integer
a,b,q,r. For b ≠ 0 choose d = b, e = r and the same t in LibDivModDef.
The bound e ∈ d and the positive sign equalities then hold. Trial 08
derived nonzero from r ∈ b and attempted the transfer directly. Trial
11 supplied b ≠ 0 and cited NaturalReconstruction. Both reached
`kernel.theorem.unproved` without identifying the failing step.
Stopped on recurrence. No later check attempts this conclusion.

## Reproduction

Formal parent `ea0c5e0df18ab9a7e792ae881aee35fc7ba123a9`.
[Specification](../../../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` §§10.3, 13.4, 16.2–5
with the [comparison notation](../../../../formal/foundation/README.md#authority-and-reuse).
The supplied fixed/vocab07 record identifies processor
`8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Copy fixed/vocab07/package unchanged. Its src/fol/syntax.miz matches
Formal lines 1–351. Add two files under src/foundation by concatenation
without separators. Lines are one-based inclusive, bytes zero-based with
exclusive ends. For integers.miz use formal/foundation/integers.miz
lines 1–26 in 01–06, adding 39–67, 76–84, 92–101, 111–122 in 07–20.

For euclidean_nat.miz start with bytes 0–117776 of the
[exact difference assembly](nat-difference.md#reproduction) through
add_cancel.miz. Append the following slices from this directory except
where a full path is given. Earlier stages use their trial fragments
in place of the last slice of each group.

| Trials | Source | Lines | Entry bytes |
| --- | --- | --- | --- |
| All | nat_difference.miz | 1–129 | 117776–122057 |
| All | signed_balance.miz | 133–664 | 122057–137839 |
| 01–06 | nat_mul.miz | 1–270 | 137839–146889 |
| 06 | euclidean_nat.miz | 1–453 | 146889–161379 |
| 07–20 | formal/foundation/examples.miz | 76–117 | 137839–139226 |
| 07–20 | signed_balance.miz | 1–43 | 139226–140615 |
| 07–20 | nat_add.miz | 320–325, 505–538, 664–690 | 140615–142530 |
| 07–20 | nat_mul.miz | 1–540, 597–703, 1117–1417 | 142530–172559 |
| 07–20 | product_signs.miz | 1–177 | 172559–179197 |
| 10 | euclidean_nat.miz | 1–552 | 179197–196840 |

```text
62975f4934705fe1b5129c2db3e1aea731086c0ad7278356add15f77a629d0ac  06/euclidean_nat.miz
4bd19b8ea240b4e3c64284e674672966c17f47ab8b5af9e3493ff367ee4e254c  06/integers.miz
0931b75d01113b8fee6e075d17b32a3406a321854f97019913f8c2677604a2b2  10/euclidean_nat.miz
fdcbe8881517b0f7221f8b78d97bc846f8b352e837630afb2b65513594a30aa2  10/integers.miz
```

On dev-linux3 from each trial package with FIXED the absolute supplied
directory, the vocab07 environment, PATH prefixed by `$HOME/.cargo/bin`,
offline Cargo, one thread and GPUs disabled, the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.euclidean_nat indexed </dev/null
```

| Trials | Collected | Result |
| --- | --- | --- |
| 01–06 | 180, 183, 184, 185, 187, 189 | Overlapping linked passes |
| 07, 10 | 221, 222 | Linked passes including integer proofs |
| 08, 11 | 222, 223 | Original predicate transfer unproved |
| 09 | No count | Direct integer conjunction stopped at subset.source.unsupported_or_inconsistent |
| 12–20 | 222 each | Invalid controls, kernel.theorem.unproved |

Passes exited 0 with kernel 1, registration views 0 and empty stderr.
Refusals exited 1. Trial 10 explicitly takes t for z after 09.
Controls exclude exact fill (12), start at remainder b (13), retain q
on carry (14) or retain r inside the bound (15). Distinguish these
at r = 0, b = 1, the zero dividend, and the first step for divisors
1 and 2 respectively. Removing nonzero (16) permits an empty bound.
Swapping q,r (17) fails at 1 divided by 2. Forcing t = 0 (18) fails
at 1 divided by 1. Erasing the positive output part (19) loses 1 + 0.
Choosing a for z (20) loses the product 2 × 0 at dividend 1.
These distinctions are informal. Refusals prove no counterexample.
All 20 distinct packages, raw streams, source maps, mutations, commands
and manifest are retained under evidence/author.

Linked author comparison with same-entry proof providers and the
comparator's set basis only. No separate local or ordinary package
verdict, independent audit, original example closure, arithmetic or
pilot execution, R generation or P ⇒ R validation. No change to
original definitions, signatures, axioms, Kernel, TCB, pin, acceptance,
qualification or HOLD decisions. Foundation consistency, correspondence
to MML and uniqueness remain open.
