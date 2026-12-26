# Integer representations and additive inverses

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · LIB-01/v1 · comparison only

On Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, trial 21 checked
**12 new theorem rows** in a single 129-item assembly. For every
`lib_integer(x)` it establishes both `lib_int_sub(x, x, fol_zero)` and

```mizar
ex y being set st lib_negate(x, y) & lib_int_add(x, y, fol_zero)
```

The same integer witnesses both predicates. This is existence. It leaves
open the equality of independently supplied negations.

## Arguments and limits

The numbers below are zero-based indices in trial 21.

| Rows | Result |
| --- | --- |
| 66, 68–70 | [Parts](integer_laws.miz) exist for every integer. Any parts witness gives an integer, and fixed parts determine the value. |
| 71, 73–74 | Each natural and its `lib_negative` negate each other. Every integer admits a round trip. Every supplied negation edge can be reversed. |
| 124–125 | [IntZeroTrace](integer_arithmetic.miz) is conditional on a run with zero start. `IntAddLeftZero` constructs the run and proves `lib_nat_add(fol_zero, b, b)` for every natural b. |
| 126–128 | Both orders of addition cancel at each natural magnitude. Both signs admit self-subtraction to zero. `IntSelfSubtract` gives the full integer statement above. |

[LIB-01](../../../../formal/foundation/integers.miz) represents a negative
integer by [0,n] for nonzero natural n. The parts witnesses are (n,0)
for a natural and (0,n) for the corresponding negative. At zero these
coincide. Swapping the coordinates reverses any negation edge. Membership
in the auxiliary doubletons is automatic and lets the proofs use the
same quantified witness. No open plan is cited.

For left zero the proof adapts the bounded descent of
[AddAgreeLast](nat_add.miz#L878-L1022). In the successor of b, separate
indices i without a row (i,i). Zero cannot fail. A nonzero failure would
pass to its greatest member h, since h belongs to b and `AddRead` advances
both coordinates together. `AddInduction` excludes any such failure.
`AddConstruct` supplies the trace. For cancellation the two intermediate
sums are a + 0 and 0 + a. Both equal a, and adding a zero result coordinate
preserves a. The opposite sign exchanges these sums. The subtraction proof
uses the corresponding negation as its middle value.

**Open.** Informally, [0,n] contains {0} but omits 0, since each of its
members contains 0. Thus it cannot be a transitive natural even for n = 0.
This follows from [the exact code](../../../../formal/fol/syntax.miz#L24-L27)
and [ordinal definitions](../../../../formal/fol/syntax.miz#L172-L204).
Both comparison attempts stopped before the Kernel. Uniqueness of the
parts of a value, functional negation and the implication from two
successive negations to equality of endpoints remain open. Symmetry and
existence alone do not give that implication. No signed order, arbitrary
edge cancellation, general signed sum or original example closure is claimed.

## Exact comparison input

Use the supplied `fixed/vocab07/package` unchanged as the package template.
Only two files are added under `src/foundation/`. The reached
`src/fol/syntax.miz` equals Formal lines 1–351. The other template
modules under `source` are outside the import graph. All ranges below
are inclusive at the fixed base, except for the two new whole fragments.
Concatenate bytes in order without separators.

* `integers.miz` uses `formal/foundation/integers.miz` lines 1–15 and 39–90.
  SHA-256 `0e0259f659e669cdd6ad97af135661f9d806e1c74369b028cf89c1153181ce42`.
* `integer_laws.miz` starts with `import ..fol.syntax, .integers;` and LF,
  followed by the table. SHA-256
  `c293b6021bfd4107e58021086dc1c7f578cef1503fedf723b0a005496c20d42c`.

| Source relative to Formal | Lines |
| --- | --- |
| formal/foundation/collection_lemmas.miz | 118–122 |
| formal/foundation/examples.miz | 76–117 |
| tests/parsing/subsettrans/comparison/integer_laws.miz | whole |
| formal/source/syntax.miz | 263–267 |
| tests/parsing/subsettrans/append.miz | 315–336, 551–565 |
| tests/parsing/subsettrans/singleton.miz | 11–189, 198–715 |
| tests/parsing/subsettrans/comparison/nat_add.miz | 1–828 |
| tests/parsing/subsettrans/comparison/integer_arithmetic.miz | whole |

The two imports are trimmed. Other proofs, including the arithmetic
prerequisites, are checked in the same entry. The three new private
definitions name decomposition, round-trip existence and a bounded set
of indices. The original predicates and signatures are unchanged.
No whole-package result or reusable theorem receipt follows.

## Observation

The [language pin](../../../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, especially §§13.4 and 16.2–5.
Parenthesized applications follow the [comparison convention](../../../../formal/foundation/README.md#authority-and-reuse).
The supplied record identifies processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
The prebuilt comparator had SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
There was no rebuild or pin check. Recorded command from the trial package
with offline Cargo on PATH, a single thread and GPUs disabled, where
`FIXED` denotes the supplied directory.

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.integer_laws indexed
```

Trial 21 returned 0, `collected 129`, `kernel 1`, `registration views 0`
and empty stderr. The 31 distinct inputs consisted of ten accepted
development stages, fourteen failed stages and seven rejected controls.
The stages overlap. The table records all failures. Neither diagnostic
locates a particular failed proof step.

| Diagnostic | Trials |
| --- | --- |
| `subset.source.unsupported_or_inconsistent` | 01–02 separation, 11–12 magnitude, 17–18 arbitrary edge cancellation, 20 inverse, 22 lifting natural sums |
| `kernel.theorem.unproved` | 03 parts, 05 constructors, 13–14 order, 23–24 lifting natural sums |
| `kernel.theorem.unproved` after collecting 129 | 25–31 negative controls |

The controls respectively reverse the negative parts, use a natural as its
own negative, omit the swap on reversal, force the left-zero sum to zero,
use zero for the common balance, subtract through the positive magnitude
and require the inverse to sum to one. The first six fail already at
magnitude one. For the last, the inverse of zero must sum to zero.
These are expected mathematical distinctions. Refusal alone certifies no
counterexample. Author evidence under `evidence/author` retains the packages,
source ranges, mutations, invocations and raw streams. Independent audit,
MML correspondence and the original proof milestones remain open.
No pilot execution, R generation or P ⇒ R validation took place.
