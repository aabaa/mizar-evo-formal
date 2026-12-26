# Reversible integer shifts from a natural sum

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · linked author comparison · HOLD

**Proved in comparison 03.** Given only `lib_nat_add(a,b,c)`,
[ShiftSigns](integer_shift.miz#L13-L278) proves all three rows below.
Write −k for `lib_negative(k)`, including −0 = 0. Each row asserts
**x ≤ y, x + k = y and y + (−k) = x** together, using the original
[parts, addition and order](../../../../formal/foundation/integers.miz#L61-L109).
For instance, −a ≤ b has the exact step c in both directions.

| x | k | y | Order cross sums | Forward sums | Return sums |
| --- | --- | --- | --- | --- | --- |
| a | b | c | a, c | c, 0 | c, b |
| −c | b | −a | a, c | b, c | 0, c |
| −a | c | b | 0, c | c, a | b, c |

For parts (p,n) of x and (q,m) of y the order column gives p + m
and q + n. DifferenceOrder at a + b = c and 0 + c = c supplies the
weak bounds. Each addition column gives the sums of the positive and
negative input parts. Adding the output's negative and positive parts
respectively gives **c on both sides** in all six balances. BalanceSigns
supplies the parts, SumCommutative the reversed natural sum, and
IntZeroNatural, IntAddLeftZero and SumRightZero the zero cases.
There is no sign exclusion premise.

[ShiftChoices](integer_shift.miz#L296-L383) selects six witnesses under
the same hypothesis. For (start, distance) the proof chooses upper endpoints
c for (a,b), −a for (−c,b), and b for (−a,c). It chooses lower endpoints
−c for (−a,b), a for (c,b), and −b for (a,c), the last by exchanging
the addends. The three private predicates abbreviate the conjunction
and its two existential forms. In the 192-item input the new theorems
are rows 188 and 191, the abbreviations 187, 189 and 190. Indices start
at zero. Row 188 cites the original addition six times and order three
times. Row 191 uses row 188 twice.

## Limit of the result

**Hand argument only.** For a magnitude a and an arbitrary natural
distance k, a + k gives the outward endpoints at a and −a. For the
other two, BalanceDirections gives either a + d = k (use the crossing
row in both orientations) or k + d = a (use d + k = a). The integer
carrier covers both signs. Trials 04 and 05 stopped at the magnitude
step before extending to arbitrary integers. The correction specialized
the full ShiftChoices conclusion and grouped the choices by direction.
The same refusal recurred. There is no failing-step diagnostic.

The checked result constructs particular endpoints. Comparing two
independently given sums under translation would require relating their
chosen parts to those in a supplied order witness. No such agreement,
uniqueness, general order law or original example closure follows.
Neither separation nor the earlier general signed order attempt was retried.

## Source identity and observation

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`.
[Specification](../../../../docs/upstream-spec.md) and official processor
pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3, 13.4 and
16.2–5, with the [comparison notation](../../../../formal/foundation/README.md#authority-and-reuse).
The supplied #254 record identifies comparison processor
`8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt `imported` SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Static comparison of [#293](https://github.com/aabaa/mizar-evo-formal/pull/293)
trial 41 with [#295](https://github.com/aabaa/mizar-evo-formal/pull/295)
trial 12 found the entire 171872-byte signed entry at the start of the
product entry. The entries matched their manifests and maps. The recorded
stdout hashes matched both saved streams. Available source slices agreed byte for byte. For mul_laws,
add_cancel, nat_difference and nat_mul only the packaged slices and
mapped hashes were available. No prior input ran. No product proof is
used. The signed provider is cut after BalanceDirections, before
BalanceTrichotomy and SignedAdditionExists.

For trial 03 copy `evidence/prior/signed/41/package` outside the original,
replacing only `src/foundation/` with the following two files. The reached
`src/fol/syntax.miz` matches Formal lines 1–351. Concatenate without
separators. Lines are one-based inclusive, bytes zero-based half-open.

| File | Output bytes | Source | Lines |
| --- | --- | --- | --- |
| integers.miz | 0–1984 | formal/foundation/integers.miz | 1–15, 39–67, 76–84 |
| integers.miz | 1984–2268 | formal/foundation/integers.miz | 103–109 |
| integer_shift.miz | 0–154657 | #293 trial 41 src/foundation/signed_balance.miz | 1–4907 |
| integer_shift.miz | 154657–168094 | [integer_shift.miz](integer_shift.miz) | 1–383 |

```text
52b860ba6f57e84470b910e37e91321433433b5af76cc8a2a0c4dacd7dc39859  integers.miz
89f5a19e7c6a9d08b30b0583921ff743692700ebdd75d5fa76220f7fc2be8ab1  integer_shift.miz
```

From each new package, PRIOR the absolute supplied prior directory,
with the exact signed/41 environment (offline Cargo, one thread, GPUs
disabled), the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PRIOR/imported" foundation.integer_shift indexed </dev/null
```

| Trial | Collected | Exit | Observation |
| --- | ---: | ---: | --- |
| 01 | 189 | 1 | General construction from explicit parts unproved |
| 02 | 189 | 0 | Direct three-case ShiftSigns |
| 03 | 192 | 0 | Includes ShiftChoices |
| 04, 05 | 193, 196 | 1 | Magnitude extension unproved, stopped |
| 06–11 | 192 each | 1 | Six invalid controls |

Trial 03 ran 2026-12-26 20:33:52.512791–20:33:56.047814 UTC.
Both overlapping passes reported `kernel 1`, `registration views 0`
and empty stderr. All refusals reported `kernel.theorem.unproved`.
Controls reverse the order or add k again on return (06–07, a=0,b=1),
exchange the two negative cross sums or change the crossing balance
endpoint to a (08–09, a=b=1), demand strict growth (10, b=0) or take b
below a instead of −b (11, a=0,b=1). These distinctions are by hand.
Refusal alone proves no counterexample. All eleven distinct inputs,
maps, edits, invocations, UTC times, exits and raw streams are retained
under `evidence/author`.

Same-entry proofs with linked source definitions and the comparator's
set basis only. No rebuild, official pin run, separate local or ordinary
package verdict, independent audit, arithmetic or pilot execution,
R generation or P ⇒ R validation. No original definition, representation,
axiom, Kernel, TCB, qualification, HOLD or #188 signature change.
Foundation consistency and MML correspondence remain open.
