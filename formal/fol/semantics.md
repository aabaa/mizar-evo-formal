# First-order model theory: FOL-03/v1

[Issue #6](https://github.com/aabaa/mizar-evo-formal/issues/6) extends [FOL-01/v1](README.md) and [FOL-02/v1](binding.md) with independent model semantics for INIT-02/v1 F0. [semantics.miz](semantics.miz) contains nonrecursive mathematical definitions, [semantics_examples.miz](semantics_examples.miz) contains 54 open expectations, and [semantics_lemmas.miz](semantics_lemmas.miz) contains 12 open theorem targets. All are **drafted only**. None has been mechanically accepted, evaluated or proved. Actual syntax checks and blockers appear in the [self-review and audit handoff](semantics-review.md).

## Authority and assumptions

Language/tool pin: [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md), unchanged. The mathematical interface below is original, set-coded, classical first-order semantics; it is not upstream elaborated syntax or a source parser. The authoring forms follow [A.5/A.9/A.10/A.12–A.14][grammar], [§5.2][structures], [§9.1][predicates], [§10.3][functors], [§12.3][modules], [§13.3–13.4][terms], [Chapter 14][formulas] and [§16.1][proofs]. As in #3–#5, ordinary parenthesized predicate applications retain the separately owner-approved, pending [PRED-ARG-PARENS direction][parens]. That direction is absent from the unchanged pin; authored-source acceptance remains blocked. No new grammar is asserted, and no recursive definition is introduced against §10.3.3.

The intended mathematical background is classical extensional set theory sufficient for pairing, finite ordinals/sequences and induction, separation and formation of function spaces and finite families of tables. #4's coding/formation lemmas and #5's binding/lifting lemmas remain open dependencies. These are explicit background requirements, not new installed axioms, proved library facts, or an assertion of consistency. Canonical upstream core artifacts and the `object`/`set` interface remain [O2](../../docs/parser-boundary.md#owner-handoff). All carrier elements in this interface are sets; this is a representation choice for set-coded structures, not a resolution of O2 or a claim that upstream structures are subtypes of `set`.

The definitions quantify over candidate set-sized interpretations; **they do not assert that a particular source foundation has a model, is consistent, or is faithfully represented by the metatheory**. No membership predicate, set-theory axioms, universe or default source core is automatically part of a signature. A later explicitly supplied theory may select those. Even a concrete two-element FOL example below is not a model of that theory. No claim about proper-class models, completeness, compactness or metatheoretic consistency is included.

## Domains and interpretations

A signature is exactly #4's finite `FolSignature`, including its distinct symbol identities and total arity graphs. `FolInterpretation` has three set fields: `domain`, `function_values` and `predicate_values`. `fol_interpretation(S,M)` requires:

- `D = M.domain` has only set members and is nonempty. It may be infinite.
- `M.function_values` is an exact-domain graph on `S.functions`. For each symbol of arity `n`, its value is a total, single-valued graph `D^n → D` (`fol_function_table`). Every table entry has the correct argument tuple and a result in `D`; there are no extra entries.
- `M.predicate_values` is an exact-domain graph on `S.predicates`. For each symbol of arity `n`, its value is an arbitrary subset of `D^n` (`fol_predicate_extension`). Membership means true; absence means false.

Here `D^n` is mathematical notation for `fol_tuple(D,n,a)`: an exact sequence of length `n`, all of whose values lie in `D`. No exponentiation or product syntax is added to Mizar-evo. At arity zero there is exactly one argument tuple, the empty sequence. A constant's table has exactly one entry; a nullary predicate's extension is either empty or contains that empty tuple. Empty signatures are permitted; empty domains are rejected even for them.

Functions are total in FOL. A source partial or conditionally usable functor needs explicit guarded axioms and coverage obligations as described below. It is not modeled here by a failed lookup, a hidden default or an extra undefined carrier value. An interpretation has no independently configurable equality relation.

## Assignments and binding stacks

`fol_assignment(D,G,g)` is an exact graph `g:G→D`, with #4's finite natural free-ID context `G`. Missing, extra, conflicting or out-of-domain values are invalid. The empty context has the empty assignment. Different contexts require separate assignments or an explicitly justified restriction/extension; an unused context ID is still assigned.

An environment (`fol_environment`) consists of that free assignment and a stack `b` in `D^d` for ambient depth `d`. `Bound(0)` selects the nearest entry. `fol_push(D,d,b,v,c)` has `c(0)=v` and `c(k+1)=b(k)` for each old index. It prepends the new binder; it never appends at the distant end. `Free(0)` continues to read `g(0)` independently of `b(0)`. Only quantifiers push; terms have no binders. At depth zero the stack is empty. A dangling index or wrong stack length makes the public semantic judgement invalid.

## Independent evaluation and satisfaction rules

The notation in this section is mathematical, not authoring-language syntax. Write `⟦t⟧(g,b)` for the value of a well-formed term and `M,g,b ⊨ p` for a well-formed formula. All judgements use a valid interpretation, an admissible context, exact depth and environment.

| AST | Intended value or truth condition |
| --- | --- |
| `Free(a)` | `g(a)` |
| `Bound(k)` | `b(k)` |
| `App(f,[t₀,…,tₙ₋₁])` | `fᴹ([⟦t₀⟧,…,⟦tₙ₋₁⟧])`, in the same argument order |
| `Atom(p,[t₀,…,tₙ₋₁])` | the evaluated argument tuple belongs to `pᴹ` |
| `Eq(t,u)` | `⟦t⟧ = ⟦u⟧` as carrier elements |
| `False` | false |
| `Not(p)` | `p` is false |
| `And(p,q)` | both true |
| `Or(p,q)` | at least one true |
| `Imp(p,q)` | `p` false or `q` true |
| `Iff(p,q)` | the same truth value |
| `All(p)` | for every `v∈D`, `M,g,push(v,b) ⊨ p` |
| `Ex(p)` | for some `v∈D`, `M,g,push(v,b) ⊨ p` |

Equality is logical identity, independent of the signature. Distinct term trees or function identities can denote the same element; no unique-names, free-algebra, extensionality-of-all-functions or injectivity axiom is assumed. Reflexivity, symmetry, transitivity and congruence for the interpreted total functions and predicates are semantic proof obligations. A later evidence calculus (#7) must prove its equality rules sound against this identity semantics; no evidence rule is installed here. The source equality/inequality encodings are motivated by [§14.5.2/14.7.1][formulas], with source correspondence still open.

### Nonrecursive table witnesses

The implementation uses #4's **unchanged finite syntax derivation** `E` and a parallel sequence `H` of semantic tables, one per row. For a term row at depth `e`, the table is a total graph from **all** valid `(g,b)` at that depth to `D`. For a formula row, it is the set of **all** such environments making that formula true. False is absence from that set, not an unknown or an unevaluated branch. The set may be empty. A formula's truth codes are `fol_zero` and `fol_one`, distinct from the row's sort code; term values are arbitrary elements of `D` and may themselves equal those sets.

`fol_semantic_prior` reads a child table only at an index strictly earlier than the current syntax row, with the exact sort, depth and AST. `fol_semantic_args` preserves tuple length and position. `fol_semantic_step` requires the table shape, the term value clause at every environment, or the formula truth **biconditional** at every environment. Falsum has no true clause. Negation reads child truth code zero. Both binary child rows are required by the syntax derivation even if a truth clause short-circuits. Quantifiers read their earlier body row at depth `e+1` for each pushed environment, without changing `g`.

`fol_semantic_trace` requires the full valid syntax derivation and a table at every row. A missing child row, self-supporting syntax row, missing table or forged truth set cannot bypass those guards. Repeated nodes and unused earlier valid rows are allowed, as in #4. Independence from the chosen derivation and equality of duplicate-row meanings require proof; the relational definition does not silently assume them.

Only the **number of syntax rows** is finite. The tables may be infinite when `D` is infinite. A universal formula is not witnessed by a finite enumeration of domain elements or a finite list of successful instances. Set formation and finite induction should construct the tables over all environments; `ModelTraceExists` and `ModelValueExistsUnique` explicitly leave that argument open. Conversely, induction over rows should recover the independent Tarski equations above. This is an informal justification, not checked recursion, termination or semantic adequacy.

`fol_semantic_value` selects the final row's term value or formula truth code. `fol_eval` specializes it to terms; `fol_satisfies` specializes it to formula code one. Invalid inputs have no public semantic value. In particular, **negating `fol_satisfies` is not an invalid-input diagnostic or automatically semantic falsity**: only on well-formed input with valid model/environment, once totality and uniqueness are proved, does it correspond to truth code zero. The examples label invalid candidates separately from valid false formulas.

## Theories, consequence and satisfiability

`fol_theory(S,G,T)` requires every member of the set `T` to be a formula well formed at **depth zero** over the common context `G`. The theory may be infinite; the signature and each individual formula are finite. Malformed members are rejected, rather than filtered out. An ambient fragment cannot be used as a premise without first closing its ambient binders explicitly.

`fol_satisfies_theory(S,M,G,g,T)` means the interpretation and assignment are valid, `T` is a theory, and every premise is satisfied at that **same assignment** and the empty stack. `fol_consequence(S,G,T,p)` requires valid premises and conclusion, then quantifies over every interpretation `M` and assignment `g`:

> If `M,g` satisfies every premise of `T`, then `M,g` satisfies `p`.

This is **local consequence for open formulas**. It does not separately universally close each open premise. In the two-element example, `{Free(0)=c}` does not entail `All(Bound(0)=c)`: setting `g(0)=cᴹ` satisfies the premise but the other carrier element falsifies the conclusion. The global convention requiring each premise true under every assignment would differ; it is not used by this interface.

`fol_valid` uses empty premises. `fol_satisfiable` asserts existence of an interpretation and assignment satisfying the theory. `fol_models(S,M,T)` specializes theory satisfaction to sentences (empty context and assignment); `fol_sentence_consequence` specializes local consequence to sentences. No set of *all* interpretations is constructed: consequence uses first-order quantification over structure records. These predicates express semantics, not proof derivability, ATP search or an evidence-checker acceptance status.

If no interpretation/assignment satisfies the premises, every well-formed conclusion follows vacuously. `ModelUnsatisfiableConsequence` targets the equivalence between unsatisfiability and consequence of falsum; its proof is open. In particular, writing `B ⊨ p` for an explicitly selected foundation theory `B` does not prove `B` satisfiable or consistent. Conditional soundness statements can be drafted without proving that existence claim. No completeness theorem is used to infer a syntactic consistency result from these drafts.

## Substitution lemma target

Use #5's admissibility contract `fol_substitution(S,G,J,d,A,R)` and simultaneous capture-avoiding operation `fol_subst`. Given target assignment `g:J→D` and root ambient stack `b:D^d`, `fol_assignment_subst` defines the pulled-back source assignment `h:G→D` by:

- `h(a)=⟦R(a)⟧(g,b)` for `a∈G∩A`;
- `h(a)=g(a)` for `a∈G\A`.

Every image in the declared substitution domain is well formed over `J` at depth `d`, including unused images. Admissibility ensures untouched source IDs are available in `J`. The images are evaluated **once using the target assignment**, with no cascading along `R`. Existence and uniqueness of `h` are open, separate from its graph guards.

The paired targets `ModelTermSubstitution` and `ModelFormulaSubstitution` say, for an admissible substitution output `u` of term `t`, or `q` of formula `p`:

```text
⟦u⟧(g,b) = ⟦t⟧(h,b)
M,g,b ⊨ q  iff  M,h,b ⊨ p
```

The term target is stated relationally as equivalence for every candidate value; totality is a separate theorem. These targets cover **positive ambient depth**, not just closed replacement terms. Under `c` additional quantifiers, #5 shifts replacement ambient indices by `c` while leaving original bound indices unchanged. The central remaining argument is that evaluating the shifted image against the extended stack equals evaluating the original image against the root stack. Prove this lifting/stack lemma and push coherence before the quantifier step; do not assume it from an output well-formedness guard. `ModelOpening` additionally targets agreement between #5's binder opening and pushing the evaluated replacement term.

For example, at ambient depth one with `b(0)=1`, replacing free `z` by `Bound(0)` in `All(Eq(Free(z),Bound(0)))` yields `All(Eq(Bound(1),Bound(0)))`. Both formulas are false in the two-element interpretation when `h(z)=1`. The silently captured alternative `All(Eq(Bound(0),Bound(0)))` is true. `ModelSubstitutionAmbient` and `ModelCaptureChangesTruth` are open expectations of those readings, not executed results or proofs of the general lemma.

## Intended source types and guards

The source relationship is **intended and conditional**, following [§3.1/3.7][types], [§9.9][predicates], [§10.12][functors] and [§14.2.3/14.7][formulas]. It is not a translation implementation or a source-to-FOL theorem. The following are mathematical encoding schemata, not additional source grammar:

| Source construct described by the pin | Intended FOL relationship |
| --- | --- |
| Type/mode `T`, possibly parameterized | an explicitly resolved predicate `is_T(x,parameters)` |
| Adjective chain | conjunction of the radix/type guard and appropriate attribute predicates; `non` negates its attribute |
| Typed universal `for x being T holds P(x)` | `∀x. (is_T(x) → P(x))` |
| Restricted universal with condition `Q` | `∀x. ((is_T(x) ∧ Q(x)) → P(x))` |
| Typed existential `ex x being T st P(x)` | `∃x. (is_T(x) ∧ P(x))` |
| Typed parameters, result constraints and `assume` on a functor | explicit antecedent guards and guarded result/defining axioms; coverage where required |

The untyped FOL domain being nonempty **does not make each type predicate inhabited**. An empty type extension makes the corresponding guarded universal true and guarded existential false. Inhabitation or witness requirements must come from explicit source rules and checked obligations, not be inferred from this FOL convention. Total FOL functions may have unspecified behavior outside guards; this does not license source applications outside their statically admissible domain, nor resolve the choice of a total extension. Any required existence, uniqueness, coverage or conservative-extension argument remains an obligation.

Even S0's `object` guard cannot be erased unless an explicit core interpretation and a correspondence result justify that it holds throughout the selected carrier. Membership, set axioms, structure reducts, type widening, overload resolution, reflected syntax and schema instantiation are not inferred from the encoding table. The source's statically admissible type/attribute assertions (§14.2.3) must be checked before generating guarded atoms. Resolved source identities, parameters, guard scope and provenance must be supplied by later source-translation work (#9/#11/#12/#14), with syntax-only parser fidelity remaining separate (#15/#18).

Owner handoff: [O2 and L2/L3/L4](semantics-review.md#owner-findings-and-unresolved-obligations) remain unresolved. No new upstream semantic discrepancy was found or silently patched. Ambiguous core semantics or an unsupported source construct must be routed to **aabaa, language/processor owner**, with a pin and minimal example, before extending source claims; this draft does not pick an answer for those gaps.

## Examples and proof obligations

The 54 open expectations include interpretation/function/predicate/assignment/stack invalid inputs, ordered tuple evaluation, equality of distinct term trees, nullary symbols, falsum and every connective, nested alternating quantifiers, empty guards, local consequence versus universal closure, satisfiability/vacuity, ambient capture avoidance, simultaneous assignment pullback and explicit valid/forged table traces. All mathematical expectations remain open; parser controls are separate.

The 12 open theorem statements cover push existence/uniqueness, table construction, total unique evaluation/truth, FV agreement, assignment pullback, term/formula substitution, opening, both quantifier equations, consequence laws and unsatisfiability. Further obligations include constructor/tag/ordinal facts from #4, #5's transformation totality/uniqueness, derivation-independence and agreement with **every** independent evaluation/truth clause, lifting against extended stacks, equality congruence, context restriction/extension and sentence assignment independence. Source correspondence, foundation conservativity/relative consistency, evidence soundness and executable Tracer refinement are separate future work. No open statement is imported into the definition module as a proved fact. Runtime availability is unnecessary for drafting these targets and supplies no proof of them.

[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[modules]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md
[terms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[parens]: https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md
