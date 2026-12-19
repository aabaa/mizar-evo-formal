# LIB-02/v1: staged representation refactoring

Issue [#38](https://github.com/aabaa/mizar-evo-formal/issues/38), based on
Formal `be568c223111c4fd6f8a8913d689d5f6ac1f0262`, after the reviewed
[#37 inventory](proof-plan-representations.md) and
[#14 judgments](source/translation.md). **Migration is blocked at the
required pin. This is a drafted plan with capability observations, not a
completed refactoring or an independently reviewed plan. Keep #38 open.**
The [author check report](../tests/capabilities/lib02/README.md) supplies
reproduction, exact input identities, controls and status boundaries.

## Authority, ownership and available abstractions

Specification and tool remain
[`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../docs/upstream-spec.md),
edition 2026. [Chapter 5 §§5.2, 5.5, 5.7–8][structure] describes records,
named constructors, selectors and exact-instance extensionality;
[Chapter 18 §§18.2.4–6, 18.8–9][template] describes type/value/schema
parameters and scheme applications. The schema examples use bracketed
theorem labels while §18.11's `theorem_item` grammar has only a bare label;
that inconsistency is unresolved. The schema probe observes the example
form, not a resolved conformance requirement. The Algorithm bracket suffix
is explicit in both §18.8.4 and Chapter 20 §20.1.1/A.20. These descriptions
do not imply that the processor implements every form.
Structure projection and typing laws do not identify an aggregate with a
Kuratowski pair or prove a set codec. Extensionality is restricted to exact
instances; it must not identify descendants merely because their parent
fields agree. No inheritance edge into `set` is proposed as an encoding.

The [LIB-01 reuse review](foundation/README.md#authority-and-reuse) pins
MML `047822c4d814630b28eec8ca6b455e9eb912d5ff`. Reuse its existing
TARSKI/XBOOLE_0, FUNCT_1, AFINSQ_1, ORDINAL1 and NUMBERS/INT_1 candidates,
rather than build another collection library. This unit inherits that
mathematical source review; it does not claim new MML checking. The required
processor checkout supplies no identified importable closure for these
articles. A namespace example or a successful parser fixture is insufficient.
The [shared Base boundary](../README.md#shared-library-boundary) still
requires a reviewed compatible package pin; no Base import or dependency
pin is added here. Later comparison-processor evidence in the README does
not establish capability at this unit's required pin.

Read-only issue/PR inspection on 2026-12-19 confirmed #14/#37 closed,
#38 open, and active pilot work in PRs
[#133](https://github.com/aabaa/mizar-evo-formal/pull/133),
[#134](https://github.com/aabaa/mizar-evo-formal/pull/134),
[#136](https://github.com/aabaa/mizar-evo-formal/pull/136) and
[#138](https://github.com/aabaa/mizar-evo-formal/pull/138).
Accordingly this slice changes no Tracer, Checker, pilot, formal definition,
theorem statement or external schema. It extends only the existing check
entry point with a separate pin-only profile. Owners of #39/#40 and #56
retain their proof interfaces. Their work and #12/#14/#16/#17/#19 acquire
no new gate. Independent plan review remains for the orchestrator/owner.

## First slice: read-only obligation rows

The stable representation is [TrRowDef](source/proof_obligations.miz):

```text
tr_row(G,A,p,K,o) = pair(G,pair(A,pair(p,pair(K,o))))
```

The concrete friction is the reconstruction test in
[trc_support](../tracer/prerequisites.miz), which repeats nested projections
for both a row and its parent. [The proposed five-field record](../tests/capabilities/lib02/row.miz)
uses `context`, `premises`, `goal`, `support`, `origin`. The intended
readability change is from `left(right(right(right(row))))` to
`view.support`, after obtaining a view of exactly that row. The original
reconstruction test must remain until exact decoding and its executable
refinement are established. A field projection on arbitrary malformed
input cannot replace that test.

Here `E`, `D` and `C` are mathematical names for proposed encoding,
partial decoding and the formed-code carrier, **not new language syntax or
implemented functions**. For a field tuple f=(G,A,p,K,o), define C to contain
exactly the old `tr_row` codes and require the following statements:

1. E of an exact five-field aggregate equals `tr_row(G,A,p,K,o)`.
2. D(E(f)) is defined and has exactly f's five coordinates. For z in C,
   E(D(z))=z. For z outside C, decoding refuses without a success value.
3. Two formed codes are equal iff all five coordinates are equal.
   Re-encoding preserves the old set value, not merely an isomorphic value.
4. For every row and parent used by `trc_support`, decoded support equals
   the old `trc_row_support`; every shape/refusal branch and every returned
   support is preserved. Finiteness, strict earlier-event edges, failed-ID
   refusal and exact transitive support remain separate checks.

Statements 1–3 require pair injectivity, constructor/selector laws, exact
record equality and a checked set encoding. Statement 4 additionally needs
the executable decoding/refusal refinement and the existing normal-return
contracts. [PlanPairInjective](foundation/collection_lemmas.miz) remains
the original target; its later comparison proof is not reproved here.
No `tr_sequent`, `tr_ledger`, `tr_support`, staged-origin or source-meaning
premise may be dropped because the carrier has named fields. Context is
the exact allocation context, premises retain all guards, and origin and
support remain distinct coordinates. An aggregate alone proves none of
their admissibility or authentication conditions.

Stage this slice as: review these obligations; check the minimal record and
codec at the required tool revision; prove both directions and malformed
refusal; then migrate only the two reconstruction sites and their examples.
The probe reaches local Algorithm typing but stops at
`algorithms.unsupported_source_types`; no codec check is reached. Therefore
the implementation/migration step is withheld. A future migration must
reuse the same old ledger and negative examples and establish the exact
returned values, rather than merely obtain matching accept/reject labels.

## Subsequent slices and preservation obligations

The owner follow-ups in #38 are requirements on the plan:
[event/stage](https://github.com/aabaa/mizar-evo-formal/issues/38#issuecomment-7280177028),
[test IDs and results](https://github.com/aabaa/mizar-evo-formal/issues/38#issuecomment-7283180746),
and [signature embedding](https://github.com/aabaa/mizar-evo-formal/issues/38#issuecomment-7285367892).
All candidates below are planned, with no migrated callers or proved
correspondence. The displayed notation is mathematical pseudocode.

| Slice and representative before/after | Exact correspondence, boundary case and dependency impact |
| --- | --- |
| Event and boundary domains: mistaken `i in F.event_count` at a model-path stage → a reusable boundary view, or the already corrected exact graph/value premise | For natural n, event(n,i) iff i∈n; boundary(n,i) iff i∈n or i=n, equivalently i∈successor(n). At n=0 there are no events but boundary 0 exists; at n>0 the terminal boundary n is still not an event. Recover a path key's boundary membership only from its graph on successor(n), its value relation and pair injectivity. Preserve `j in i` for genuine earlier events. Reuse PlanBoundaryDomain, TvStageEmbedding and AssureAlgorithmOnPath; do not restore the redundant incorrect event bound or add a nominal StageId without checking it. |
| Deep failure IDs in [evidence/rup.miz](../tests/evidence/rup.miz): `{successor(successor(fol_three))}` → a named constant such as `{failure_valid_chain}` | The constant must expand to the identical old expression, with an explicit name-to-code table for every changed failure site. The existing R05 valid-chain code is 5 in ordinal notation, while R05 order is 4; case names are not ordinal numbers. Keep distinct repeated R09 cases distinct. Neither unbound numerals nor runtime arithmetic is assumed. Start with one Algorithm-local `const` chain when its complete source types can check; avoid new imports solely for labels. All comparisons, clause IDs and failure-set values must remain identical. |
| Set-coded Result/Work: a narrow implication for `result=Ok(pair(E,pair(Z,k)))` → exhaustive success/error shape plus the semantic relation for every success | Preserve None=(0,∅), Some(x)=(1,x), Ok(x)=(2,x), Err(e)=(3,e), including carrier guards. Prove pair/payload recovery and Ok/Err disjointness before using typed cases. For all w, a normal success Ok(w) must imply w is the exact associated request/payload and satisfies the witness relation. Ok(∅), Ok of the wrong request and a malformed nested payload must not evade this implication. Retain the corrected #53 contracts and arbitrary-witness quantification; typed shape alone proves neither replay nor invocation association. Reuse LIB-01 and #25/#56 obligations, without reintroducing the former weak antecedent. |
| Old/new signatures: repeated old-symbol/arity hypotheses → an explicit signature embedding view alongside `def_reduct` | Emb(S,N) must assert valid signatures, inclusion of old function/predicate identities in the same kinds, and equality of arity reads for each old symbol. For every G,d,t,p, old well-formed terms/formulas must then be well formed in N with the identical code, context and bound depth. Reuse def_signature for fresh unary extensions and TvStageEmbedding for schedules. Keep model-domain/table preservation (`def_reduct`) separate from syntactic embedding and licensed expansion existence. DefOldFormulaPreserved and PlanOldTermPreserved retain their explicit two-signature formation premises until a separate embedding lemma derives them. |
| Exact-domain maps and zero-based sequences → genuine function restriction/update and XFinSequence | Map correspondence is equality of graph and exact domain; sequence correspondence preserves n and every row at i∈n, in both directions. Empty, hole, junk, conflicting and extra-index cases retain their current dispositions. AFINSQ_1 is the zero-based candidate; FINSEQ_1 requires an explicit i↦i+1 bijection and operation proofs. Keep PlanSequencePrefix/append/concat/update statements and their original assumptions. No unchecked Base import or host collection implementation substitutes for this work. |
| Repeated finite earlier-row proofs → checked predicate-parameter scheme; #40 fixed-point reuse only after #39 | Match the original witness domain and strict earlier-row relation, including duplicate or unused witnesses. For cardinality use a duplicate-free bijective enumeration, not just a possibly repeating finite witness. Prove witness independence and instantiate each premise at the same context. The pinned schema header probe fails syntax; the unbracketed diagnostic variant only collects declarations. Neither is a checked induction rule or library binding. Retain local proof targets; no generic fixed-point library is extracted now. |
| Shared formula values → retain distinct occurrences/edges | No abstraction change selected. Equal formulas at two paths do not identify the occurrences, scoped substitutions, staged snapshots or edge coverage. #56 remains responsible for exact coverage/refinement. The same restriction applies to registration `(fact,K)` alternatives: preserve every support alternative and the exact seed/context; erasure to plain facts has no arbitrary-support inverse. |

For the signature counterexample, take a nonempty model domain and one old
predicate identity p. Give p arity 1 in S and 2 in N, and give both models
the empty extension for p, with all other old tables and the domain equal.
An empty predicate extension meets either tuple-arity constraint, so table
preservation alone cannot detect the changed arity. A one-argument atom at p
can be well formed in S and ill formed in N. This is the owner-supplied
mathematical counterexample, not an executed checker model. Consequently
`def_reduct` must not silently gain an embedding premise: that would change
its meaning and its callers, rather than prove the missing result.

## Migration and acceptance boundary

No external migration is selected: SRC-01/v1.1 unresolved ASTs,
TR-01/v1 requests, #14 reference rows, #19 comparison requests and all
codecs keep their existing contracts. For the first slice the acceptance
boundary is exact old-code equality, so no wire version change is needed
*if* the stated equations are proved. Any implementation that changes codes,
field identities, occurrence ordering or refusal dispositions instead needs
an explicitly reviewed versioned migration with complete old/new fixtures.
In particular it must preserve independent R, exact premises/guards, whole
sequent scope, transitive prerequisite IDs, context, provenance and pending
status. Matching production output is not its correctness criterion.

**Planned:** slices and correspondence/refinement statements above.
**Drafted:** this plan and three bounded capability inputs.
**Mechanically checked:** only the named syntax, declaration and limited
Algorithm-type/Core observations in the report. **Executed:** check software
and inherited fixture tests, with no Algorithm evaluation.
**Proved:** no new theorem, codec, refinement or semantic equivalence.
There are no changes to formal definitions, axioms, inference rules, TCB,
pins or acceptance criteria. Local and linked proofs, pilot execution,
independent R generation and P ⇒ R validation receive no credit from these
checks. The remaining acceptance items are independent review and a checked,
proved and coherently migrated supported slice. Design alone does not close
#38; preserve the existing definitions until that slice becomes available.

[structure]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[template]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md
