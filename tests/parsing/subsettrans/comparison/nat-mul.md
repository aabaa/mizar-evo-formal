# Natural multiplication by finite traces

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · Q/X-NUM · LIB-01/v1 · author comparison only · HOLD

Trial 26 checked [the proof fragment](nat_mul.miz) with the unchanged
[LibNatMulDef](../../../../formal/foundation/integers.miz#L17-L26).
For all natural a and b there exists a unique c with
`lib_nat_mul(a, b, c)`. The four laws establish the actual products
a × 0 = 0, a × 1 = a, 0 × b = 0 and 1 × b = b. Uniqueness concerns
the result. The proof does not require equality of witness graphs.

## Argument and checked rows

The linked comparison collected 182 items. Rows 139–181 (zero-based)
add 32 theorems, nine private predicates for the witnesses and two private
bounded separations. No original definition or signature changed.

* **141, 144–150.** Start with the singleton storing zero. At length
  n = S(b), keep every old edge and append (n,t) for t = c + a at the
  endpoint c. `PilotPush` gives a sequence on S(n). At b = 0,
  `IntAddLeftZero` gives t = a.
* **152–159.** `AddNatTotal` uses `AddConstruct` to supply t. Separate
  indices lacking a product in S(b). Zero is excluded and failure descends
  to the greatest member by the extension just proved. `AddInduction`
  makes the set empty. `MulExistence` needs only the two natural guards.
* **162–171.** For two independent graphs, functionality fixes the
  input at a shared row and `AddUniqueness` fixes the next value.
  Descend in the set of keys with no common value, using zero as the
  shared start. At b, functionality identifies both outputs.
  [MulNaturalMultiplication](nat_mul.miz#L1091-L1113) combines both results.
* **172–177.** Any run starting at v with v + a = v ends at v.
  Separate keys missing v and descend using the next-value rule.
  Apply this to the constructed product with v = a = 0 using
  `PilotAddZero`.
* **178–181.** Reuse the graph of 0 + b = b unchanged. For each
  successor edge from x to y, build the inner sequence [x,y] on S(1)
  to witness x + 1 = y. This turns the outer graph into the required
  multiplication trace with factor one.

## Reproduction

Formal parent `250dcb232370958dbc5b714e9802fdd005a0469f`.
[Language pin](../../../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
especially §§13.4 and 16.2–5, with the [comparison convention](../../../../formal/foundation/README.md#authority-and-reuse).
The supplied fixture identifies processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
Prebuilt comparator SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

In a copy of `fixed/vocab07/package`, add only the two files below under
`src/foundation`. The reached template `src/fol/syntax.miz` equals
`formal/fol/syntax.miz` bytes [0,9781). The other template modules are
unreached. Ranges are zero-based, end-exclusive. Concatenate without
separators. S denotes `tests/parsing/subsettrans`, C its `comparison`
directory. The entry prefix [0,74525) is exactly the
[integer comparison entry](integer-laws.md#exact-comparison-input).

| Output | Source | Source bytes | Output bytes |
| --- | --- | --- | --- |
| integers.miz | formal/foundation/integers.miz | 0–1157, 1598–3240 | 0–1157, 1157–2799 |
| nat_mul.miz | `import ..fol.syntax, .integers;` and LF | literal | 0–32 |
| | formal/foundation/collection_lemmas.miz | 5421–5577 | 32–188 |
| | formal/foundation/examples.miz | 2350–3737 | 188–1575 |
| | C/integer_laws.miz | 0–9274 | 1575–10849 |
| | formal/source/syntax.miz | 4589–4695 | 10849–10955 |
| | S/append.miz | 10528–11126, 17688–18237 | 10955–11553, 11553–12102 |
| | S/singleton.miz | 568–6713, 6949–24065 | 12102–18247, 18247–35363 |
| | C/nat_add.miz | 0–26342 | 35363–61705 |
| | C/integer_arithmetic.miz | 0–12820 | 61705–74525 |
| | C/nat_add.miz | 26342–37942 | 74525–86125 |
| | C/nat_mul.miz | 0–52356 | 86125–138481 |

SHA-256 in output order

```text
1213afd45603278f6c02b2fbc77d9d4dfde4d8330eeadbb9b1044b6c7e7eac0a  integers.miz
16bf814344f4440bd596ef6f316776113bdbb1fe179c9cfb47de11ab5638cc7f  nat_mul.miz
```

From the trial package on dev-linux3 with the fixture environment,
`$HOME/.cargo/bin` prepended to PATH, offline Cargo, one thread and
GPUs disabled, where FIXED is the supplied absolute directory

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.nat_mul indexed
```

Trial 26 exited 0 with `kernel 1`, `registration views 0` and empty stderr.
All 34 inputs were distinct. Trials 01–22 also included singleton lines
717–1064 immediately after the integer entry. The final lift builds
its own two-row witnesses and needs no offsets theorem.

| Result | Trials |
| --- | --- |
| Checked stages, overlapping | 01–02, 04, 07, 09–10, 12–15, 19–20, 23, 25–26 |
| Intake refusal `subset.source.unsupported_or_inconsistent` | 05–06 simultaneous left induction, 11 common row, 16 endpoint-free graph, 24 graph lift |
| `kernel.theorem.unproved` | 03 right unit, 08 existence projection, 17–18 endpoint-free graph, 21–22 unit inversion |
| Negative controls, 182 collected then `kernel.theorem.unproved` | 27–34 |

The simultaneous induction, endpoint-free graph and inversion branches
stopped. No result relies on them. The diagnostics do not identify the
failed step. Controls respectively store one initially, omit the append,
force the right unit or all products to zero, require unequal results,
return b for the stationary product, repeat x in the inner graph and
force the left unit to zero. At input one the false unit, stationary
and universal zero claims fail. A repeated product refutes inequality.
The malformed graphs violate the start, domain or increment condition.
Rejection alone proves no counterexample.

Author evidence in `evidence/author` retains the original packages,
drafts, byte maps, mutations, commands, streams and hashes. This is
a linked comparison with same-entry proof providers. No separate local
or ordinary whole-package check, pin adoption, independent audit, MML
correspondence, original example closure, pilot execution, R generation
or P ⇒ R validation follows. Natural/pair separation and signed order
remain stopped.
