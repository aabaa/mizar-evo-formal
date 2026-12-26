# Powers of two by finite doubling

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · author comparison only · HOLD

For every natural k there exists exactly one v satisfying the unchanged
[LibPowerTwoDef](../../../../formal/foundation/integers.miz#L28-L37).
The values at zero and one are one and two. Given `lib_power_two(k, v)`
and `fol_successor(k, m)`, for **every** candidate y the proof gives

```mizar
lib_power_two(m, y) iff lib_nat_add(v, v, y)
```

Trial 11 checked [the fragment](power_two.miz) in a linked comparison
with same-entry proof dependencies. Of 154 items, rows 124–153 add
22 theorems, seven private predicates and one private separation.
Indices start at zero. No original definition or import changed.

| Rows | Argument |
| --- | --- |
| 124–135 | Start with the singleton graph storing one. For n = S(k), keep every transition below k and append (n,t) with t = v + v. `PilotPush` supplies a sequence on S(n). The first offset at one and `LimitsBase` identify 1 + 1 with `fol_two`. |
| 136–144 | `AddNatTotal` uses `AddConstruct` to supply each double. Separate indices lacking a power in S(k). Zero cannot fail. Failure descends to the greatest member by the extension step, so `AddInduction` empties the set. [PowerExistence](power_two.miz#L599) takes only naturalness of the exponent. |
| 145–152 | In two arbitrary traces, functionality identifies both addends at a common row. Specialize `MulCommon` to that row's value, using `AddUniqueness` through `MulNextUnique`. Descend in `add_mismatch` from any disagreement. The common endpoint fixes both values without assuming graph equality. |
| 153 | [PowerDoubling](power_two.miz#L1037) extends a trace in one direction. In the other, construct a double and apply power uniqueness to an independently supplied successor value. |

## Exact comparison input

Formal parent `1ff79cbeca914b36cc1c4815ebdbd34f6e560a62`, including
[integer laws](integer-laws.md) from `250dcb232370958dbc5b714e9802fdd005a0469f`
and [multiplication](nat-mul.md). [Language pin](../../../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§13.4 and 16.2–5.
The supplied fixture identifies processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
The supplied comparator has SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Copy `fixed/vocab07/package` unchanged. Its reached `src/fol/syntax.miz`
matches `formal/fol/syntax.miz` bytes [0,9781). Under `src/foundation`
add `integers.miz` from `formal/foundation/integers.miz` bytes [0,1597)
and concatenate the following pieces as `power_two.miz` without separators.
S is `tests/parsing/subsettrans` and C is `S/comparison`.
All byte ranges start at zero and exclude the upper endpoint.

| Source | Source bytes | Entry bytes |
| --- | --- | --- |
| `import ..fol.syntax, .integers;` and LF | literal | 0–32 |
| C/integer_laws.miz | 0–839 | 32–871 |
| formal/source/syntax.miz | 4589–4695 | 871–977 |
| S/append.miz | 10528–11126, 17688–18237 | 977–1575, 1575–2124 |
| S/singleton.miz | 568–36922 | 2124–38478 |
| C/limits.miz | 2775–5380 | 38478–41083 |
| C/nat_add.miz | 0–22001, 22470–37942 | 41083–63084, 63084–78556 |
| C/nat_mul.miz | 2172–2367, 19082–19287, 21173–23456 | 78556–78751, 78751–78956, 78956–81239 |
| C/power_two.miz | 0–34255 | 81239–115494 |

```text
eb971e8ff2d315c0b30d0debe13e4f4ddecd39a34eb5d12e77f44434d2e51f1c  integers.miz
cfa092e4559beb3665dbe47c1a31ef3b3ff793d6f5be2c7588b4424e4b52daf8  power_two.miz
```

From the trial package on dev-linux3 with the fixture environment,
`$HOME/.cargo/bin` prepended to PATH, offline Cargo, one thread, GPUs
disabled and FIXED the absolute supplied directory, the invocation was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.power_two indexed
```

Trial 11 exited 0 with `kernel 1`, `registration views 0` and empty stderr.
The 18 distinct inputs and raw results are indexed in `evidence/author`.

| Trials | Observation |
| --- | --- |
| 01–02, 04–08 | Overlapping checked stages through both directions of doubling. |
| 03 | Direct exponent-one proof reached `kernel.theorem.unproved`. Trial 04 transported the first offset to a supplied successor explicitly. |
| 09–10 | Optional product by two on the right stopped at `subset.source.unsupported_or_inconsistent`, including the correction with separate implications. No product equivalence credited. Trial 11 drops the extra providers and uses `IntZeroNatural` directly. |
| 12–18 | Each collected 154 items then reached `kernel.theorem.unproved`. Mutations store zero initially, omit the new row, repeat the endpoint, force 2¹ = 1, force all outputs to zero, require unequal outputs and replace doubling by increment. |

The diagnostics do not localize a failed step. The invalid graphs break
the initial value, exact domain or transition. The singleton refutes
the zero-output and unequal-output claims. At exponent one, increment
would give three for the next value. Rejection alone proves no counterexample.

[ExactNaturalArithmetic](../../../../formal/foundation/examples.miz#L425-L428)
remains open as a whole. No separate local or normal package acceptance,
independent audit, processor adoption, qualification, pilot execution,
R generation or P ⇒ R validation follows. All previous stops and holds remain.
