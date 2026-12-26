# Finite goal choices for a conjunction

[Formal #56](https://github.com/aabaa/mizar-evo-formal/issues/56) · TR-05/v1 · FOL-01/v1 · unsigned author comparison

**For any sets a and b, the unique finite set of raw choices for
And(a,b) is {a,b,And(a,b)}.** [TvConjunctGoals](validation_goal_set.miz#L96-L169)
constructs the set without any premises. The linked comparison checked
the proof and its two helpers together. All eleven [original typed
targets](validation_lemmas.miz) remain open.

## What is unique

The private [tv_goal_set(p,C)](validation_goal_set.miz#L1-L8) requires
[fol_finite(C)](fol/syntax.miz#L237-L244) and, for every set r,

    r ∈ C   iff   p = r or tv_projection(p,r).

[PR #266](https://github.com/aabaa/mizar-evo-formal/blob/510c3c9df9fb26b0475097f6a3427be2a0b47b72/formal/validation_rows.miz#L119-L195)
names the existential choice of a sibling in either operand order.
Its TvAndAlternatives identifies precisely the two possible child values.
The new proof starts with the empty set and adjoins a, b and the parent
in that order. Three uses of PlanFiniteAdjoin give finiteness, including
when a = b. Repeated entries in a listing are allowed. For example,
And(t,t) offers t and And(t,t). When t itself is a conjunction, its
children get no additional entries.

[TvGoalSetInclusion](validation_goal_set.miz#L10-L62) and
[TvGoalSetUnique](validation_goal_set.miz#L64-L94) apply to any p.
The membership law compares sets, while inclusion and extensionality
test objects. Finiteness supplies a set representative for each member
of C. Transfer it to D and use the equality to recover the original
object. The reverse inclusion follows by interchanging C and D.
This proves uniqueness of the set, leaving its listing unspecified.

The application to [TvGoalRuleDef](validation.miz#L110-L116) is by hand.
Keep the formation judgments for **both** goals under the same S and G.
For a conjunction, membership in C then describes the raw disjunction.
No typed equivalence or satisfaction implication was checked. In particular
the set exists even for malformed operands. It cannot supply premise
admission, model truth, assignment identity, complete basis coverage or
the semantic step in [TvGoalRuleSound](validation_lemmas.miz#L8-L12).

## Linked comparison

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification pin](../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`, including
[functors](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [proof rules](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Parenthesized predicate notation remains pending. Only the existing
[#254 comparator](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
ran, imported SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

**12-unique** ran on 2026-12-26 from 23:15:55.569298120 to
23:15:57.158612574 UTC. Exit 0, 130 items, Kernel schema 1, zero
release registration views and empty stderr. Indices 127–129 are the
three new theorems. No open theorem enters the package.

Use the saved order 287 residual fixture Cargo files, empty src/lib.rs,
fol/syntax 1–351, fol/semantics 214–220 after `import .syntax;` and
validation 110–124 after `import .fol.syntax, .fol.semantics;`.
Its values module is unused. Include the full original foundation/integers
and foundation/collections from order 131. For src/validation_goal_set.miz
append the following in order with inclusive LF intervals.

1. `import .fol.syntax, .fol.semantics, .validation;` then
   `import .foundation.integers, .foundation.collections;` and a blank line.
2. [#39 finite_adjoin_full 5–1141](https://github.com/aabaa/mizar-evo-formal/blob/5e2f0c6353645a4f20504cfc69c5f256a5348996/formal/foundation/finite_adjoin_full.miz#L5-L1141),
   one blank line and [#39 finite_subset 263–316](https://github.com/aabaa/mizar-evo-formal/blob/33903ba4d8d6bad8ea13ecf586cf420ce8e8602e/formal/foundation/finite_subset.miz#L263-L316).
3. [collection_lemmas 115–147](foundation/collection_lemmas.miz#L115-L147),
   [#266 validation_rows 77–196](https://github.com/aabaa/mizar-evo-formal/blob/510c3c9df9fb26b0475097f6a3427be2a0b47b72/formal/validation_rows.miz#L77-L196)
   and the complete [new fragment](validation_goal_set.miz).

Entry SHA-256 `f20cad1eb7664795e8c2c353e62c5e9d58ae81ef8adf984ff7d4ec281849a77d`.
From each fresh package the command used ENTRY=validation_permutation
for 01–05 and validation_goal_set thereafter.

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" "$ENTRY" indexed </dev/null >../stdout 2>../stderr
```

## Stops and controls

All 15 inputs were distinct. Pass means exit 0 with schema 1 and zero views.
U means exit 1 with `kernel.theorem.unproved` and no identified failing
step. Counts include dependencies. Only 12 supplies the reported proofs.

| Inputs | Question and outcome |
| --- | --- |
| 01–03 | Matching positions by event ID. The read law and ID transport passed 66. Destination existence and uniqueness U 68, existence alone U 69. Stopped. |
| 04–05 | Inverting one order on its ID domain. Direct and named occurrence proofs U 67 and U 68. Stopped. |
| 06 | Conjunction goal set existence passed 129. Superseded by 12. |
| 07–08 | Existence for arbitrary codes, then separate operand orders. Both U 132. Stopped. |
| 09–11 | Sibling relation. 09 exited 1 at `subset.source.unsupported_or_inconsistent`. Explicit pair witnesses and factored cases both U 133. Stopped. |
| 12 | Unique finite goal set for a conjunction passed 130. |
| 13–15 | Exclude b, include And(b,a), require C ≠ D in the final statement. Each U 130. |

For 13 use a = b = 0. The right child remains available. For 14 take
a = 0, b = 1. The reversed code contains a nonempty tag singleton,
so differs from both 0 and 1. TvAndCoordinates separates it from the
parent. For 15 take D = C. These are hand counterexamples independent
of the comparison verdicts.

The author archive retains the exact packages, proof fragments, tool
provenance, UTC times, commands, exits, raw streams and manifests.
The shared probe, fixture snapshot and binary remain trust assumptions.
Independent root audit is pending. No standalone local or pin check,
build, execution of the pilot or Checker, R generation, P ⇒ R validation,
qualification, reusable receipt, Kernel, TCB, axiom or trust change.
