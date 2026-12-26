# Natural differences in the addition relation

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · linked author comparison · HOLD

Trial 15 checked seven [theorems](nat_difference.miz). For natural a and b,
**a = b or a ∈ b** is necessary and sufficient for a natural d with
[lib_nat_add(a,d,b)](../../../../formal/foundation/integers.miz#L6-L15).
The right operand is unique and is zero exactly when a = b. The two
directions have separate proofs. The attempted single existential
equivalence stopped at intake.

## Proof and scope

* [DifferenceExists, row 158](nat_difference.miz#L356-L426) gives the
  explicit existential with both naturalness and the original sum.
  The auxiliary membership d ∈ {b,d} lets the proof specialize to the
  same d when it removes this bound.
* [Rows 152–154](nat_difference.miz#L123-L196) start with the one-row
  trace at d = 0 (SumRightZero, 115). ConcatSumStep (114) extends a
  trace ending at i to one ending at S(i), advancing d to S(d).
* [Rows 155–156](nat_difference.miz#L198-L354) separate the strict
  upper endpoints i in S(b) that have no witness. Zero cannot belong
  to this set. For any failure i with greatest member h, AddMember
  (81) keeps h in the bound and AddPredecessor (82) gives i = S(h).
  A witness at h would extend to i. Since a ∈ i, maximality gives
  a = h or a ∈ h. The diagonal witness excludes equality, so h is
  another strict failure. AddInduction (84) makes the failure set
  empty. PilotMakeSuccessor (71) puts b in the bound.
* [DifferenceOrder, row 151](nat_difference.miz#L39-L121) works for
  **any** supplied sum. The initial row has key zero. The graph shape
  and pair code put that key in the exact domain S(d), so zero equals
  d or belongs to d. [DifferenceCompare, row 150](nat_difference.miz#L4-L37)
  translates both tests by a using SumTranslate (149) and a + 0 = a.
  The sum itself supplies all three naturalness guards.
* [DifferenceUnique, row 159](nat_difference.miz#L428-L463) gives the
  zero equivalence and quantifies over every competing right operand.
  SumCancelLeft (139) needs no shared trace.

The [ordinal and graph clauses](../../../../formal/fol/syntax.miz#L185-L233)
are unchanged. Rows 152 and 157 abbreviate witness formulas and 155 is
a private bounded separation. These are comparison helpers only. No
subtraction functor, subset-order equivalence, new axiom or open theorem
is used. The proof uses the comparison checker's set basis and the
listed source providers. Foundation consistency and correspondence
with MML remain open.

## Reproduction

Formal parent `6728a1c54585ba57a1c84134ee11b1f80beaec35`.
[Specification](../../../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` §§10.3, 13.4, 16.2–5
with the [comparison notation](../../../../formal/foundation/README.md#authority-and-reuse).
The supplied vocab07 fixture identifies processor
`8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Copy fixed/vocab07/package unchanged. Its src/fol/syntax.miz matches
formal/fol/syntax.miz lines 1–351. Add src/foundation/integers.miz
from formal/foundation/integers.miz lines 1–15. Concatenate the following
into src/foundation/nat_difference.miz with no separators. S denotes
tests/parsing/subsettrans and C its comparison directory. Lines are
inclusive and byte intervals are zero-based with exclusive ends.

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
| 71821–88779 | C/mul_laws.miz | 79–96, 564–1104 |
| 88779–89913 | C/pc_get_last_index.miz | 29–69 |
| 89913–117776 | C/add_cancel.miz | 1–448, 467–868, 900–955 |
| 117776–132150 | C/nat_difference.miz | 1–463 |

Trial 15 entry SHA-256
`1b957b43f2df9d1095c2ec72dd7fe84d9470e4e48fa07dba0fd094144e90cbf2`.
On dev-linux3 from each trial package with FIXED the absolute supplied
directory, the vocab07 environment, offline Cargo, PATH prefixed by
`$HOME/.cargo/bin`, one thread and GPUs disabled, the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.nat_difference indexed
```

Trial 15 exited 0 with 160 collected, `kernel 1`, `registration views 0`
and empty stderr. Row numbers are zero-based. The 26 distinct packages,
exact maps, invocations, raw streams and manifest are in `evidence/author`.
Trial 05 alone also includes formal/foundation/collection_lemmas.miz
lines 118–129 and 148–214 before the new fragment.

| Trials | Observation |
| --- | --- |
| 03, 06–07, 12, 14–15 | Overlapping linked passes |
| 01–02, 05, 08–10, 16–17 | Intake refusal `subset.source.unsupported_or_inconsistent` |
| 04, 11, 13 | `kernel.theorem.unproved` |
| 18–26 | Invalid controls, 160 collected then `kernel.theorem.unproved` |

Stopped after recurrence on standalone least zero (01–02), carrying a
diagonal witness in an invariant (08–09) and single equivalence packaging
(16–17). The checked proofs use graph-domain recovery and direct descent
of missing strict endpoints. No stopped result serves as a premise.

Controls 18–21 reverse strict membership, exclude equality, reuse d at
the next endpoint and reverse the strict difference. The zero trace and
0 + 1 = 1 distinguish those cases. Dropping order (22) admits 1,0.
Dropping naturalness of b (23) admits a = 0 and nontransitive b = {0,2}.
Exchanging endpoints (24) asks for 1 + d = 0 when a = 0 and b = 1.
Control 25 inverts the zero test at 0 + 0 = 0. Control 26 changes the
left operand, comparing 0 + 1 = 1 with 1 + 0 = 1. The diagnostics
neither identify the failing step nor prove the counterexamples.

Linked comparison with same-entry proof providers only. No separate
local or ordinary package verdict, independent audit, qualification,
signature, pin, Kernel, trust or acceptance change. No original target
closure, pilot execution, R generation or P ⇒ R validation. All prior
STOP and HOLD decisions remain in force.
