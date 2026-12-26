# Integer operation existence

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · linked author comparison · HOLD

**Scope correction.** The grant label `int-add-unique` predates the
[#293 result](signed-balance.md). The owner selected general subtraction
existence and, independently, multiplication existence. No uniqueness
work, natural/pair separation, signed order or reopening of the grouped
balance output elimination.

**Multiplication checked.** [SignedMultiplicationExists](product_signs.miz#L355-L427)
at zero-based row 239 proves the following in trial 12 using the original
[LibIntMulDef](../../../../formal/foundation/integers.miz#L92-L101).

```mizar
for x, y being set st lib_integer(x) & lib_integer(y)
holds ex z being set st lib_integer(z) & lib_int_mul(x, y, z)
```

**Subtraction open.** The target replaces `lib_int_mul` above with
[`lib_int_sub`](../../../../formal/foundation/integers.miz#L86-L90).
Informally, [IntNegateTotal](integer_laws.miz#L181-L247) supplies t
with both negation edges at y. LibNegateDef gives integer t.
[SignedAdditionExists](signed_balance.miz#L1146-L1162) supplies integer z
with `lib_int_add(x,t,z)`. Taking that same t witnesses LibIntSubDef.
Neither the transfer at an arbitrary negation edge (01–02) nor a
separate round trip retaining the sum existential at its middle value
(21–22) checked. Both stopped on recurrence. The comparator gave no
failing step. The general theorem has only this informal argument.

## Multiplication proof

[ProductSigns](product_signs.miz#L6-L177) (233) takes one natural
product a × b = c. [BalanceSigns](signed_balance.miz#L5-L43) (172)
supplies the integer values and parts for each magnitude. Write −a
for lib_negative(a), including −0 = 0. For parts (p,n), (q,m), the
four products in definition order and the two sums u,v are as follows.

| Inputs | pq, nm, pm, nq | u,v | z and its parts r,s | u + s = v + r |
| --- | --- | --- | --- | --- |
| a, b | c,0,0,0 | c,0 | c (c,0) | c |
| −a, −b | 0,c,0,0 | c,0 | c (c,0) | c |
| a, −b | 0,0,c,0 | 0,c | −c (0,c) | c |
| −a, b | 0,0,0,c | 0,c | −c (0,c) | c |

[MulRightZero and MulLeftZero](nat-mul.md) (207,232) give the zero
terms. SumRightZero and IntAddLeftZero (122,119) supply the sums.
Each row introduces all thirteen witnesses directly with endpoint c.
The private predicates has_product and product_pair (234–235) name
the desired existential and both columns for one row.
[ProductAtMagnitude and ProductMagnitudes](product_signs.miz#L192-L284)
(236–237) choose the results and use MulConstruct (222) once.
[ProductRow](product_signs.miz#L286-L351) (238) and row 239 apply
LibIntegerDef to x and y in turn. A negative code gives a nonzero
natural magnitude k and hence the value lib_negative(k). The cases
need only cover the inputs.

An independent conditional construction (03–05) reached ProductAtTerms
given both decompositions and four natural product facts. It used
SumSwapAll and BalanceDirections to construct both sums and a signed
gap. Choosing four products together (06) and splitting that choice
into two pairs (07) stopped on recurrence. Trial 12 uses none of those
new rows or any subtraction draft.

## Exact linked inputs

Formal parent `4cf768184823566efefc0f1f4f66b48d11d6adb1`.
[Specification](../../../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` §§13.4, 16.2–5
and the [comparison convention](../../../../formal/foundation/README.md#authority-and-reuse).
The supplied fixed/vocab07 record identifies comparison processor
`8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Copy fixed/vocab07/package unchanged, including src/fol/syntax.miz
(Formal lines 1–351). Add only integers.miz and the named entry under
src/foundation. Concatenate without separators. Lines are one-based
inclusive and byte ranges zero-based with exclusive ends.

* For product_signs and signed_mul use formal/foundation/integers.miz
  lines 1–26, 39–67, 76–84, 92–101. For signed_sub use 1–15, 39–90.
* Every entry starts with the exact [#293 trial 41 entry](signed-balance.md#exact-linked-comparison)
  bytes 0–171872, SHA-256
  `0fb275279e8dc2cd0a97de452213f5efb4c1d4269d1add361e5602bcf9e856b1`.
  Append the applicable rows below in order, then the trial fragment.
  All source names in the table are relative to this directory.

| Entries | Source | Lines | Entry bytes |
| --- | --- | --- | --- |
| signed_sub | integer_laws.miz | 116–247 | 171872–176069 |
| Both multiplication entries | nat_add.miz | 320–325, 505–538, 664–690 | 171872–173787 |
| Both multiplication entries | nat_mul.miz | 1–540 | 173787–191077 |
| product_signs | nat_mul.miz | 597–703, 1117–1417 | 191077–203816 |
| product_signs trial 12 | [product_signs.miz](product_signs.miz) | 1–427 | 203816–218326 |

Trial 08 alone extends the first 597–703 range through comment line 705.
Trial 12 file hashes follow.

```text
a68458e73380aa2c1fad9d97012663a8ec562de946e225a971d6e4a00364e150  integers.miz
078015fe8dee7c9a0458dcc090f12f6ec3690f5e452eefe814bda9807d5a990c  product_signs.miz
```

On dev-linux3 from each copied package with the supplied vocab07
environment, PATH prefixed by `$HOME/.cargo/bin`, offline Cargo, one
thread and GPUs disabled, FIXED the absolute supplied directory and
ENTRY the entry stem

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" "foundation.$ENTRY" indexed </dev/null
```

| Trials | Entry | Observation |
| --- | --- | --- |
| 01–02, 21–22 | signed_sub | 207 collected, kernel.theorem.unproved |
| 03–05 | signed_mul | Overlapping passes through 228 items |
| 06–07 | signed_mul | 229 and 230 collected, kernel.theorem.unproved |
| 08–12 | product_signs | Overlapping passes through 240 items, kernel 1, registration views 0 |
| 13–17, 19–20 | product_signs | Invalid controls, 240 collected, kernel.theorem.unproved |
| 18 | product_signs | Header alone weakened, subset.source.unsupported_or_inconsistent |

Passes exited 0 with empty stderr. Refusals exited 1. Controls 13–16
erase pq, reverse the output parts, exchange cross products or zero
the endpoint in the four respective rows. Magnitudes 1,1 distinguish
each. Control 17 chooses +1 for 1 × −1 and 19 forces zero for 1 × 1.
Control 20 weakens both header and proof guard on y, admitting {1}.
Trial 18 gives no Kernel result. Refusals alone prove no counterexample.
All 22 distinct packages, exact maps, mutations, raw streams, commands
and manifest are retained in evidence/author.

Linked comparison with same-entry proof providers and the comparator’s
set basis only. No separate local or ordinary package verdict, independent
audit, original target closure, execution of arithmetic or pilot, R
generation or P ⇒ R validation. No change to original definitions,
representations, axioms, Kernel, TCB, pin, acceptance, signatures,
qualification or HOLD decisions. Foundation consistency, MML correspondence
and uniqueness remain open.
