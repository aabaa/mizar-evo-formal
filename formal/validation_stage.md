# Which formulas can enter a stage background?

[Formal #56](https://github.com/aabaa/mizar-evo-formal/issues/56) · TR-05/v1 · SRC-06/v1 · FOL-01/03 v1 · unsigned author comparison

**Thirteen helper theorems passed in two linked excerpts.** All
[eleven original statements](validation_lemmas.miz) remain open and
byte-identical. The main result constructs the greatest supported subset
of an arbitrary inventory. Its inputs include a relation from records to
formulas. The connection of that relation to the typed extension selector
is informal. No open theorem was imported or assumed.

## The construction

Fix a stage i, the initial background B, the extension table T, a relation
L and a formula inventory U. Here U is local to the construction. It is
unrelated to the obligation domain in [TvBundleDef](validation.miz#L129-L147).
An occurrence of X before i requires an actual read of T at some e in i.
The constructed set [tv_at](validation_stage.miz#L96-L123) contains the
set members p of U satisfying

    p ∈ B  or  ∃ X. (∃ e ∈ i. fol_value(T,e,X)) ∧ fol_value(L,X,p).

Even if U contains every future formula, the cut still applies to the
event. Repeated formulas are allowed. A later record for p does not rule
out an earlier source for the same p. At an event with no entry there
is no new record. At an occupied event the incoming record first becomes
available at the successor, unless it was already available earlier.

These are the checked rows of [19-arity](validation_stage.miz), zero-based.

| Rows | Result |
| --- | --- |
| 61 | TvEventBoundary splits a record occurrence at the successor into an earlier occurrence or a read at i, in both directions, even for a sparse nonfunctional T. |
| 64–65 | TvAtMember and TvOriginMember give exact membership, including at the original fields F.background and F.extensions of [TrOriginData](source/staged_origins.miz#L40-L52). |
| 66–68 | TvAtStart excludes every contribution through an edge at zero. TvNewSource recovers an earlier index and the same X for both reads from any noninitial member. TvCandidateShape bounds the result and rules out non-set members even for arbitrary U. |
| 69–71 | TvTheoryCarrier recovers the signature, context and set members from [FolTheoryDef](fol/semantics.miz#L214-L220). For B with set members, TvBaseCriterion gives B ⊆ tv_at iff B ⊆ U. TvSharedPremiseGates extracts both theory requirements and the typed goal rule from [TvLocalRuleDef](validation.miz#L118-L124) at the constructed background when A = H. This covers only that special case. |
| 73 | TvGreatestCandidate takes the separated set as C and proves for every A that A ⊆ C iff A ⊆ U and each object in A has a supported set representative. In particular a one-sided support check may omit required formulas, whereas the greatest such set includes all supported candidates. |
| 75–76 | TvUnaryExtension constructs both [def_union](source/definitions.miz#L56-L78) outputs for the changing symbol class, with the new key and unary read, retaining both old sets. TvOldArity transports each old arity read through a supplied union. Neither result establishes freshness or a valid full signature. |

The five private definitions in this entry name earlier occurrences,
selected contributions, the separated set, one-sided support and binary
union. The [closure fragment](validation_closure.miz) adds one private
predicate for the six common trace conditions of
[TrConjunctionDef and TrCloseDef](source/translation.miz#L118-L147).
In **10-stationary row 104**, TvStationary constructs E = ∅, n = 0,
H = {(0,p)}, m = 1 for arbitrary p. It proves both sequence conditions,
successor, both endpoint reads, exact empty range and the no-repeat
condition. It reuses PcSupportSingleRow. The typed predicates and the
general endpoint inversion did not check.

## Application to the original rows, by hand

The following argument uses the intended [set-coded interpretation](fol/semantics.md#authority-and-assumptions)
and finite ordinals. It has no additional mechanical credit.

1. For the actual F = D.origins take T = F.extensions and B = F.background.
   From [the schedule](source/staged_origins.miz#L161-L181), T is a graph
   on a finite subset of F.event_count. Form L by taking the pair
   (X,X.axiom) for every **typed** extension X actually read in T.
   Take U to be B together with the second coordinates of L. This
   construction uses the entire table only to bound the inventory.
   It uses no stage background, theorem validity or model witness as an
   input. For any set p in the original background clause, either p is
   in B or the earlier typed witness supplies that same pair in L. Hence
   p is in U and in tv_at. Conversely, for a noninitial member, row 67
   gives a read before i and a pair in L with the same record. By the
   construction of L the record is typed and its axiom is p. Thus this
   candidate witnesses the exact [TrStageBackgroundDef](source/staged_origins.miz#L173-L181).
   A smaller inventory or arbitrary L need not do so.
2. The background definition tests **set** p. For an independently
   supplied Bᵢ it determines its set members. Upgrading this to object
   equality with the constructed set requires that all members of Bᵢ
   are sets. The constructed candidate has that property. Under a reading
   admitting non-set objects, the displayed biconditional alone does not
   exclude extra objects in an arbitrary Bᵢ. This matters for the
   [original universal target](validation_lemmas.miz#L46-L51) because
   fol_theory requires fol_set_members. No new premise has been inserted.
3. For a signature boundary use the functional signature graph on the
   successor of the event count. It identifies the witnesses in successive
   schedule steps with the named endpoints. An idle step is equality.
   In either fresh branch the untouched tables agree and the changing
   symbol class retains all keys and arity reads. At every index of the
   [actual formation derivation](fol/syntax.miz#L276-L351) reuse the same
   judgement, depth and operand witnesses. Only App and Atom need a
   symbol and arity read. Their argument graphs and all strict prior
   indices are unchanged. This preserves the whole derivation forward,
   including unrelated rows. Iterating along the finite interval gives
   formation at the later boundary.
4. The bundle gives a closed initial theory at zero. For e in i,
   [TrStagedReferenceDef](source/conditional_obligations.miz#L212-L224)
   gives introduction at e and its successor. The candidate conjunct
   gives [def_axiom](source/definitions.miz#L227-L248), whose four branches
   all require [def_forall](source/definitions.miz#L82-L94) and hence
   closure at that successor. Transport only formation to i by step 3.
   Together with steps 1–2 this accounts for exactly the initial and
   earlier formulas, with no assumption of their truth.
5. For an actual read of tr_row(G,A,p,K,origin), the
   [origin ledger](source/staged_origins.miz#L129-L158) supplies a
   sequent at i. In the empty-premise case use row 104 first with
   Not(False). For empty G use it with Imp(c,p), where c is the **same**
   conjunction witness. In each applicable case there are no steps
   below zero. The corresponding formation and sentence guards still
   have to hold. For a nonempty allocation, replay must preserve one
   enumeration and the whole implication. An arbitrary terminal witness
   needs an independent old-signature reconstruction of its intermediate
   formulas. A terminal derivation may contain unrelated future symbols.
   No validity is inferred backwards.

The last composition in [validation_lemmas](validation_lemmas.miz#L106-L137)
still needs actual same-ID coverage, per-side origin admission, closure
transport for the selected q, the local rule at the common stage, rule
soundness and consequence modus ponens. Production stage validity is
separate. The [#56 dependencies](https://github.com/aabaa/mizar-evo-formal/issues/56)
include the open #23. The #24 draft closure supplies no proof.

## Prior results and limits

The [#266 report](https://github.com/aabaa/mizar-evo-formal/blob/510c3c9df9fb26b0475097f6a3427be2a0b47b72/formal/validation_rows.md)
records row and And coordinates, immediate projection alternatives, the
two-step obstruction and exact typed identity guard. The GitHub head
and reconstructed tree match 510c3c9d and 72035865. The historical entry
hash matched from source alone. No #266 proof was included in a check or rerun. Historical observations
come from the fixed GitHub report. No separate dev3 raw retrieval was needed.
[#273](https://github.com/aabaa/mizar-evo-formal/blob/200d9767fcceea828c8ac313dd9a11d9a8b8aa6a/formal/refinement_results.md)
checks result shape, including a set-valued TV basis witness. It supplies
no admission, event or semantic premise. [#275](https://github.com/aabaa/mizar-evo-formal/pull/275)
concerns empty definition obligations. The [#276 formation work](https://github.com/aabaa/mizar-evo-formal/pull/276)
concerns judgement histories and node sets. None is counted here.

The [comparison collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L2822-L2843)
distinguishes structure and set operands. Compare the S argument at
[TrStageSignatureDef](source/staged_origins.miz#L54-L60) with
[FolValueDef](fol/syntax.miz#L213-L217). The
[structure field intake](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L5323-L5351)
also expects set or indexed forms where TrExtension uses plain nested
structure types. These are static limits. No whole-module check was
attempted. No structure cast, rewritten original declaration or
executable interpretation of L was used.

## Author evidence

Fixed Formal 94a252c69d40df8a67623819ed0169b890e5fdd4, tree
e2266a27ea95aac77056e7513046e82547390684. The [pin](../docs/upstream-spec.md)
22d63fd0673b9b00e589ef4c363f67ca350277ec and pending predicate notation
remain unchanged. See the pinned [functor rules](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [proof rules](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Only the prebuilt [#254 comparator](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
was used, imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Its fixture snapshot and shared binary cannot independently authenticate
the processor. No build, standalone local check or pin acceptance.

Reconstruct the two accepted packages with the existing vocab07 Cargo.toml,
Cargo.lock and empty src/lib.rs. Place the following modules under src
with .miz suffix. Paths and inclusive LF line intervals are from formal/.
Each indicated header ends in LF. Concatenate without other edits.

| Entry | Module | Source after header |
| --- | --- | --- |
| 19 | fol/syntax | Original 1–351, no header |
| 19 | fol/semantics | `import .syntax;` then 214–220 |
| 19 | source/staged_origins and source/definitions | `import ..fol.syntax;` then 40–52 and 56–60 respectively |
| 19 | validation | `import .fol.syntax, .fol.semantics;` then 110–124 |
| 19 | validation_stage | `import .fol.syntax, .fol.semantics;` then `import .source.staged_origins, .source.definitions, .validation;`, blank line, complete fragment |
| 10 | fol/syntax, fol/binding, foundation/integers | Original syntax 1–367 and both other files complete |
| 10 | source/translation | `import ..fol.syntax, ..fol.binding;` then 118–155 |
| 10 | source/proof_obligations and source/syntax | `import ..fol.syntax;` then 13–17 and 263–267 respectively |
| 10 | validation_closure | `import .fol.syntax, .fol.binding;` then `import .source.syntax as SrcSyntax, .source.translation, .source.proof_obligations;`, blank line, source/parsing 46–223, blank line, complete fragment |

The entry SHA-256 values are
`56250bfbd551b6d4a18c7c4b088560b5ac70ec562cc97b61e849112570b6bfd5`
for 19 and `d1f7a25af2d01e390255141a9bea4f7d44c770bb28fd90e456614f12eb15d1cf`
for 10. The command in each package was

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" "$ENTRY" indexed </dev/null
```

Eight of 24 distinct inputs passed. Each pass returned exit 0, Kernel
schema 1, indexed rows, zero registration views and empty stderr. Each
stop returned exit 1. U means `kernel.theorem.unproved` without a
reported failing leaf. Counts below are collected items, including
dependencies. Overlapping prefixes count once.

| Trial | Check | Result |
| --- | --- | --- |
| 01–03 | Cut graph read, typed empty closure, sparse boundary | U 65, kernel.definition.application_guard 105, pass 66 |
| 04–05 | Occupied and idle events with field specialization | My excerpt omitted the end of LibCodeDef. Load failed. Restoring that line reached U 68 and stopped |
| 06–09 | Bounded separation, cover construction, projected step, selected contribution | Pass 65, U 68, U 68, U 66 |
| 10–12 | Stationary construction, arbitrary empty inversion, joint typed guards | Pass 105, U 106, U 108 |
| 13–15 | Origin, shape and base results | Pass 67, 69, 71 |
| 16–18 | Range bound, greatest subset, occupied final step | U 75, pass 73, U 106 |
| 19–20 | Symbol and arity construction, combined App and Atom replay | Pass 77, U 79 |
| 21–24 | Remove the incoming row, admit the full inventory at zero, require zero arity, change the stationary endpoint to zero | U 77, 77, 77, 105 |

For 21 take i = 0, j = 1 and a single read at zero. For 22 choose
empty B and nonempty U. For 23 begin with an empty arity table, so
only the unary pair is present. For 24 take p = 1, since the only
read stores p. Rejection itself proves no counterexample.

The separate research archive preserves the original inputs, prior source
hashes, driver snapshots, every package including failures, source spans,
argv, environment, UTC times, status and both streams. From the checkout
`python3 ../evidence/research/verify.py` checks hashes and indexed output
without invoking the comparator. Independent root audit and Draft review
are pending. No pilot or Checker execution, R generation, P ⇒ R validation,
qualification, Kernel, TCB, axiom, HOLD or release change.

**Next independent hypothesis, untested.** For a fixed old symbol and
arity pair, separate the set of boundaries between i and j where that
pair is missing. Its least member, if any, must follow a boundary with
the pair. The idle equality or TvOldArity at that single transition
excludes it. This would isolate interval induction from the full App
and Atom witness construction.
