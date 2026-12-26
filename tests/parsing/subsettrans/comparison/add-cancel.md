# Natural addition cancels and translates order

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · linked author comparison · HOLD

Trial 20 checked [18 new theorems](add_cancel.miz), four private predicates
and two private bounded separations. For arbitrary sets with
[a + c = p and b + c = q](../../../../formal/foundation/integers.miz#L6-L15),
**p = q implies a = b**, and **a ∈ b iff p ∈ q**. Both laws hold with
c on the left too. Each sum denotes the original three-place relation,
which supplies all naturalness guards. No common witness graph is required.

## Argument and checked rows

* [135–146](add_cancel.miz#L4-L483) use predecessor uniqueness (134).
  If S(x) ∈ S(y), then S(x) equals y or belongs to y. In either
  case x ∈ y by the [successor and transitivity clauses](../../../../formal/fol/syntax.miz#L185-L211).
  Carry both reflections from a + 0 and b + 0 through simultaneous
  trace extensions (114). Separate failures in S(c) and use AddInduction
  (84). AddUniqueness (108) aligns each endpoint independently.
  Commute both sums (133) for the left law. Rows 145 and 146 specialize
  to the same result t.
* [147–156](add_cancel.miz#L485-L898) fix c + a = p and construct c + b = q
  by a second bounded induction. At zero there is no smaller index.
  For a ∈ S(b), either a ∈ b and p ∈ q by induction, or a = b and
  p = q by uniqueness. Thus p ∈ S(q). Combine with reflection for
  the left equivalence, then commute for the right. No trichotomy of
  arbitrary naturals is assumed.
* [157–158](add_cancel.miz#L900-L1004) preserve and reflect equality,
  membership and their disjunction. Given six sums, associativity (121)
  turns (c + p) + s and (c + n) + r into common translations of p + s
  and n + r. This treats the natural tests in [balance](../../../../formal/foundation/integers.miz#L76-L83)
  and [weak order](../../../../formal/foundation/integers.miz#L103-L109).
  It gives no integer representation or signed order theorem.

## Reproduction

Formal parent `ea138022e9f870b92b3578382ac02e2690863b4d`.
[Specification](../../../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`
§§10.3, 13.4, 16.2–5 with the [comparison notation](../../../../formal/foundation/README.md#authority-and-reuse).
The supplied fixture identifies processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
Prebuilt comparator SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Copy fixed/vocab07/package unchanged, including src/fol/syntax.miz
(Formal lines 1–351). Add src/foundation/integers.miz from
formal/foundation/integers.miz lines 1–15. Build src/foundation/add_cancel.miz
by concatenating these inclusive line ranges with no separators.
S denotes tests/parsing/subsettrans and C its comparison directory.
Entry offsets are zero-based, end-exclusive.

| Entry bytes | Source | Lines |
| --- | --- | --- |
| 0–32 | `import ..fol.syntax, .integers;` and LF | literal |
| 32–138 | formal/source/syntax.miz | 263–267 |
| 138–1285 | S/append.miz | 315–336, 551–565 |
| 1285–24546 | S/singleton.miz | 11–189, 198–715 |
| 24546–59752 | C/nat_add.miz | 7–319, 326–504, 539–663, 708–1189 |
| 59752–60406 | C/integer_laws.miz | 4–22 |
| 60406–66877 | C/integer_arithmetic.miz | 1–197 |
| 66877–71821 | C/pc_concat.miz | 5–147 |
| 71821–98408 | C/mul_laws.miz | 79–402, 564–1104 |
| 98408–99542 | C/pc_get_last_index.miz | 29–69 |
| 99542–130531 | C/add_cancel.miz | whole |

Trial 20 entry SHA-256 `0df8bcb55b8668982586649087b0605e182cd4cc82f7d40cd465344211e8fa86`.
On dev-linux3 from each trial package, with the fixture environment,
offline Cargo, `$HOME/.cargo/bin` prepended to PATH, one thread, GPUs
disabled and FIXED the absolute supplied directory, the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.add_cancel indexed
```

Trial 20 exited 0 with 159 collected, `kernel 1`, `registration views 0`
and empty stderr. Rows are zero-based. The 28 distinct packages, byte maps,
commands, streams, edits and manifest are under `evidence/author`.
Trials 01–19 omit lines 97–402 of mul_laws.miz. Trial 01 also omits
LastPredecessorUnique.

| Trials | Observation |
| --- | --- |
| 03, 08–20 | Overlapping linked passes |
| 01, 04–05, 07 | Intake refusal `subset.source.unsupported_or_inconsistent` |
| 02, 06 | `kernel.theorem.unproved` |
| 21–28 | Invalid controls, 159 collected then `kernel.theorem.unproved` |

The standalone successor monotonicity branch stopped at 04–05.
The proof above uses the upper sum directly. Controls 21–22 mismatch
the addends (0 + 1 = 1 + 0), 23–25 reverse strict comparisons (0 ∈ 1),
26 keeps the old upper value at the new index (both start at zero),
27 loses equality at zero and 28 shifts just one zero coordinate by one.
Diagnostics do not locate the failed step or prove a counterexample.

Linked comparison only, with same-entry proof providers. No local or
ordinary package verdict, audit, qualification, pin or acceptance change,
original target closure, MML correspondence, pilot execution, R generation
or P ⇒ R validation. All prior STOP and HOLD decisions remain in force.
