# Independent evidence checker: ASSURE-03/v1

Issue [#25](https://github.com/aabaa/mizar-evo-formal/issues/25) specifies
independent evidence checking in pure Mizar-evo Algorithms against the
reviewed [FOL-04/v1](../formal/fol/evidence.md) relations. See the
[README progress record](../README.md#proofs-and-evidence) for implementation,
syntax checks, execution and proof status. The [self-review](review.md)
records the commands, observations and contract corrections for #25.

## Authority and entry points

Language/tool pin is unchanged:
[`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../docs/upstream-spec.md).
Authoring uses pinned [Chapter 20][alg], especially collection loops,
partial recursion, contracts and resource failures, and [Appendix A][grammar].
Ordinary predicate parentheses retain the owner-approved
[PRED-ARG-PARENS exception][parens]. No new grammar or computation primitive
is introduced. [§21.7.1/21.7.5][atp] supplies the explicit FOL evidence,
instantiation, equality and polarity boundary; the independent SAT direction
is separately pinned [PERF-D07][perf], not a language repin or a production
implementation claim.

| File / entry | Draft behavior |
| --- | --- |
| [rup.miz](rup.miz), `ec_ordered`, `ec_rup` | Ordered-hint RUP first: derive U, active maps/high and baseline E/Z from exact C0 and decoded add/delete records. No solver search. |
| [replay.miz](replay.miz), `ec_rule`, `ec_replay` | Explicit dispatch for all 24 FOL-04 rules, all-row formation, exact contexts/earlier indices/final sequent. |
| [encoding.miz](encoding.miz), `ec_encoding` | Independently reconstruct the sole FullTruthTableTseitin/v1 profile and compare exact atom/occurrence auxiliary maps, V and ordered C0. |
| [check.miz](check.miz), `ec_sat`, `ec_check` | Replay every F member from exact Delta, check encoding and RUP, compare all supplied baseline witnesses; bind full expected request and return full payload/witness. |
| [formal encoding](../formal/fol/encoding.miz), [composition targets](../formal/fol/sat_evidence_lemmas.miz), [logical result target](lemmas.miz) | Nonrecursive mathematical six-gate definitions and their proof obligations, separate from Algorithm normal-return refinement. |
| [regressions](../tests/evidence/README.md) | Test entry Algorithms covering valid, incorrect, malformed, wrong-context and resource-bound examples. |

Shared [tracer/values.miz](../tracer/values.miz) supplies only independent
set/graph projections, union, difference, size and successor. No #19 checker,
production Kernel, host semantics, parser, ATP or SAT solver is imported.
Foundation/executable bindings for those helpers and the formation/FV/open/
substitution predicates are L4 requirements. They are mathematical
specifications, not certified native decision primitives. Their finite
computations and resource costs must be implemented/refined before execution.

## Requests, payloads and result consumption

`EcRequest` contains the entire independent signature, allocated free-ID
context G, explicit premise set A, goal p, complete origin value, evidence
profile and route. Profile zero selects exactly FOL-04/v1; routes zero/one/two
select Replay, RefutationReplay and SatRefutation. These are internal set-coded
profile constants, not strings accepted from an arbitrary solver.

`expected` is frozen independently by the consumer, not obtained by echoing
candidate metadata. `origin` must retain the complete consumer target, source/
VC/bridge identity, assignment and lexical context, premise/guard occurrences
and multiplicity, stage, background, prerequisites and all dependency/spec/
producer revisions of FOL-04. The pure checker compares this entire value.
Equality does not authenticate its contents or make any premise admissible.

Replay payload is `(J,(K,k))`. `EcSatPayload` has exactly the reviewed ten
components `(F,D,atom_map,aux_map,encoding,V,C0,E,Z,k)`, exposed as named fields.
D has exactly F's domain. Each value is `(J_i,(K_i,k_i))` and must replay
`Delta |- F[i]`, including **every equality schema instance**. There is no
schema-name, alleged-proof or semantic-success bypass. EqRefl/EqReplace and
ordinary replay provide the existing basis; compact specialized equality
rules are not selected.

`ec_sat` strips U from E into temporary add records, recomputes U/E/Z from
exact C0, and compares the entire supplied `(E,(Z,k))`. The compact internal
record constructor is `ec_add(id,C,H)`; it is not a new external certificate
profile. Deletions use `rup_delete(D)`. `ec_rup` by itself establishes only a
candidate RUP witness for its exact CNF, without FOL or origin credit.

On normal logical success `ec_check` returns
`lib_ok((Q,(entire_payload,witness)))`. The `ensures` clauses specify
**normal-return refinement targets**, not assumed truth flags or promoted
mathematical functions. `ec_logical` defines the separate mathematical result
relation. Error is `lib_err((kind,detail))`: kinds 0 incorrect/malformed,
1 unsupported, 2 structural resource bound, 3 wrong expected request. No error
is a countermodel, a proof, or a source/bundle acceptance result.

The [success-contract review](contracts.md) records the owner F1/F2 corrections:
every Ok witness is covered, encoding work fields are bound to the checked
inputs, and recursive encoding has a limited shape/leaf-frame contract.
Exact subtree/state extension requires a separate refinement argument
under the hypotheses recorded for #25. Tag/projection and record/set representation obligations,
all eight routines' call-site assumptions and hand-reasoned controls are
explicit there.

The consumer must additionally associate the entire immutable request and
payload with the **actual returned bytes**, invocation, checker revision,
producer/parser/dependency revisions where relevant, runtime and codec.
An echoed request, hash, witness or prior result is insufficient. The consumer
must independently authenticate the association. See the README for
[invocation authentication, execution and proof status](../README.md#proofs-and-evidence)
and [#18 runtime and codec availability](../README.md#transport-parsing-and-tests).

At activation, a lossless decoder must reject duplicate
serialized keys/literals, malformed/truncated records, unknown fields,
noncanonical/overflowing IDs and all suffixes before a value can be consumed.
Set graphs alone cannot detect duplicate serialized entries. The FOL-04
[bounded byte profile](../formal/fol/sat-evidence.md#bounded-byte-profile-for-future-integration)
specifies requirements for a future decoder and codec. Without runtime,
decoding and authentication, **no evidence result can be used**.

## Exact encoding and RUP refinement

The [mathematical encoding](../formal/fol/encoding.miz) makes the former prose
contract explicit. A finite occurrence graph O has exactly F's roots and
children, parent closure and natural-length paths; only quantifier-free FOL
nodes are allowed. A strict descendant/left-before-right/F-index postorder
fixes all occurrences. The atom graph is an exact bijection onto 1..a;
auxiliaries are an exact order-preserving bijection on the nonatom occurrences
onto a+1..n, with V exactly 1..n. Equal subtrees have distinct occurrence keys.

For each nonatom occurrence, coordinates are `(z,child)` or `(z,left,right)`;
False uses z alone. `sat_boolean` fixes the connective truth table.
`sat_block` enumerates exactly its false equivalence rows in lexicographic
coordinate order. Row exclusion complements each Boolean bit, collapses
repeated literals and omits tautologies at encoding time only. Different rows
with equal resulting clauses remain different sequence entries. Boundary
witness B concatenates all blocks and each root unit in postorder, fixing C0
and every original clause ID. Atomic occurrences emit no defining clauses.
Unknown quantifiers, sharing/polarity profiles, Skolemization, preprocessing,
RAT, extension variables and alternative production encodings receive no
credit. Real production encodings need a separately reviewed preservation/
correspondence profile; a reference CNF cannot replace their actual solver C0.

RUP starts high=m with IDs 1..m. For every addition a fresh T negates exactly C;
only active hints are visited in supplied order, a satisfied hint refuses,
nonfinal hints must be units, and exactly the last hint conflicts. Add IDs
strictly increase high, including after deletion. Delete removes exactly a
nonempty subset of active IDs and leaves high fixed. All records and the
complete suffix check; only the last record adds empty. An initial empty
clause still needs its conflict hint. No supplied Z/U, cached result or solver
exit status can supply a missing transition.

This baseline materializes mathematical E/Z/U for audit/refinement. It does
not require the certificate or a future implementation to retain physical
whole-state copies. Compact maps/trails and shared proof contexts may replace
it only after extensional/normal-return refinement is proved. `limit` is a
conservative structural bound on sequence lengths, clause widths/IDs, variable
counts, traversal depth and generated clauses, **not a complete gas or memory
accounting implementation**. Mathematical IDs are arbitrary naturals. Machine
arithmetic, allocation, timeouts, stack/gas and lossless transport remain runtime/
codec obligations: failure, overflow, truncation, exception or incomplete normal
return must never be consumed as logical success. Retention is separate.

<a name="mathematical-composition-and-remaining-proofs"></a>

## Mathematical composition and proof dependencies

`sat_evidence` requires exact A/G/p formation, Delta=A+Not(p), replay for every
F member, exact encoding and `rup_refutes`. The additional targets are
SatEncodingDeterministic, SatInstancesPreserveTruth, SatEncodingModelExtension,
SatCountermodelToCnf, SatEvidenceSound and EcLogicalSound. All original nine
[FOL-04 targets](../formal/fol/evidence_lemmas.miz) and all 52 original
[case groups](../formal/fol/evidence-examples.md) retain their original scope.

The intended proof, **an informal argument only**, is:

1. Induct on each F replay graph, using the existing whole-sequent substitution,
   eigenvariable and equality lemmas. Any model/assignment of Delta satisfies
   every F member at that same assignment. Equality gets no additional trust.
2. Assign each atom ID its exact FOL truth value. Extend in occurrence
   postorder with the actual connective truth values. Every emitted clause
   excludes a row different from this assignment and so is true; omitted
   tautologies constrain nothing. True F roots satisfy their root units.
   This constructs a Boolean model of the **exact** C0, not just another CNF.
3. For ordered RUP, a model of the active database falsifying candidate C
   satisfies the initial negated-candidate trail. Each checked unit preserves
   agreement with that model; the final empty residual is impossible.
   Thus every addition is true in every active model. Deletion preserves the
   same model forwards, without claiming equivalence. Induction over every
   transition preserves any initial model through the final empty clause,
   contradicting its falsity. This is RupRefutationSound's exact-C0 route.
4. A countermodel of A |= p satisfies Delta by classical Not semantics.
   Steps 1–2 extend it to C0; step 3 excludes it. This establishes the intended
   consequence argument, conditional on the [foundational/FOL](../README.md#foundations-and-logic) and
   encoding lemmas. The Algorithms separately need normal-return refinement
   into these relations; contracts are not proofs of their own bodies.

External premise/guard/stage admissibility and complete bundle coverage remain
separate A/I gates. #23 reference sufficiency, [#56 refinement and Translation
Checker soundness](../docs/roadmap.md#assurance-and-composition) and #26
conditional composition retain all their existing assumptions. #19 gains
no bridge replay dependency or new rule. Independent
checker existence, ATP success or differential agreement proves no production
Rust Kernel property; actual evidence replay and its exact production
correspondence, or a separate Kernel soundness result, are still required.

The [#25 review](review.md#actual-commands-and-results) found no suitable
proof-producing SAT solver or converter on its PATH
(`cadical`, `varisat`, `drat-trim`, `lrat-check` absent). That review reported no genuine workload,
solver proof, generation/conversion/check/replay timing, coverage, allocations
or peak-memory measurement. Those measurements require executable
bindings/runtime/codec and genuine supported evidence. Synthetic fixture size
is not workload performance, and no performance threshold is introduced.

[alg]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[atp]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/21.source_code_annotation_and_atp.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[parens]: https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md
[perf]: https://github.com/aabaa/mizar-evo/blob/f1aaa67e41e720f82bd3c0f74f05e32be1cba87c/doc/design/task_contracts/en/PERF-D07.md
