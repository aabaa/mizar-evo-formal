# Finite support alternatives for one fact

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) S, unsigned
author draft. One auxiliary theorem passed an isolated linked comparison.
[RefineEmptyChoice](../refinement_lemmas.miz#L29-L33) remains open.

## What the comparison establishes

[FiniteSupportCut](empty_choice.miz#L38-L89) takes a finite set B of
candidate support sets, a table F and a fact a. It constructs a finite C
such that for every set L,

    L ∈ C  ⇔  (L ∈ B or L = ∅) and tr_fact(a,L) ∈ F.

In particular ∅ ∈ C exactly when F records that support for a. The proof
adjoins ∅ to B before separating the matching values. The set witness in
[SupportCutDef](empty_choice.miz#L28-L35) keeps the second argument of
[tr_fact](../source/conditional_obligations.miz#L27-L30) set-valued even
when testing membership of an arbitrary object. PlanFiniteAdjoin and
PlanFiniteSubset supply the two finiteness steps.

Only B must satisfy `fol_finite`. The conclusion concerns the size of C.
It does not assert that every element of B is itself finite. For use with
[annotations](../../tracer/prerequisites.miz#L8-L13), require a valid table.
For complete coverage of a, B must contain every nonempty support recorded
for a. For instance B = ∅ omits a recorded {j}. Nothing here constructs
that bound from F or checks a propagation history.

## Empty family and missing fact

The following consequences and connection are **informal**. The original
[choice predicate](../../tracer/prerequisites.miz#L129-L139) takes a set
A of required facts. B above bounds possible support values. These sets
have different roles.

* For A = ∅ and annotated F, the empty graph witnesses K = ∅. Both finite
  sets have the empty listing. Conversely every graph row would require
  a key in ∅. Hence the union has no set member. Finiteness of K supplies
  set representatives for all its members, giving K = ∅ by extensionality.
  Thus the family of alternatives is {∅}, with one element.
* For A = {a}, totality requires one support at a. If no row for a
  exists there are zero alternatives. If the only row for a carries ∅,
  the singleton graph mapping a to ∅ gives one alternative again.
  With both ∅ and {j} available, the two singleton graphs give distinct
  supports. They do not require a choice between different facts.
* Concretely, start the bounded construction with B = ∅. Adjoining ∅ gives
  the singleton {∅} used at [initialization](../../tracer/prerequisites.miz#L151-L163).
  The theorem's membership test leaves either {∅} or ∅ according to the
  row at a. For the two-support example take B = {{j}}. These deductions
  use the set-member clause of [FolFiniteDef](../fol/syntax.miz#L237-L244).
  No equivalence with the full existential graph predicate was checked.

## Source and limits

The 3,072-byte [comparison suffix](empty_choice.miz) includes the three
original definition blocks verbatim. The proof uses the fact constructor.
The other two declarations show the intended interface. They contribute
no premise about F or a choice witness. Only the private separation
function and the theorem are new.

Case 09 used Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
Take lines 1–2213 including the final LF of
`formal/foundation/collection_lemmas.miz` at comparison commit
`d1f29c6f4587799c774905586107bf1d607dbdbd`, then one LF and the complete
suffix. The source dependencies are rechecked in the same entry. The
official parent's collection file does not supply this prefix.
The resulting `src/foundation/empty_choice.miz` has SHA-256
`210f25620bf126e642aae5e4b01ad753e334915e09eeff6271ab5df3476669e9`.
Use the unchanged Formal syntax, integers and collections files in the
isolated 2026 package. The entry is a comparison fragment only.

The supplied comparator attributed to
`8e2656332727cea9d1db689732bab06e8b6cd202` checked 163 items with
Kernel schema 1 and zero registration views. The two false claims
omitting the empty candidate and forcing it unconditionally were
unproved. The exact original attempt stopped in the Kernel and its
one repair stopped at intake. The independent empty-pool and union
proofs also stopped. All attempts are preserved with #39 author evidence
under `refinement-empty-choice`.

The [language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10 and 13–16,
with the [predicate syntax caveat](../assure06.md). No standalone or
official-pin check, original-module acceptance, execution of trc_choices,
refinement proof, independent audit or qualification is claimed.
