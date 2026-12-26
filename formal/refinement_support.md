# A set of failing positions for the support bound

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-02/v1 · SRC-06/v1 · Job 185 · unsigned author comparison

**[RefineSupportBound](refinement_lemmas.miz#L44-L54) remains open.**
One new construction passed in a local comparison with imported excerpts.
Neither the support step nor the induction was mechanically discharged.
No original refinement or [soundness](soundness_lemmas.miz) target closed.

## Checked construction

[RefineFailureWitness](refinement_support.miz#L20-L66) takes the successor
length and final annotated read from [TrConditionalFactDef](source/conditional_obligations.miz#L53-L67).
B denotes the bound called J in the original theorem. In the contradiction
case the endpoint support K is outside B in the sense K ⊈ B.
No assumption about any earlier row or the propagation relation is needed.

The two private definitions [separate positions](refinement_support.miz#L5-L18)
inside n using the pattern of [AddMismatchDef](source/parsing.miz#L1573-L1578).
A position fails if **some** annotated read there has support outside B.
The object p admitted to the set must equal a set index i.
The proof takes exactly a and K in that test, then last for i. It derives
last ∈ n from the successor, exhibits the separated set M, proves M ⊆ n
and shows last ∈ M, hence M ≠ ∅. These are the premises for applying the
extrema clause of [FolNaturalDef](fol/syntax.miz#L192-L211) once naturalness
of n is projected. The comparison did not check that application.

In trial 07 the zero-based indices are 0–54 for FOL, 55 for TrFactDef,
56–57 for RefineWithinDef and RefineFailuresDef and 58 for the theorem.
The proof uses FolSuccessorDef (40), FolZeroDef (0), FolSubsetDef (37)
and the two private definitions. It keeps fol_value and tr_fact intact.
It neither decodes arbitrary pair codes nor requires uniqueness of reads.

## Remaining argument by hand

The following gives the intended application to the exact original
statement. None of the following steps has proof credit from trial 07.

1. Keep all original hypotheses and take D, n, last from the conditional
   fact. Assume K ⊈ B. Apply row 58. Since n is natural, pick i in M with
   i = x or i ∈ x for every set x in M. For j ∈ i, transitivity gives
   j ∈ n. Equality i = j contradicts i ∉ i. If i ∈ j then transitivity
   of i again gives i ∈ i. Thus j ∉ M.
2. Open failure at i to obtain one read of tr_fact(b,L) with L ⊈ B.
   Apply the row clause at precisely i, b, L. The initial alternative
   contradicts the seed bound. Take its actual finite prefix range F
   and propagation witness. For **each** tr_fact(c,T) in F, specialize
   the range equality at that set to obtain j ∈ i reading tr_fact(c,T).
   If T ⊈ B then j itself witnesses j ∈ M. Hence T ⊆ B. A different
   support for c would not suffice.
3. In [TrPropagationDef](source/conditional_obligations.miz#L36-L49)
   the built-in widening uses L itself on the set fact, so the preceding
   argument gives L ⊆ B. In the registration case write J for the actual
   registration support. The read of E at r gives J ⊆ B. Retain the
   instance and graph H on A. For every chosen read H(c) = T the
   selection clause gives tr_fact(c,T) in F, hence T ⊆ B.
4. For an arbitrary **object** x ∈ L, finiteness of L in propagation gives
   [set members](fol/syntax.miz#L172-L183) by [FolFiniteDef](fol/syntax.miz#L237-L244).
   Take a set k = x. Apply the exact union iff at k. Either k ∈ J or
   there are c ∈ A and T with H(c) = T and k ∈ T. Both cases give
   k ∈ B, hence x ∈ B. This contradicts the failure at i, including
   when A is empty. The argument uses no termination, truth or activation
   premise and adds no hypothesis to the target.

The registration equation has the explicit c ∈ A guard. The distinct
[choice contract](../tracer/prerequisites.miz#L129-L139) omits that guard
in its union and does not include J. No conversion from that contract
or from [completed rounds](../tracer/prerequisites.miz#L167-L205) is assumed.

## Reproduction

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification pin](../docs/upstream-spec.md)
is `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the pinned
[functor rules](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [proof rules](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
The predicate-parentheses limitation in [ASSURE-06](assure06.md) remains.
Comparison only on [processor #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202),
supplied imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
All nine entries of fixed/SOURCE-SHA256SUMS matched. No rebuild.

Trial 07 uses Cargo.toml, Cargo.lock and src/lib.rs unchanged from
fixed/vocab07/package. Use just these three Mizar inputs, with zero-based
byte ranges excluding the upper bound. No other vocab07 clients are loaded.

| Package path | Bytes in order |
| --- | --- |
| src/fol/syntax.miz | Template file, identical to [syntax](fol/syntax.miz) [0,9781) |
| src/source/conditional_obligations.miz | ASCII `import ..fol.syntax;` and LF, then [lines 27–30](source/conditional_obligations.miz#L27-L30) [1453,1550) |
| src/refinement_support.miz | [Whole entry](refinement_support.miz) [0,2193), SHA-256 `b414aa65fc072d77cf5203126baf3f2420b5a63140168073c413d2c6691ab850` |

In each fresh package the command used null stdin and separate raw streams.
IMPORTED stands for the absolute supplied binary path recorded in invocation.json.

```sh
/usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" refinement_support indexed </dev/null
```

The child used the offline, single-thread, GPU-hidden environment in the
template invocation. Trial 01 failed before loading with OS error 2.
The template PATH lacked the installed Cargo directory. From 02 the
child PATH included /home/nakasho/.cargo/bin first, as in the prior S
comparison. No persistent environment changes. Trial 07 exited 0 with
empty stderr, Kernel schema 1, 59 indexed rows and zero registration views.
Each other trial exited 1. I denotes `subset.source.unsupported_or_inconsistent`
before a collected count. U denotes `kernel.theorem.unproved` after the
indicated count. Neither diagnostic identified a failing leaf.

| Trials | Distinct inputs | Results in order |
| --- | --- | --- |
| 01–03 | Union, registration application, separated carrier | OS error, I, I |
| 04–05 | Transfer from exact range, fixed annotation | I, I |
| 06–07 | Separation at endpoint, explicit witnesses | U 59, pass 59 |
| 08–09 | Exclusion below a supplied minimum | I, I |
| 10–11 | Obtain a minimum via extrema or directly | I, I |
| 12–13 | Trace an escaping ID into the choice graph | U 62, U 63 |
| 14–15 | Derive a strictly earlier failure from an offending read | U 60, U 60 |
| 16–18 | Extract a set key from failure of the object bound | I, U 60, U 61 |
| 19–21 | Decode competing annotations by graph functionality | I, U 62, U 62 |
| 22–24 | Extract a nonseed annotation from a failing index | I, U 63, U 64 |
| 25 | Reverse endpoint bound in 07 | U 59 |

The failed coordinate and seed inputs insert exact local bytes of
[collection_lemmas](foundation/collection_lemmas.miz) after entry line 3.
The ranges begin at 5202 and end at 6305 (19), 5727 (20–21) or 5577
(22–24). No such insertion occurs in 07 or 25.

Trial 25 replaces K ⊈ B by K ⊆ B in the theorem and assumption.
A hand counterexample takes last = 0, n = 1, a = K = B = ∅ and
D = {(0, tr_fact(∅,∅))}. By pair injectivity the only annotated read
has empty support. M is empty. Rejection alone would not prove falsity.

The adjacent author evidence retains all 25 distinct packages, drivers,
spans, inventories, argv, UTC times, resource measurements, hashes and
results. `python3 -B ../evidence/author/check.py` checked these captures
without comparator replay. No prior trial or full typed graph was run.
No execution of Tracer or Checker, authentication, normal-return proof,
reference generation, P ⇒ R validation, stage composition or qualification
follows. Kernel, TCB, axioms, pin, Stage2 and HOLD are unchanged.
Independent audit and owner disposition remain pending.
