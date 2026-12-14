# Proof evidence and reference checking: FOL-04/v1

Issue [#7](https://github.com/aabaa/mizar-evo-formal/issues/7) specifies a small
independent evidence calculus for INIT-02/v1 F0. It does not implement a checker.
[evidence.miz](evidence.miz) drafts finite FOL replay judgments;
[rup.miz](rup.miz) drafts the ordered-hint RUP relation;
[evidence_lemmas.miz](evidence_lemmas.miz) states soundness targets.
[SAT composition](sat-evidence.md), [hand examples](evidence-examples.md) and
the [#7 review](evidence-review.md) complete the contract. See the
[FOL-04 progress record](../../README.md#proofs-and-evidence) for checks,
execution and proof status.

## Authority and limits

Language/tool pin remains
[`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md).
Pinned [§16.1/16.4/16.5][proofs] distinguishes unsettled items, scope and
citations; [§21.7.1/21.7.5][atp] requires checked formula/substitution evidence,
exact provenance, equality schemas and goal/polarity binding, with external
search. The pin still describes trusted in-process SAT search. The separately
pinned owner direction [PERF-D07][perf] replaces that trust component with
checked UNSAT certificates; it **does not repin the language or claim an
upstream implementation**. The reference calculus here is an independent
mathematical candidate, not the production kernel format or new source syntax.

The authoring forms are the existing nonrecursive set-coded definitions and
`open theorem` forms of [FOL-01](README.md), [FOL-02](binding.md) and
[FOL-03](semantics.md), under pinned [A.9–A.14][grammar]. Ordinary parenthesized
predicate calls retain the owner-approved
[PRED-ARG-PARENS][parens] exception; it remains absent from the tool pin.
Core/library binding and the [coding, FV, substitution and semantic lemmas](../../README.md#foundations-and-logic)
are explicit dependencies. No syntax acceptance, foundation consistency,
completeness, production implementation verification or source proof follows.

## Request and evidence family

The mathematical request is `Q=(profile,S,G,A,p,origin)`:

- `profile` is exactly FOL-04/v1 and selects `Replay`, `RefutationReplay` or
  `SatRefutation`.
- `S` is the exact FOL signature; `G` is a finite allocated free-ID context.
  `A` is a finite theory and `p` a well-formed formula, both at depth zero in
  this same `S,G`. All source type guards remain explicit premises/formulas.
  Reserved eigenvariable IDs may be allocated in G, but are never silently
  introduced during replay. Every root premise and the goal share one assignment.
- `origin` retains the consumer's exact source/VC or bridge target, full lexical
  context, selected premise/guard origins, event/stage, admissible background,
  prerequisite ledger and dependency/specification/producer revisions. It is
  outside the logical rule judgment and must be independently justified.
  A is a mathematical set: equal formulas can share one logical member, but
  origin metadata must retain **every** required source premise/guard occurrence
  and its identity/multiplicity. Logical contraction never deletes an origin
  record, prerequisite or bundle row.

An evidence envelope repeats the exact request, evidence profile and complete
payload. The consumer freezes its expected Q independently. Replay evidence
contains two exact-domain finite sequences of equal length: judgments J and
rule witnesses K, plus last index k. `J[i]=(A_i,p_i)` and
`K[i]=(rule,payload)`. FOL-01 pairs/sequences supply the concrete mathematical
format; the tables below fix every rule payload. Indices are zero-based natural
ordinals. Each referenced index is explicit and **strictly earlier** than i.
There is no lookup by formula, spelling, production status or last matching row.
Every row is checked, including unused rows. For Replay the final judgment is
exactly `(A,p)`; RefutationReplay uses the same `(J,K,k)` payload but must end
in `(A union {Not(p)},False)`, computed from Q rather than supplied as a new
target. Its separate classical refutation soundness target is below. The SAT
payload is fixed in [sat-evidence.md](sat-evidence.md#sat-payload).
Empty evidence, holes, conflicting/extra graph entries, cycles, unknown
tags and extra payload fields refuse. `ev_derives` is this finite mathematical
relation, not an executable acceptance routine.

No wire codec is selected here. A future decoder must losslessly enforce these
carriers and reject duplicates/truncation/unknown fields; a mathematical set
graph does not detect duplicate serialized fields. #25 owns implementation,
decoding and refinement. No host semantic fallback is supplied.

## Replay rules

Write `i:A |- p` for row i. All A_i are finite well-formed theories in S,G;
every conclusion is well formed at depth zero, including discharged contexts.
`A+p` means exactly `A union {p}`. Equality of ASTs is FOL-02 canonical identity,
with no free-ID renaming or implicit simplification. Ordered pairs below use
`pair`, including nested payloads. A displayed empty payload is the empty set.

| Rule / payload | Earlier rows and side conditions | Row conclusion |
| --- | --- | --- |
| Hyp / empty | p in A | A |- p |
| Weak / j | j:C |- p; C subset A | A |- p |
| AndI / (j,l) | j:A |- q; l:A |- r | A |- And(q,r) |
| AndL, AndR / j | j:A |- And(q,r) | A |- q, respectively r |
| ImpI / (j,q) | j:A+q |- r | A |- Imp(q,r) |
| ImpE / (j,l) | j:A |- Imp(q,p); l:A |- q | A |- p |
| FalseE / j | j:A |- False | A |- p |
| NotI / (j,q) | j:A+q |- False | A |- Not(q) |
| NotE / (j,l) | j:A |- q; l:A |- Not(q) | A |- False |
| Classical / j | j:A+Not(p) |- False | A |- p |
| OrL / (j,r) | j:A |- q | A |- Or(q,r) |
| OrR / (j,q) | j:A |- r | A |- Or(q,r) |
| OrE / (j,(l,m)) | j:A |- Or(q,r); l:A+q |- p; m:A+r |- p | A |- p |
| IffI / (j,l) | j:A |- Imp(q,r); l:A |- Imp(r,q) | A |- Iff(q,r) |
| IffL, IffR / j | j:A |- Iff(q,r) | A |- Imp(q,r), respectively Imp(r,q) |
| AllI / (j,(b,a)) | j:A |- open(b,Free(a)); a in G, fresh in every A member and b | A |- All(b) |
| AllE / (j,(b,t)) | j:A |- All(b); open(b,t)=p | A |- p |
| ExI / (j,(b,t)) | j:A |- open(b,t) | A |- Ex(b) |
| ExE / (j,(l,(b,a))) | j:A |- Ex(b); l:A+open(b,Free(a)) |- p; a in G, fresh in A,b,p | A |- p |
| Subst / (j,(D,R)) | j:C |- q; admissible simultaneous R on domain D; A is exactly the image of C under R, p the image of q | A |- p |
| EqRefl / t | t well-formed at depth zero | A |- Eq(t,t) |
| EqReplace / (j,(l,(a,b))) | j:A |- Eq(t,u); l:A |- b[t/a]; a in G; p=b[u/a] | A |- p |

`b` in the quantifier rules is a formula body at depth one. `open` is exactly
`fol_open(S,G,0,t,1,b,result)`, including lifting under nested binders; t is
a well-formed depth-zero term. AllI freshness checks b **before** opening,
so existing occurrences of Free(a) cannot be captured as eigenvariables.
ExE cannot export its witness into A, p or the original body. A finite G can
make a valid generalization unavailable; allocate fresh IDs in the request or
report unsupported evidence rather than repair the proof. This is a soundness
interface, with no completeness claim.

For Subst, `fol_substitution(S,G,G,0,D,R)` checks every declared image, including
unused ones. A is the exact image set: each C member has an image in A and
every A member comes from C. Collisions may collapse equal premises; deletion
of other premises is forbidden. The rule changes the **whole sequent**. From
the local assumption P(x), replacing only the goal by P(c) is unsound. General
substitution is simultaneous, not cascading, and does not instantiate a local
free premise while retaining its original meaning. An explicitly universal
premise can instead be instantiated by AllE.

For EqReplace, b is a well-formed formula template at depth zero and each
single-ID substitution uses FOL-02; inserted terms are not traversed again.
Equality is FOL-03 carrier identity, not AST equality, a predicate supplied by
the ATP, unique names or a rewrite oracle. Refl plus replacement gives symmetry,
transitivity and function/predicate congruence as derived goals; their general
soundness depends on the semantic substitution/congruence lemmas.

## Reference interface and consumption

The checker contract takes frozen Q and candidate evidence, with no search.
Normal mathematical outcomes are `Checked(Q,route,basis)`, `Rejected(reason)`
or `Unsupported(feature)`. Runtime/transport observations such as missing
dependencies/runtime, timeout, unknown, cancellation, resource exhaustion and
malformed/truncated output are distinct **non-successes**. `Rejected` is not a
semantic countermodel; Unsupported or a failed search is not unprovability.
See [Checker implementation and execution](../../README.md#proofs-and-evidence). SAT-only success is scoped to
its exact CNF and cannot be relabeled Checked(Q) before every composition gate.

Before consumption require independently justified immutable association of
the **whole** Q and complete evidence (including CNF/profile/auxiliary map),
exact request and returned bytes, frozen expected request, actual checker
revision/runtime/codec and its normal return/refinement. Echoing Q, matching a
hash, origin stamp, row basis or caller-supplied `authenticated` flag is
insufficient. A changed premise, guard, event, target, assignment identity,
encoding, certificate or dependency forbids reuse. Retention is optional for a
current invocation; later independent replay requires the evidence plus
justified exact inputs or their checked regeneration.

Keep the [Issue #20 layers](../../tests/corpus/layers.md) separate:

1. L checks mathematical replay/RUP rules under stated formula hypotheses.
2. A establishes independently admissible premises, identities, origins,
   complete bundles/coverage, stage support and acyclic prerequisites.
3. I may consume a request-bound evidence result for an exact bridge only
   after A and all #19 gates. Bridge rejection/unknown/unsupported/timeout
   gives **no bridge credit**; a separate supported structural rule may still
   validate the whole comparison. A bridge success also cannot repair A or
   missing coverage. TR-05/v1 excludes evidence replay from its structural rules.

This assurance track does not become a dependency of structural #19. Proof
search, ATP reconstruction, premise selection, SAT solving and DRAT/FRAT/LRAT
conversion stay external and untrusted. Full RAT, theory/SMT rules, Skolemization,
implicit existential witnesses and production log replay are unsupported here.

## Evidence alternatives

| Route | Independently checked material | Remaining boundary / tradeoff |
| --- | --- | --- |
| Direct FOL replay | Every explicit sequent, parent index, discharge, substitution and eigenvariable/equality condition | Transparent local steps; may require substantial external reconstruction and larger evidence. No proof search or clausifier in the checker. |
| FOL refutation replay | The same calculus ending `A+Not(p) |- False` | Classical contradiction discharges exactly the negated goal. No arbitrary new refutation assumptions. |
| Propositional refutation | Justified finite FOL instances/equality, exact atom/auxiliary map and encoding, then ordered-hint RUP | RUP alone is small and concerns C0 only. Quantifier instantiation is incomplete; SAT proof coverage and certificate conversion are external obligations, with no speed/size guarantee. |
| General ATP clausification/refutation logs | Would need independently checked normalization, quantifier transformations, fresh symbols, Skolem dependencies, definitional extensions and each clausal inference | Unsupported initially. A Skolemized theory need not be equivalent in the original signature: a countermodel must extend to a model of the refutation input. Neither a log nor an equisatisfiability assertion discharges that target. |

The selected SAT direction uses the existing formula/instance-to-propositional
boundary instead of widening replay to every ATP/SMT certificate family.
Untrusted producers may reconstruct supported evidence, but a conversion
failure or unsupported step supplies no checked result. This comparison is a
design choice, not a benchmark or observed certificate-coverage claim.

## Soundness targets and status

`EvidenceReplaySound` targets

    ev_derives(S,G,A,p,J,K,k) implies fol_consequence(S,G,A,p).

This quantifies over every FOL-03 nonempty interpretation and one shared
assignment satisfying A. An informal induction on row index uses propositional
truth clauses, eigenvariable assignment variation, capture-avoiding semantic
substitution and equality identity. Subst uses the pulled-back assignment for
**all** earlier premises. ExE varies only its fresh witness assignment. Context
extension/restriction and opening lemmas are needed; guards are not proofs.

`EvidenceRefutationSound` specializes replay to `A+Not(p) |- False` and concludes
`A |= p` using classical semantics. Ordered RUP and its FOL composition have
separate targets in [sat-evidence.md](sat-evidence.md).
Checker refinement, termination, decoder correctness, input authentication,
source-to-FOL correspondence and production-kernel assurance remain #25/#26
and the existing owning issues. No ATP/differential result proves these targets.

[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[atp]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/21.source_code_annotation_and_atp.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[parens]: https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md
[perf]: https://github.com/aabaa/mizar-evo/blob/f1aaa67e41e720f82bd3c0f74f05e32be1cba87c/doc/design/task_contracts/en/PERF-D07.md
