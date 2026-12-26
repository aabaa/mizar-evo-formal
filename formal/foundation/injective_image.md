# Distinct enumeration of an injective image for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

[PlanInjectiveImage](injective_image.miz#L4-L7) checked at row 118 of
119 in linked comparison 09. For **each supplied enumeration** L,

    lib_enumerates(L, n, A) & fol_graph(R, A) & ec_distinct(R, A)
      ⇒ ∃ T. T = term_composition(n, ec_image(R), L, R)
             & lib_enumerates(T, n, ec_image(R)).

Here [ec_distinct(R,A)](../../checker/rup_transition.miz#L4644-L4649)
says that two keys in A with the same value in R are equal. A need
not be an ordinal. [Graph shape](../fol/syntax.miz#L213-L235) places
every key of R in A. The conclusion uses the original
[LibEnumeratesDef](collections.miz#L68-L76) with the **same n**.
There is no finite range, codomain or nonempty input assumption.

## Argument

1. [Lines 11–51](injective_image.miz#L11-L51) project the sequence
   and exact range from L. [PlanImageSequence](finite_image.miz#L254-L361)
   supplies the graph on n and both directions of coverage for the
   [actual second projection](../../checker/rup_transition.miz#L4999-L5003).
   Graph functionality enters via [PlanCompositionAt](graph_composition.miz#L4-L110).
   Every path at one position uses the same intermediate value, and
   R has a unique output there. This proves functionality of T.
2. [Lines 52–121](injective_image.miz#L52-L121) take rows T(i,y) and
   T(j,y), writing T(i,y) for fol_value(T,i,y). Apply
   [ModelCompositionCell](graph_composition.md#candidate-excerpt) twice.
   Keep both edges of each path together, L(i,x) with R(x,y) and
   L(j,z) with R(z,y). The singleton guards hold by reflexivity.
   [PlanGraphLookup](collection_lemmas.miz#L157-L188) puts x and z in A.
3. [Lines 122–160](injective_image.miz#L122-L160) use injectivity of R
   to get x = z. Substitution gives L(j,x), so distinctness of L at
   i,j gives i = j. Taking the composition itself now supplies all four
   clauses of LibEnumeratesDef. For n = 0 there are no rows to compare.

[#305](finite_image.md) allowed repetitions. Only its source through
PlanImageSequence enters here. [#174](https://github.com/aabaa/mizar-evo-formal/pull/174)
checked [EcEnumerationExists](../../checker/rup_transition.miz#L10457-L10503)
in a separate checker comparison at processor
`09c54809c52571c1300f9ac5ce12dcfe92014306`. On paper one can first
obtain L,n from fol_finite(A) there and then apply this theorem.
That composition has no linked check here. A possibly repeating witness
of [FolFiniteDef](../fol/syntax.miz#L237-L244) need not have length n.
No length uniqueness or cardinal inequality is used or claimed.

The selected registration image and its enumeration stop in
[#254, trials 10–11](https://github.com/aabaa/mizar-evo-formal/blob/9dd66e35a7277e922e5e1b26fd4ecb238de9a1b0/formal/source/registration_growth_carrier.md#L192-L194)
remain separate. No [open foundation theorem](collection_lemmas.miz#L398-L410),
[#220](https://github.com/aabaa/mizar-evo-formal/pull/220) bound,
inverse graph, PlanFiniteImage or proof receipt enters this check.

## Trial 09 source map

ASSURE-06/v1 Q/X-DATA over FOL-01/v1 and LIB-01/v1, following
[#37](../proof-plan.md). Formal parent
`869e254fe836d3abca433f95dd65917effc36705`.
[Language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3, 13.4 and
Chapters 14 and 16, with the [A.9 notation caveat](README.md#authority-and-reuse).

Use fixed/vocab07/package unchanged, including [syntax](../fol/syntax.miz)
lines 1–351. Add the complete parent [integers](integers.miz) and
[collections](collections.miz) under src/foundation. Concatenate these
slices there as injective_image.miz without separators. Lines are inclusive.
Byte intervals are zero-based and exclude the end.

| Source | Lines | Source bytes | Entry bytes |
| --- | --- | --- | --- |
| [#305 trial 08](finite_image.md#trial-08-source-map), first 13 slices through ec_range, including the [case 49 excerpt](graph_composition.md#candidate-excerpt) | assembled prefix | 0–21763 | 0–21763 |
| [finite_image.miz](finite_image.miz#L1-L362) | 1–362 | 0–11799 | 21763–33562 |
| [checker/rup_transition.miz](../../checker/rup_transition.miz#L4644-L4650) | 4644–4650 | 143660–143848 | 33562–33750 |
| [injective_image.miz](injective_image.miz) | 1–160 | 0–5585 | 33750–39335 |

Entry SHA-256 `00b08577ed977b41c3ed4ccc7d9bda23448abf83dd4d6bcde9525f629a216569`.
Rows 0–116 use the #305 prefix. Row 117 is the existing ec_distinct.
Only 118 counts as new. Its trace cites 116 once, 102 and 110 twice
each, takes the application of 101 with the original n and concludes
by 77. Trials 01–07 also include checker/rup_transition.miz lines
5005–5069 (bytes 154461–156336, entry 33750–35625) before their drafts.

## Unsigned author checks

Fixture processor `8e2656332727cea9d1db689732bab06e8b6cd202`,
prebuilt fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
On dev-linux3 each fresh package used the fixture environment with
`$HOME/.cargo/bin` prepended to PATH, Cargo 1.100.1 offline, one build
job, one thread and GPUs disabled. With FIXED the absolute fixed
directory, the command from the package directory was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.injective_image indexed </dev/null
```

| Trials | Result |
| --- | --- |
| 01–03 | Collision with two supplied input rows stopped at intake, then was unproved (121). Separate path applications and explicit substitution checked (121). This intermediate proof is retained only in evidence. |
| 04–05 | Standalone distinctness via two applications of EcEnumTotal was unproved twice (122). Stopped. |
| 06–07 | Equivalence of positions for a fixed preimage via EcEnumTotal was unproved twice (121). Stopped. |
| 08–09 | Opening the actual paths and citing the collision lemma was unproved (120). Cancelling the two edges directly and grouping coverage checked (119). |
| 10–14 | Five new controls on 09 each collected 119 and were unproved. |

Both passes exited 0 with Kernel schema 1, zero registration views and
empty stderr. Intake means exit 1 with
`subset.source.unsupported_or_inconsistent` before collection.
Unproved means exit 1 with `kernel.theorem.unproved`. Neither diagnostic
identifies a failing proof step. All 14 distinct inputs, maps, edits,
invocations and raw streams are indexed in the scientific manifest under
evidence/author. No #305 trial was rerun.

* 10 substitutes input distinctness for R's injectivity. 11 checks R
  only on n. Take n = 2, A = {2,3}, L = [2,3] and R mapping both
  keys to 4. Both altered premises hold and T = [4,4].
* 12 checks L for repetitions only on A. Take n = 2, A = {2},
  L = [2,2] and R = {2 ↦ 4}. Again T repeats 4.
* 13 removes the equality from the substitution step. 14 takes both
  paths from i, losing the row at j. These are proof edits only.

No standalone local or normal package check, independent audit,
qualification, original target closure, Algorithm or pilot execution,
R generation or P ⇒ R validation. No change to original definitions,
axioms, Kernel, TCB, pins, signatures or normal acceptance.
Foundation consistency, MML correspondence, review and #39 remain
open. All prior STOP and HOLD decisions remain in force.
