# FolInterpretation values on model paths

**Isolated FOL-03/v1 and SRC-06/v1 comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).**
One local definitions check passed. **Typed equality reflection remains
blocked.** No linked consumer or theorem was submitted. The fixed
[#350 tree](https://github.com/aabaa/mizar-evo-formal/tree/fd43b57bd2edc065faa20dad4195af9913a0a914)
and [#352 inventory](../../../formal/source/structure-set.md) remain intact.

[interpretation_path.miz](interpretation_path.miz) is a candidate module
at `formal/fol/interpretation_path.miz` in a scratch tree. It imports the
[original owner](../../../formal/fol/semantics.miz#L33-L52) and leaves its
constructor and validity predicate alone. [consumers.patch](consumers.patch)
records the exact **blocked** substitutions against #350. Keep it out of
Formal. [Evidence](evidence.txt) gives the inputs, commands, exits, raw
results and SHA-256 hashes.

## Representation and limits of equality

Write P for [fol_pair](../../../formal/fol/syntax.miz#L8-L27), 0 for ∅ and
1 for {0}. Assign tag P(1,1) to `formal/fol/semantics.miz#local:3:FolInterpretation`
with its declared three fields. In mathematical notation the code is

    E(M) = P(P(1,1), P(M.domain, P(M.function_values, P(M.predicate_values,0))))

This tag differs from every P(0,k) by the first coordinate, since 0 ∈ 1
and 0 ∉ 0. By the second coordinate it differs from P(1,k) for k ≠ 1.
Together these comparisons allow seven distinct tags using two rows
of four, with one unused. Actual agreement across owners remains open.
No extension or request layout is assumed. A tag cannot authenticate a set.

**Hand argument.** Under the [pinned type guards][types] and [Structure
rules §§5.5, 5.7–8][structures], each selector on the same typed M returns
a set. Thus repeated pairing gives a unique set for every M, including
invalid models and infinite tables. The predicate `fol_interpretation_code`
is the graph of this operation. Typed equality implies code equality by
congruence. Conversely, apply [pair injectivity](../../../formal/foundation/collection_lemmas.miz#L130-L146)
to the outer pair and then to each of the three tails. This recovers
exactly the three field equalities. They also suffice by congruence.

The image consists precisely of spines with this tag, three set entries
and terminal 0. Given such entries D,F,Q, construct
`FolInterpretation(domain: D, function_values: F, predicate_values: Q)`.
Its projections give D,F,Q, so encoding it returns the supplied code.
Any two decode witnesses have the same constructor arguments by the
preceding calculation and hence are equal. A wrong tag or nonempty
terminator cannot match. A short or long spine would equate 0 to a pair
containing a singleton. Swapping unequal tables gives another code.

Decoding E(M) recovers the aggregate of M's fields. For a constructor
value this returns M. **The original binders only give membership in the
Structure type.** §5.8.5 gives extensionality on exact instances. Under
§5.8.3 a descendant with a fourth field could have two values differing
only there. Both satisfy the parent guard and share E. Even model validity
only inspects the three fields. Absence of a declared descendant in #350
does not prove exactness. No exactness premise, choice of representative
on read, or replacement of `H = J` by code equality is justified.

**What does transfer.** For equal codes and fixed S, substituting the
three field equalities leaves every clause of `fol_interpretation(S,M)`
unchanged, including both exact graph domains and all arity tests.
With G, g and the stack fixed, the assignment and environment guards use
the same domain. In the [value and truth clauses](../../../formal/fol/semantics.miz#L122-L230)
the tables, tuples, pushes and quantifier ranges agree. The same derivation
and semantic table witnesses therefore work in both directions for
evaluation, satisfaction and theory satisfaction. This argument needs
no uniqueness of traces. The [reduct](../../../formal/source/definitions.miz#L274-L284)
likewise uses only validity, domain equality and old symbol tables.
Preserving an old reduct allows new tables, so it cannot imply equal
codes. Conversely, a code with empty domain decodes but fails validity
even for the empty signature.

## Storage and lookup by hand

The [original path](../../../formal/source/staged_origins.miz#L193-L221)
is a quantified set witness. Its positive zero and step clauses specify
the stored rows. There is no separate executable model-path writer.
The candidate also provides a construction relation for that witness.

* Start from the empty graph of length 0. For a sequence R of length n
  and model M, form T = R ∪ {P(n,E(M))}. The new key lies outside n.
  Pair injectivity separates it from every old key. Thus T has exactly
  the successor domain, the unique new value E(M), and precisely the old
  rows elsewhere. This is [lib_append](../../../formal/foundation/collections.miz#L47-L55).
  Conversely its old-key biconditional, new row, functionality and no-junk
  clause force exactly T. The construction is separate from the consumer
  hypotheses. It establishes no existence of a next model.
* For **any** R, `fol_interpretation_at(R,i,M)` iff P(i,E(M)) ∈ R,
  by the unique code and [FolValueDef](../../../formal/fol/syntax.miz#L213-L229).
  Thus at the appended key a read with H succeeds iff all three fields
  agree with M. Old reads are unchanged. Distinct keys can store the same
  code. Two different codes at one key violate functionality. A missing
  key and a present undecodable value both fail a typed read but differ
  in raw membership. Never drop malformed rows before checking the graph.
* For event count n, the path graph has domain n ∪ {n}. Every positive
  read lies there by [PlanGraphLookup and PlanBoundaryDomain](../../../formal/foundation/collection_lemmas.miz#L156-L214).
  Zero is covered even for n = 0. Every i ∈ n has an H witness, and for
  nonzero n take the greatest b in n by [FolNaturalDef](../../../formal/fol/syntax.miz#L192-L211)
  applied to n itself. Transitivity and maximality give n = b ∪ {b}.
  The successor j supplied at b is therefore n. Its J covers
  the terminal key. Hence every stored value is a code by functionality.
  This uses the positive clauses of the whole path. The universal
  `tr_path_claims` alone has no graph or coverage premise. A missing or
  malformed row can make its antecedent false. Do not infer coverage there.

For example, the [STG1 witness](../../../formal/soundness-stg1.md#L93-L111)
would append E(M0) three times, E(M1) twice and E(M2) twice, in that order.
The [empty ledger and three-event prefix](../../../formal/soundness-stg1.md#L148-L192)
retain one and four rows respectively. Keys 1 and 4 respectively are
outside. These are readings of the hand examples only.

## Exact scope and stops

The #350 word search covers 128 lines in 26 Mizar files, including one
comment, one declaration, 112 binder lines, five result heads and nine
constructor lines. Following the five named results and `invalid_model`
adds uses including `translation_examples`. Evaluation, satisfaction,
reduct, source meaning, Algorithm and evidence predicates retain typed
arguments and set projections. The semantic trace maps indices to tables,
never to whole models. SAT occurrence paths are unrelated.

| Fixed source | Candidate occurrences and unresolved dependencies |
| --- | --- |
| [staged_origins 200, 204 twice](../../../formal/source/staged_origins.miz#L193-L209) | Store M at 0, H at i and J at j with the same code relation. Stop at signature lookup (59) and both extension tests (205–206). Failed decoding cannot justify no edge. Preserve typed H = J, exact reduct, old introduction and successor satisfaction. |
| [staged_origins 217](../../../formal/source/staged_origins.miz#L211-L221), [translation_lemmas 136, 178](../../../formal/source/translation_lemmas.miz#L129-L180) | Match the quantified M under its actual signature. Keep the same context, assignment, interpretation, sentence and source guards. Signature storage remains unresolved. |
| [soundness_lemmas 33, 45, 49, 100, 113](../../../formal/soundness_lemmas.miz#L22-L118) | Beyond #352's 17 modules. Keep H at i and earlier V at j, including the repeated proof assumption. These rely on the path, staged reference and signature. Background construction also reads extensions. |

The [existential and universal path target](../../../formal/source/translation_lemmas.miz#L115-L127)
and [stage composition](../../../formal/soundness_lemmas.miz#L57-L89) additionally
depend on request authentication, extension coverage and static receipts.
Neither is changed or used as a premise. All consumers remain stopped.

## Comparison versus acceptance

The [specification pin](../../../docs/upstream-spec.md) stays unchanged.
The source follows [typed predicates][predicates], [imports][imports] and
the [existing L2 parenthesized-call convention](../../../formal/fol/semantics.md#authority-and-assumptions).
The [comparison checker][checker] permits Structure parameters on predicates
and refuses them on functors. The [definitions route][driver] checked a
single import-free input with 13 original declarations and the four new
predicate bodies. Local copies do not establish linked owner identity.

| New input on b909a5f | Exit | Observation |
| --- | ---: | --- |
| First package | 1 | Hyphenated package ID rejected before source checking |
| Underscore package ID, identical Mizar bytes | 0 | Local definitions succeeded |
| Append M directly in the set slot instead of c | 1 | `checker.operand-type` |

The byte checks matched six #352 spans and five additional occurrences.
Only three imports and eleven call heads differ in the scratch consumers.
No old input or proof replay, theorem check, linked acceptance, Formal
adoption, semantic execution, R generation or P ⇒ R validation.

[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#37-logic-encoding-details
[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[imports]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md#123-import-statements
[checker]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3776-L3783
[driver]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-driver/src/bin/cargo-mizar.rs#L1466-L1630
