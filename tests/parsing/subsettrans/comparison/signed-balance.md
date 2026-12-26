# Signed balance and integer addition

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · linked author comparison · HOLD

Trial 41 checked 21 [theorems](signed_balance.miz), seven private
predicates and two private bounded separations in rows 170–199.
The two main conclusions use the original
[integer predicates](../../../../formal/foundation/integers.miz#L52-L84).

* [SignedBalance, row 190](signed_balance.miz#L745-L763). For any natural
  p,n there are an integer z, parts r,s and a common natural c with
  `lib_int_parts(z,r,s)`, `lib_nat_add(p,s,c)` and `lib_nat_add(n,r,c)`.
  At least one part is zero. Both are zero exactly when p = n.
  Naturalness of r,s and c follows from the original predicates.
* [SignedAdditionExists, row 199](signed_balance.miz#L1146-L1162).
  For arbitrary integers x,y there is an integer z with
  `lib_int_add(x,y,z)`. The only premises are the two integer guards.

## Argument and dependencies

**Ordered inputs.** Informally, if a = b or a ∈ b, then
[DifferenceExists](nat_difference.miz#L363-L426) supplies d with a + d = b.
[DifferenceUnique](nat_difference.miz#L428-L463) identifies the zero
case. Since b + 0 = b, both orientations have a balance at b.

| p | n | z | r | s | c |
| --- | --- | --- | --- | --- | --- |
| b | a | d | d | 0 | b |
| a | b | lib_negative(d) | 0 | d | b |

**Checked proof.** The assembly checks DifferenceExists (163) and
DifferenceUnique (164). Direct use of the unbounded existential in
the ordered proof failed. The checked construction obtains the stronger
[bounded witness](nat_difference.miz#L123-L129) in one direction by
induction. [BalanceFromSum](signed_balance.miz#L56-L131) uses
DifferenceUnique directly at that witness. BalanceSigns (170) checks
the two integer values, including lib_negative(0) = 0. SumRightZero
(120) supplies the other sum. The table records the actual choices.

1. [Rows 173–183](signed_balance.miz#L133-L566) prove coverage by
   witnessed differences. The zero row and column use 0 + j = j
   (IntAddLeftZero, 117). SumLeftStep (126) turns i + d = j into
   S(i) + d = S(j), preserving the gap in either direction.
   For a fixed natural bound n, separate missing columns in the next
   row. Zero is covered. At a failure j with greatest member h,
   AddMember and AddPredecessor (86–87) give h ∈ n and j = S(h).
   The old row at h contradicts failure. AddInduction (89) therefore
   empties the set. A second bounded induction on missing rows in S(p)
   gives the entire row at p. Both inductions use the exact
   [finite ordinal clauses](../../../../formal/fol/syntax.miz#L185-L211).
2. [Rows 184–190](signed_balance.miz#L568-L763) take n in S(n) to obtain
   either p + d = n or n + d = p. DifferenceOrder (156) gives
   **p ∈ n or p = n or n ∈ p** in BalanceTrichotomy (186).
   BalanceTotal uses the same directional witnesses directly.
   No open comparison theorem or signed order premise enters the proof.
3. [Rows 191–199](signed_balance.miz#L765-L1162) retain the two cases of
   [IntPartsExist](integer_laws.miz#L29-L80) with explicit doubleton
   bounds. For parts (p,n) and (q,m), SumSwapAll (131) constructs
   p + q = a and n + m = b independently. BalanceAddAtSums applies
   BalanceDirections and BalanceSigns to a,b using the choices above.
   BalanceAssemble introduces p,n,q,m,r,s,a,b,c together for LibIntAddDef
   (60). It uses the same c in both equations. Direct elimination of the
   four output witnesses together failed, so the addition proof shares
   the construction with SignedBalance and does not cite its conclusion.

## Exact linked comparison

Formal parent `938ad55859dc97045aa9f8368fa3c601f3893dfd` (#290),
including [#288](add-cancel.md) and [#286](mul-laws.md).
[Specification](../../../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` §§10.3, 13.4 and 16.2–5,
with the [comparison notation](../../../../formal/foundation/README.md#authority-and-reuse).
The supplied vocab07 record identifies processor
`8e2656332727cea9d1db689732bab06e8b6cd202`.
Prebuilt imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Copy fixed/vocab07/package unchanged. Its src/fol/syntax.miz matches
Formal lines 1–351. Add only two files in src/foundation. Concatenate
the indicated ranges without separators. Lines are one-based inclusive,
bytes zero-based with exclusive ends. S denotes tests/parsing/subsettrans
and C denotes S/comparison.

| File and output bytes | Source | Lines |
| --- | --- | --- |
| integers.miz 0–1984 | formal/foundation/integers.miz | 1–15, 39–67, 76–84 |
| signed_balance.miz 0–32 | `import ..fol.syntax, .integers;` and LF | literal |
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
| 132150–132306 | formal/foundation/collection_lemmas.miz | 118–122 |
| 132306–133693 | formal/foundation/examples.miz | 76–117 |
| 133693–135543 | C/integer_laws.miz | 23–80 |
| 135543–171872 | C/signed_balance.miz | 1–1162 |

Trial 41 SHA-256 in file order

```text
b170f8fe9ad15a25f60d3a6617690d7fc7a5e6ca7ac0f7b76f95ad7c650eac53  integers.miz
0fb275279e8dc2cd0a97de452213f5efb4c1d4269d1add361e5602bcf9e856b1  signed_balance.miz
```

From each trial package on dev-linux3, FIXED the absolute supplied
directory, vocab07 environment with `$HOME/.cargo/bin` prepended to
PATH, offline Cargo, one thread, GPUs disabled and stdin from /dev/null

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.signed_balance indexed
```

Trial 41 exited 0 with 200 collected, `kernel 1`, `registration views 0`
and empty stderr. Rows are zero-based. The 53 distinct inputs, raw
streams, commands, source maps, controls and manifest are in
`evidence/author`. Trials 04–06 omit all three slices after byte 132150
before the new fragment. Trials 07–29 retain only the examples slice
of those three. The successful stages overlap.

| Trials | Result |
| --- | --- |
| 08, 10, 12–14, 18, 21, 23, 27, 29–30, 34, 36–37, 39, 41 | Linked passes |
| 01–03, 05–06, 09, 11, 15–17 | `subset.source.unsupported_or_inconsistent` |
| 04, 07, 19–20, 22, 24–26, 28, 31–33, 35, 38, 42–43 | `kernel.theorem.unproved` |
| 40 | `checker.definition.citation` after removing two local zero facts during refactoring, restored in 41 |
| 44–53 | Invalid controls, 200 collected then `kernel.theorem.unproved` |

Stopped the common-sum and least-missing-member approaches, direct
bounded conversion of DifferenceExists, initial pair projection,
independent zero-trace classification, ordered existential transfer,
reconstruction by three cases, grouped output elimination and the
separate ordered interface. No failed proof is used. The diagnostics
do not locate a failing step.

Controls omit equality at 0,0 (44), swap the positive parts, give the
negative branch a natural value or keep the smaller endpoint at
0 + 1 = 1 (45–47). They force two zero parts at 1,0, invert the
diagonal test at 0,0 or force the second endpoint to zero at 0,1
(48–50). The final three substitute zero for c at 1 + 0, require a
zero result for 0 + 1, or drop the integer guard on y, admitting
y = {1}. These are informal distinctions. Refusal alone proves no
counterexample.

Linked comparison with same-entry proof providers and the comparator's
set basis only. No separate local or ordinary package verdict, rebuild,
independent audit, qualification, signature, pin, Kernel, trust or
acceptance change. Original representations and definitions are unchanged.
Natural/pair separation and signed order stay stopped. Uniqueness of
parts or integer sums, foundation consistency and MML correspondence
remain open. No original target closure, pilot execution, R generation
or P ⇒ R validation. All HOLD decisions remain in force.
