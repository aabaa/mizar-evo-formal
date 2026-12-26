# Stopping point for conjunction projection

[Formal #56](https://github.com/aabaa/mizar-evo-formal/issues/56) · TR-05/v1 · FOL-01/03 v1 · unsigned author comparison

**STOP at the child’s successor.** The linked check proved
[TvCutSequence](validation_cut.miz#L6-L50) for a specified natural subdomain.
Two distinct attempts to derive the cut ending at an earlier judgement
returned `kernel.theorem.unproved`. Neither identified a failing leaf.
All eleven [original targets](validation_lemmas.miz) remain open.

## Witness and gap

The [immediate projection](validation.miz#L110-L116) branch of
[TvGoalRuleSound](validation_lemmas.miz#L8-L12) needs a satisfaction
witness for the selected child r. The following is the **informal**
application of the checked restriction, following
[#266](https://github.com/aabaa/mizar-evo-formal/pull/266).

* Let E, H end at k in the production satisfaction witness. Take the
  respective lengths n and u from [the derivation](fol/syntax.miz#L327-L333)
  and [the semantic trace](fol/semantics.miz#L176-L195). Each is a
  successor of k. There is no need to assume equality of supplied lengths.
* After identifying the [true And branch](fol/semantics.miz#L146-L152)
  in the last semantic step, the selected
  [prior](fol/semantics.miz#L96-L111) supplies j ∈ k and V. At j, E
  stores the judgement (one, zero, r), H stores V and V gives value one
  at the original assignment g and empty stack.
* Set m = j ∪ {j}. Naturalness of k gives naturalness of j and j ⊆ k.
  Successor construction gives a natural m with j ∈ m and m ⊆ k.
  Hence m ⊆ n and m ⊆ u. Use **one m** for D = pilot_rows(E,m) and
  T = pilot_rows(H,m). The missing checked construction is this pair
  of sequences with successor length m, ending at the same j with that
  judgement and that V. Even the single-sequence specialization from
  `fol_sequence(R,n) & fol_successor(k,n) & j in k` stopped.
* At any retained i, every index below i belongs to m by transitivity.
  The two read equivalences therefore preserve exactly the same witnesses
  in both prior predicates, including tests for zero and all pushed stacks.
  This would preserve the arguments, term and truth clauses in both
  directions and allow reuse of each [semantic step](fol/semantics.miz#L162-L174).
  Formation of r is already required by the goal rule. The final step
  would use D, T, j and V in [semantic value](fol/semantics.miz#L186-L212).

Decoding the last step and excluding foreign constructors, carrying the
prior equivalences through every clause and proving the resulting trace
and satisfaction remain unchecked here. No semantic uniqueness or open
trace theorem was assumed. This construction uses no stage validity.

## Exact checked boundary

For any sequence R of length n and natural m ⊆ n, the **specified**
separation pilot_rows(R,m) is a sequence of length m. For all sets i,x
its read at i with value x is equivalent to i ∈ m and the original read.
The shape argument adapts [PlanSequencePrefix](foundation/collection_lemmas.miz#L74-L113).
That theorem gives an existential prefix for comparable lengths with
agreement at retained keys. Here the reverse direction recovers the key
guard even for an arbitrary proposed read, using the object pair code.
For example, with n = 2 and m = 1, a read at 1 in R is absent from
the result even if both values coincide. Dropping the subset guard
would allow n = 0, m = 1 and R empty, violating totality. These are hand
checks. No further comparator case was run after the repeated diagnostic.

Row 70 uses PilotRowsDef, PilotCodeDef and PilotMembersDef, the original
sequence, graph, natural, transitive, set-member, subset, value and pair
definitions and the comparator's built-in basis. It cites no theorem.
The included PlanNaturalMember uses LibNaturalExtremaClause and
LibApplyExtremaClause. PilotMakeSuccessor constructs pilot_succ directly.
The stopped proof tried to compose those results with row 70. No prior
theorem or stopped variant is counted as new progress.

## Reproduction and custody

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The [specification pin](../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, including
[Chapter 16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Predicate parentheses remain pending. The shared prebuilt
[#254 comparator](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
and saved packages are trust assumptions. Before and after each case the
imported executable had SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

Use Cargo.toml, Cargo.lock, empty src/lib.rs and src/fol/syntax.miz
([lines 1–351](fol/syntax.miz#L1-L351)) from #281 22-exact. The only
other file is src/validation_cut.miz. Start with `import .fol.syntax;`
and a blank line. Append the following inclusive LF lines from #292
05-seed-reads package/src/validation_history.miz, SHA-256
`31eb9a3b7251ca9be073863906915533047b07efd9765d7a1b7db638a5d5f5e4`.
Add one blank line after each interval, then the complete candidate.
Offsets are half-open byte intervals.

| #292 lines | Source bytes | Entry bytes |
| --- | --- | --- |
| 224–447 | 7854–15500 | 21–7667 |
| 457–463 | 15819–16090 | 7668–7939 |
| 677–702 | 22760–23727 | 7940–8907 |
| 821–889 | 27080–29108 | 8908–10936 |

The [committed fragment](validation_cut.miz) is candidate 01, entry
bytes 10937–12879. Entry SHA-256 is
`ad94d87a59cc91d1b2605551d33745ee99393979446ec8beed7ef5650ca9d1c8`.
Each fresh package used the saved 05 environment and null stdin.

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" validation_cut indexed </dev/null
```

| Case | UTC on 2026-12-26 | Exit | Observation |
| --- | --- | ---: | --- |
| 01-domain | 20:42:09.969441–20:42:10.585915 | 0 | 71 items, Kernel schema 1, zero registration views, empty stderr |
| 02-child | 20:42:30.205322–20:42:30.721428 | 1 | 73 collected, unproved with explicit read equivalence and named cut |
| 03-bound | 20:42:48.557797–20:42:49.089521 | 1 | 73 collected, unproved after naming the conclusion in both theorems and splitting the subset and length arguments |

The author archive under `../evidence/research/author` retains each
candidate, package, source map, before/after inventory, driver, argv,
environment, timing, status and raw streams. From the checkout,
`python3 -B ../evidence/research/verify.py` checks the records statically.
No prior replay, standalone local or pin check, build, independent audit,
pilot execution, R generation or P ⇒ R validation. No original definition,
signature, trust boundary or qualification change.
