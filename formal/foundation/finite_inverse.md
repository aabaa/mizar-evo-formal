# Finiteness via the reverse graph for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**Trial 06 checked two new rows.** Write B = ec_image(R) and
I = reverse_cut(lib_grid(B,A), R). The equality ec_image(I) = A
holds for every graph R on A. The checked finiteness equivalence
requires I to be a graph on B. **The step from injectivity to that
premise is a hand application of the rectangle criterion.** The linked
attempts with injectivity alone stopped unproved in trials 07–08.

| Row | Linked comparison result |
| --- | --- |
| 122 | [PlanReverseImage](finite_inverse.miz#L3-L84) constructs exactly I and proves ec_image(I) = A. No finiteness or injectivity hypothesis. |
| 123 | [PlanFiniteViaReverse](finite_inverse.miz#L88-L130) assumes fol_graph(R,A), the defining equality for I and fol_graph(I,B). It supplies a common set equal to ec_image(I) and A and proves fol_finite(A) iff fol_finite(B). |

## Proof and remaining application

Use the [original graph and finiteness tests](../fol/syntax.miz#L213-L244).
Write R(x,y) for fol_value(R,x,y). For every object p the
[#300 reverse cut](graph_inverse.md#how-the-results-fit-together) satisfies

    p ∈ I  ⇔  p ∈ lib_grid(B,A) ∧ ∃ sets y,x. p = lib_code(y,x) ∧ R(x,y).

* **Row 122.** The grid bounds the second projection by A. For each
  x in A, totality gives a y with R(x,y). That row puts y in the
  [actual image](../../checker/rup_transition.miz#L4999-L5003), so the
  cut contains the reversed row I(y,x). Use this same y as the
  [listing witness](finite_inverse.miz#L29-L46) on B. Unfolding the
  listing and pair codes gives x in ec_image(I). Every object of A
  has a set witness, which gives the reverse inclusion for arbitrary
  objects. Extensionality gives equality, including when A is empty.
* **Row 123.** Apply [PlanFiniteImage](finite_image.miz#L365-L418)
  to R on A for the forward direction. For the converse use the
  same theorem on I on B, then substitute the equality from 122.
  The trace cites 117, 122 and 117 in that order. Row 122 proves the
  needed reverse row directly from the cut. Neither new row cites
  the rectangle criterion or assumes a supplied enumeration.

**Hand derivation for injective R.** Take any graph R on A satisfying
[ec_distinct(R,A)](../../checker/rup_transition.miz#L4644-L4649).
Apply [PlanRectangleCriterion](graph_inverse.miz#L287-L327) to R,A,B,
and call its witness J. For each y in B, [PlanGraphImageRange](finite_image.miz#L4-L52)
gives ec_listed(R,A,y), hence an x in A with R(x,y). Conversely each
such row puts y in B. If x,z in A both store y, instantiate
ec_distinct at x,z,y to obtain x = z. These are exactly the two
clauses of the criterion, giving fol_graph(J,B).

The criterion gives the displayed object law for J, including the
grid bound. Thus p belongs to J iff it belongs to I for every object p.
Equivalently, [PlanInverseRows](graph_inverse.miz#L3-L23) identifies
both J and I with its unique witness, whose rows on B satisfy
I(y,x) iff R(x,y). Transfer fol_graph(J,B) along J = I and apply
123. This gives **fol_finite(A) iff fol_finite(ec_image(R))** under
the two requested hypotheses. No separate choice of preimages is needed.
The transfer and specialization together have no successful linked check.

This differs from [#309](injective_image.md), which transports a supplied
distinct enumeration at fixed length. [#305](finite_image.md) permits
repetitions. No universal enumeration assumption, cardinal inequality,
#220 bound, open theorem or proof receipt enters here.

## Trial 06 source map

ASSURE-06/v1 Q/X-DATA, FOL-01/v1 and LIB-01/v1, following
[#37](../proof-plan.md). Formal parent
`53064446bc2fb6962c54de031164643ad0ff1946`.
[Language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3 and 13.4,
Chapters 14 and 16, with the [A.9 notation caveat](README.md#authority-and-reuse).

Keep fixed/vocab07/package intact, including [syntax](../fol/syntax.miz)
lines 1–351. Add the full parent [integers](integers.miz) and
[collections](collections.miz) in src/foundation. Assemble finite_inverse.miz
there by concatenation without separators. Lines are inclusive and byte
ranges are zero-based with exclusive ends.

| Source | Lines | Source bytes | Entry bytes |
| --- | --- | --- | --- |
| [#305 trial 08](finite_image.md#trial-08-source-map), all 14 slices including the [case 49 excerpt](graph_composition.md#candidate-excerpt) | complete | 0–35636 | 0–35636 |
| [checker/rup_transition.miz](../../checker/rup_transition.miz#L4644-L4650) | 4644–4650 | 143660–143848 | 35636–35824 |
| #300 evidence/author/cut.miz | 1–8 | 0–291 | 35824–36115 |
| [graph_inverse.miz](graph_inverse.miz#L1-L136) | 1–136 | 0–5560 | 36115–41675 |
| [graph_inverse.miz](graph_inverse.miz#L285-L328) | 285–328 | 11514–13091 | 41675–43252 |
| [finite_inverse.miz](finite_inverse.miz) | 1–130 | 0–4505 | 43252–47757 |

Entry SHA-256 `47c78192448bbc9eef49a5e8e168c051b56c07748f0ee7c25439688022747e8e`.
Rows 118–121 are ec_distinct, reverse_cut, PlanInverseRows and
PlanRectangleCriterion. Both new statements use the private comparison
witness from [#300 trial 14](graph_inverse.md#trial-14-source-map).
Its exact bytes follow, including the blank line after end.

```mizar
:: Private comparison witness for bounded separation on a supplied set G.
definition
  let G, R be set;
  private func ReverseCutDef: reverse_cut(G, R) -> set means
    for p being object holds p in it iff p in G &
      (ex y, x being set st p = lib_code(y, x) & fol_value(R, x, y));
end;

```

## Unsigned author observations

Fixture processor `8e2656332727cea9d1db689732bab06e8b6cd202`,
prebuilt fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Each fresh package on dev-linux3 used the fixture environment with
`$HOME/.cargo/bin` prepended to PATH, Cargo 1.100.1 offline, one
build job, one thread and GPUs disabled. With FIXED the absolute
fixed directory, the command from each package was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.finite_inverse indexed </dev/null
```

| Trials | Outcome |
| --- | --- |
| 01–02 | Universal object-law implication unproved (123). Explicit cut and bounded listing witness checked (123). |
| 03–04 | Standalone fibre conditions stopped twice at intake. Branch stopped. |
| 05–06 | Direct conditional equivalence stopped at intake. Giving A as a common projection witness checked (124). Only 06 counts. |
| 07–08 | Applying the rectangle criterion in the finite proof, then explicitly bounding its witness and splitting the transfer, both unproved (125). Branch stopped. No credit for the injectivity-only statement. |
| 09–16 | Eight controls on 06 each collected 124 and were unproved. |

Both passes exited 0 with Kernel schema 1, zero registration views
and empty stderr. Intake means exit 1 with
`subset.source.unsupported_or_inconsistent` before collection.
Unproved means exit 1 with `kernel.theorem.unproved`. Neither diagnostic
isolates a step. The scientific manifest under evidence/author covers
16 distinct inputs, exact maps, edits, invocations and raw streams.
No old input replay or retry of the #300 combined inverse proof.

Hand checks for controls use A = {0}, R = {0 ↦ 1}, B = {1} and I = {1 ↦ 0}
unless varied.

* 09 drops graph totality by keeping only set membership of A. Empty R
  misses 0. 10 swaps the grid bounds, losing the reversed row.
* 11 equates the reverse image to B. It is {0}. 12 offers x instead
  of y as the reverse key. That proof witness is outside B.
* 13 drops identification of I. The graph {1 ↦ 1} has the right domain
  and wrong image. 14 drops functionality of the reverse. A constant
  graph on the naturals has finite singleton image and infinite domain.
* 15 removes the projection equality from the substitution step.
  Like 12 this edits only the proof. 16 negates finiteness on the
  right of the equivalence, false even for empty graphs.

No standalone local check, normal package acceptance, independent audit,
qualification, original target closure, Algorithm or pilot execution,
R generation or P ⇒ R validation. No changes to original definitions,
axioms, signatures, Kernel, TCB, pins or normal acceptance. All prior
STOP and HOLD decisions remain. Foundation consistency, MML correspondence,
specialist review and #39 remain open.
