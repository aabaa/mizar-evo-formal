# Successor multiplication and commutativity

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · author comparison only · HOLD

Trial 24 checked the [fragment](mul_laws.miz) with the original
[addition and multiplication relations](../../../../formal/foundation/integers.miz#L6-L26).
Rows below are zero-based. The 225 items include 30 new theorem rows,
six private predicates and five private bounded separations.

* [184, MulStepAtProduct](mul_laws.miz#L5) proves, for arbitrary sets,
  `fol_successor(b,m) & lib_nat_mul(a,b,c)` implies
  `(lib_nat_mul(a,m,t) iff lib_nat_add(c,a,t))`. Construct u = c + a
  by AddNatTotal (117, using AddConstruct 116). MulSuccessor (149,
  using MulExtend 146) gives a × m = u. MulUniqueness (170) and
  AddUniqueness (138) identify each candidate t with u in the respective
  directions. No guard on t.
* [159, MulExistence](nat_mul.miz#L577) separately supplies c for any
  natural a and b. Informally, given S(b) = m, a × m = t implies a
  is natural, so choose this c and apply 184. Conversely any such c
  with c + a = t gives a × m = t. **The existential iff is open as
  a single checked theorem.** Row 184 takes c as input.
* [185–191](mul_laws.miz#L79) prove addition associativity. Given
  a + b = p, advance b + c = x and both p + c = y and a + x = y.
  Uniqueness aligns the supplied sums. [196–207](mul_laws.miz#L562)
  advance two sums in parallel for S(a) + b, then swap the addends.
  The existing ConcatSumStep supplies the right step.
* [208–216](mul_laws.miz#L1105) prove S(a) × b = b + a × b.
  Write x = a × b and y = b + x. Then b + (x + a) = y + a.
  Advancing the index gives S(b) + (x + a) = y + S(a).
  [217–224](mul_laws.miz#L1628) carry one product in both orders,
  starting with the two zero laws and reversing the added sum at
  each step. Each induction separates failures in the successor of
  the target and uses AddInduction (104). [MulCommutative](mul_laws.miz#L1929)
  proves `lib_nat_mul(a,b,t)` implies `lib_nat_mul(b,a,t)` for arbitrary
  sets. Swapping the variables gives the converse.
* [192–195](mul_laws.miz#L403) establish the canonical right step,
  the distributivity base and a conditional advance. For p = a × b,
  carry x = b + c, y = a × c and z = p + y = a × x.
  ScaleAdvance needs both y + a and z + a supplied. The general
  induction remains open. Multiplication associativity was deferred.
  Commutativity uses neither result.

## Exact comparison input

Parent `1ff79cbeca914b36cc1c4815ebdbd34f6e560a62`.
[Language pin](../../../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
§§13.4 and 16.2–5, with the [comparison convention](../../../../formal/foundation/README.md#authority-and-reuse).
Fixture processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
Supplied comparator SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Copy fixed/vocab07/package. Under src/foundation use the exact
[parent assembly and source map](nat-mul.md#reproduction), naming
the entry mul_laws.miz. Append without separators as follows.
Offsets are zero-based and end-exclusive.

| Entry bytes | Source | Source bytes |
| --- | --- | --- |
| 0–138481 | Parent trial 26 entry, including inline proof providers | 0–138481 |
| 138481–143424 | [pc_concat.miz](pc_concat.miz#L5-L146), lines 5–146 | 198–5141 |
| 143424–204714 | [mul_laws.miz](mul_laws.miz), whole | 0–61290 |

Trials 01–04 omit the middle slice. Trial 24 entry SHA-256
`00b3f3c4abb799726e036484da760fd8c8f2661996853e0dbc1e5b61e52eeed0`.
From each trial package on dev-linux3 with the fixture environment,
offline Cargo, PATH prefixed by `$HOME/.cargo/bin`, one thread, GPUs
disabled and FIXED the absolute supplied directory, the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.mul_laws indexed
```

Trial 24 exited 0 with `kernel 1`, `registration views 0` and empty stderr.
All 36 packages were distinct. Raw trials, byte maps, edits, hashes and
patches are in `evidence/author`.

| Observation | Trials |
| --- | --- |
| Checked, overlapping | 02, 06, 08, 10, 12, 16–24 |
| Intake `subset.source.unsupported_or_inconsistent` | 01, 05, 15, 25–27, 29 |
| `checker.definition.operand_type` | 07, bound object shadowed p |
| `kernel.theorem.unproved` | 03–04, 09, 11, 13–14, 28 |
| Invalid controls, 225 collected then `kernel.theorem.unproved` | 30–36 |

Stopped branches were the predecessor extraction (03–04), distributivity
advance with internal sum construction (13–14), symmetric iff packaging
(25–26) and a joint totality and step declaration (27–29). Diagnostics
do not locate a failing proof step. Controls changed the increment,
index, grouping, shifted sum, reversed sum, left product and reversed
product respectively. Rejection alone proves no counterexample.

Linked comparison only. No separate local or ordinary package result,
independent audit, MML correspondence, pin or acceptance change, pilot
execution, R generation or P ⇒ R validation. All earlier stops and HOLDs
remain in force.
