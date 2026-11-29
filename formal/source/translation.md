# Source-to-FOL judgments and obligations: SRC-06/v1

Issue [#14](https://github.com/aabaa/mizar-evo-formal/issues/14), on the reviewed draft interfaces of #5/#6/#8/#9/#11/#12. Specification and syntax tool remain pinned to [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md). This is the independent reference semantics **R**. Production output is a separate, untrusted comparison input **P**.

**Drafted only.** The six authored `.miz` files reject at the unchanged syntax pin. Temporary prefix localization copies are syntax-clean with unchecked imports. No source typing, translation execution, accepted proof receipt or theorem proof is claimed. There are **38 open expectations** and **14 open theorem targets**; the staged sufficiency target below is also open. See the [self-review](translation-review.md) for actual commands and limits.

## Authority and fragment

| Rule | Pinned authority | Selected treatment |
| --- | --- | --- |
| Variables, scope and identity | [§4.6][variables], [§15.10][statements], SRC-02 | Unique resolved declaration occurrence; separate formula/proof binders; no inferred import |
| Terms and formulas | [§13.10][terms], [§§14.5.2, 14.7][formulas], A.13–A.14 | S0 variable terms, equality/inequality, falsum, connectives, explicit bare-object quantifiers and parentheses |
| Guards | [§3.7][types], §14.7.5 | Universal implication; existential conjunction; preserve the guard even for object |
| Declarative skeleton | [§§16.3.1–16.3.3, 16.4][proofs], §§15.11.1/4/5 | Leading universal/implication, conjunction-left and whole-goal `thus`; assertions retain the residual goal |
| Leaf premises | §16.5, §16.5.1 | Exactly explicit earlier local `by` references plus type context; omitted `by` supplies no proposition hints |
| Introduction and correctness | [§§17.3.4, 17.7–17.9][registrations], [§9.9][predicates], [§10.12][functors], [§7.9][modes], §16.6 | Unchanged SRC-03/SRC-04 goal constructors and support boundaries; distinguish static typing from optional coherence |
| Status/evidence | §§16.1/16.9/21.7, SRC-04 | Generation is pending; no open, assumed, conditional or externally attested item becomes an accepted ordinary theorem |

S0 syntax is unchanged. The selected end-to-end proof route covers direct closed claims and flat `let`/labeled `assume`/assertion/explicit `thus` proofs with the listed skeleton matches. Other S0-shaped skeleton strategies (for example an explicit contradiction strategy not matched by the leading-implication rule) require an explicit unsupported-strategy result; mismatch alone is not proof of invalid source semantics. Source errors, unsupported features, unresolved/ambiguous names, failed typing and unavailable inputs remain distinct as in TR-01. An unsupported node, recovered tree or missing core identity blocks generation before a successful bundle is reported.

Resolved SRC-03 registrations and SRC-04 fresh unary definitions/unparameterized modes have a separate conditional reference interface. They do **not** add definition/registration nodes to S0 or fabricate a source resolver. Source-to-record authentication remains an explicit input obligation for #16/#17. #13 extensions, conditional definitions, new attributes, redefinitions, dependent types, Algorithm source and nonlocal citations remain unsupported here.

## Input, binding and source meaning

[translation.miz](translation.miz) defines `tr_translation(I,E,R,S,V,G,T)`. `I` is the exact SRC-01 occurrence tree/bytes/environment; `E,R` satisfy the unchanged SRC-02 resolution judgment; `S,V` provide the explicit FOL signature and SRC-03 vocabulary alignment. Authentic core meanings, equality-as-identity, artifact/dependency revisions and visibility are external hypotheses, never inferred from a name or a nonempty byte string. E1 spelling sharing is already owner-decided; cases refused by the old SRC-02 cross-role gate remain blocked until #16 aligns it. No repin occurs.

`G` contains exactly all binder occurrence ordinals in this one unit. It is an allocation context, **not** a set of premises or permission to reference a future variable. A source variable resolving to `env_local_id(I.source_id,a)` translates to `fol_free(a)`. SRC-02 controls its lexical scope. Equal spellings with distinct occurrences remain distinct. `T` has exactly all term/formula occurrences as its domain, with no extra rows, missing constructors or substituted production ASTs. The source graph is child-before-parent; the translation clauses refer only to children.

| Source constructor | Translation |
| --- | --- |
| variable / parentheses | Resolved free occurrence ID / child translation |
| `=`, `<>` | FOL identity equality / its negation |
| `contradiction`, `not`, `&`, `or`, `implies`, parenthesized `iff` | Corresponding FOL constructor |
| `for a being object holds p` | `all(close_a(Object(a) → T(p)))` |
| `ex a being object st p` | `ex(close_a(Object(a) ∧ T(p)))` |

`tr_bind_list` folds right, keeping the first written single-variable segment outermost. `fol_close` is the capture-avoiding FOL-02 operation: nested locally bound indices survive, a matching free ID becomes the correct bound index, and external bound indices shift. There is no textual substitution. The bare-object guard is `typ_atom(V.object_symbol,t)`, semantically the full SRC-03 bare-radix guard; the latter's conjunction witness may include an initial true formula. Guard equivalence and FOL-02 correctness remain open prerequisites. No source type is erased by using an untyped FOL universe.

`tr_typed_term` records a variable term's **required** object guard. It is not proof that the guard holds. At a proof leaf, earlier `let` guards supply these facts; inside a quantified formula the enclosing connective supplies them. S0 has no partial applications or attributed declarations, so its remaining static side conditions are resolution, exact object/equality alignment and the justified core assumptions. Outside S0, a functor application requires the entire parameter guard, explicit declared assumptions, result typing, definedness and their exact prerequisites; a total FOL value outside the source domain never licenses a source call. Such source applications are not implemented by this draft.

[meaning.miz](meaning.miz) defines a separate source interpretation. Its tables assign source terms values and source formulas classical truth under assignments to declaration occurrences. Equality compares domain values; quantifiers vary the source binder assignment over values satisfying the object predicate. It uses no translated formula, production interpretation or FOL binder conversion. Its semantic tables may be infinite; existence requires the foundation/table-formation assumptions already open in FOL-03. `TrTermMeaningPreserved` and `TrFormulaMeaningPreserved` state equivalence with evaluation/satisfaction of `T`. These targets are not definitions of source truth by translation and are not proved.

## Proof contexts, sequents and complete bundles

[proof_obligations.miz](proof_obligations.miz) separates the residual goal from the leaf's admissible premises.

* `let` matches a leading guarded universal, using the proof binder's fresh occurrence ID; it adds its object guard to subsequent type contexts. Formula and proof binders need not have the same spelling or identity.
* A labeled `assume A: p` matches the leading implication antecedent. The residual becomes its consequent. `A` can be cited in later leaves; it is not added to global background or exported after the proof.
* An assertion leaves the residual unchanged and creates a pending obligation. Its label becomes conditionally usable only in later statements, carrying this leaf's ID and its transitive prerequisites.
* `thus p` creates the same kind of leaf and consumes either the whole residual or its left conjunct. The rest must still be discharged. A labeled `thus` uses the same later-citation discipline. At `end` the residual must be the separate `tr_done` control marker; an actual formula, even FOL true, is not a completed proof. An empty proof cannot silently discharge its target.

`tr_citations` retains exactly the cited local facts. Citation occurrence order/repetition remains in `I,R`; the logical premise set can deduplicate equal formulas without losing identity/provenance. For omitted `by`, this set and its direct claim dependencies are empty (§16.5). In particular, a preceding `assume` or assertion is not silently inserted as an automatic proof hint. Type guards for precisely the earlier proof `let`s are added by `tr_type_context`. S0 has no registration declarations; conditional registration context belongs to the separate staged interface below. General type-theoretic dependencies must be individually justified; there is no all-library-axioms default.

For allocation context `G`, exact premises `A` (including guards), and goal `p`, `tr_sequent` constructs:

```text
close_G((AND A) -> p)
```

The **whole implication** is closed with one shared free-variable assignment, ambient bound depth zero and an exact, duplicate-free enumeration of `G`. Do not separately close each premise and the goal. Enumeration order changes syntax but not meaning; no canonical AST equality is promised. Unused allocation IDs may be quantified vacuously; they introduce no premise. FOL well-formedness rejects dangling bound indices. `TrSequentClosureCorrect` states the local-assignment equivalence relative to a closed justified background `B`.

`tr_row(G,A,p,K,origin)` retains that complete sequent input, exact transitive prerequisite IDs and `origin=(source_id,node_ordinal,original_span)`. The enclosing request also retains `I`'s bytes, tokens, parser/adapter or hand origin, environment, specification and dependency revisions, resolution map and type/signature identity maps. These are part of provenance: an equal formula from a different request is not an interchangeable receipt. Generic row/origin carriers alone authenticate none of this data.

`tr_ledger` is a finite exact graph on natural event IDs. Each prerequisite exists, precedes its consumer and brings all its own prerequisites. No failed ID may be used. `tr_support` computes exactly the selected direct IDs plus their recorded transitive closure; it never deletes a dependency because the current formula happens to be a tautology. Unsupported/absent/future/circular evidence cannot be supplied as a usable key. For S0 the event ID is the original statement/item node ordinal; earlier steps precede later steps. Resolved extension requests must provide a source-ordered event numbering with distinct introduction phases; that numbering and exact declaration-site mapping require independent authentication, not sorting arbitrary supplied keys.

`tr_theorem` generates **all** assertion and `thus` rows in a matched proof, including unused assertions and omitted-justification leaves. An item with omitted justification gets one pending closed-target obligation. `tr_bundle` has exactly one chosen closed formula per row with the same exact key domain; dropping a side condition or replacing the bundle by its final leaf fails completeness. No theorem label is added to `B`. `tr_valid_bundle` is a semantic proposition about a complete graph, not an evidence-checking procedure, accepted status or ATP result.

## Conditional reference generation

[conditional_obligations.miz](conditional_obligations.miz) supplies **conditional use constructors**, separately from ordinary accepted-environment operations. `typ_activation`, `typ_justified`, `def_admissible` and `def_release` are unchanged. Generating existence/coherence/uniqueness does not supply their correctness evidence, activate a registration, release a definition or export a theorem.

Use the following staged judgment, as an inductively generated finite derivation (mathematical specification, not an implemented Algorithm):

```text
B ; exact old signature ; source site ; accepted visible inputs
  |-reference declaration/step => new reference rows, conditional facts (formula,K), extension edges
```

The **only** admissible premise origins in this judgment are:

1. A justified visible accepted input, with authenticated import/core/static evidence. Its interpretation/consequence is a hypothesis, not a production status flag. No import widening is allowed.
2. A current lexical assumption or type guard, under that exact local assignment. It is discharged when closing the proof and cannot escape its scope.
3. An earlier supported reference claim derived by these rules, with its entire support set. A leaf claim is pointwise under its original context; it can be used later only where that context still holds. A theorem claim is closed and depends on its whole reference proof bundle.
4. A candidate defining formula introduced by a **separate model-extension edge**, with all introduction/static/type prerequisites and fresh-symbol constraints. It is not a theorem proved from the old signature.

For each new row, form `A` from exactly these selected origins; take `K` as the exact union of their support sets and direct claim IDs, transitively closed. Record every lexical assumption/guard without independently quantifying it. Preserve provenance and source order. Generic `tr_ledger`/`tr_registration_use`/`tr_definition_candidate` shape predicates do **not** establish this admissible-origin invariant: a caller cannot submit `A={false}` and thereby justify an arbitrary registration. The full reference judgment requires the finite origin derivation above. Authenticating source/static receipts and implementing this derivation are #16/#17 work; no generic carrier is advertised as a complete verifier.

### Registrations and types

`tr_registration_use` requires a supported, visible, strictly earlier local registration, its exact SRC-03 existence/coherence goal row and `tr_support` for that row. Accepted imports continue through the ordinary accepted activation route. A conditional local registration is available **only under** that support. It never becomes an unconditional premise in `B`.

`tr_fact(f,K)` and `tr_propagation` retain support on every derived fact. For a conditional/functorial SRC-03 instance with antecedent fact set `A`, choose one existing derivation of each `a in A`; its support is exactly the registration support union all selected guard-fact supports. Built-in set-to-object widening retains the premise support. `tr_conditional_fact` gives a finite earlier-row derivation on frozen existing terms. It is a derivability relation, not a completed conflict-free closure algorithm: a future producer must also preserve SRC-03's complete closure/conflict checks before reporting a successful type classification. No fresh terms, negation by absence or arbitrary instances from existential registrations are permitted.

`tr_type_use` preserves exact full normalized inhabitation keys. Bare object/set depend on the justified core; an attributed type needs the matching existential registration and **all** its support. A conditional type judgment consists of the full SRC-03 guard facts with the union of their derivation supports, plus this inhabitation support at value-introducing uses. It is not an accepted typing receipt. Wrong, weaker, later, hidden or unsupported keys cannot satisfy it.

### Definitions and theorem claims

`tr_definition_goals` uses all SRC-04 goal keys, adding the separate static result-typing formula for `equals` (key 3) even when optional source coherence is absent. This additional semantic condition is not a new source correctness block. `tr_definition_rows` maps **every** goal to an exact old-signature row and collects full support. Freshness and old-signature formation prevent self-reference, including proving result typing with the pending `F(x)` fact. `tr_definition_candidate` constructs the exact extended signature and guarded defining formula; it alone licenses no use.

`tr_definition_use` additionally requires the exact full-type support for parameters, returns and mode RHS; authenticated static evidence `J` for this entire declaration at this old environment/site; and all static prerequisite IDs. `J` here covers independently established source identity/typing/definedness under the listed static prerequisites, **not unproved correctness**. It is an external assumption bound to the exact record, revisions, source site and old environment, not a generated flag. Missing static checking blocks source integration rather than inventing evidence. Its total support is exactly the union of introduction, type-use and static supports, all strictly earlier than use. Empty correctness goals for a predicate still cannot bypass these gates.

The resulting axiom `a` is usable only on a staged edge `(S,M) -> (N,H)` after those introduction conditions hold: `H` has the same domain and the exact old reduct, and satisfies the full guarded `def_axiom`. Existence/typed uniqueness/static result typing must be established in `M` **before** choosing `H`. Later obligations may mention the fresh symbol only in this extended stage and carry the entire edge support. A pending axiom cannot be used to establish its own prerequisites; no future edge or arbitrary totalization supplies source definedness. Values outside the declared source domain remain unconstrained FOL totalizations. The edge/model-expansion theorem is open; this draft does not assume an arbitrary old interpretation already interprets the fresh symbol correctly.

`tr_claim_use` links an earlier closed S0 theorem target to its **entire** exact reference bundle and transitive support, with visibility/scope enforced by the enclosing source rule. It installs no accepted theorem. The analogous resolved extension rule for a theorem in staged signatures carries all extension edges, local/static obligations and full proof support. It cannot discard introduction side conditions by citing only the final leaf. This rule does not add nonlocal citations to S0.

### Sufficiency target and comparison interface

The staged **reference obligation sufficiency theorem target** is:

> Given faithful supported inputs, authenticated accepted/core/static hypotheses, a complete finite source-ordered origin derivation as above, and validity of every complete reference sequent under its justified stage background, every old model of `B` can be extended along the admitted definition edges. In every resulting interpretation, each conditional fact holds under its recorded prerequisites and lexical context, each introduction condition holds before its extension, and the closed final theorem holds. No model existence or consistency of `B` follows.

Proof plan (not proof): induction on event order, and on the finite fact/skeleton derivations; shared-assignment sequent closure; discharge local guards/assumptions; exact dependency inclusion; old-goal introduction soundness and model expansion before fresh-symbol use; reduct preservation for earlier formulas; source meaning preservation. These hypotheses forbid cycles, extra premises and premature symbols. Foundational existence/binding/model-theory targets, SRC-03/SRC-04 soundness and source/static/receipt authentication remain open. `TrTheoremObligationsSuffice` and `TrSourceTheoremSufficiency` in [translation_lemmas.miz](translation_lemmas.miz) specialize this to S0 without extension edges. A strengthened full staged Mizar-evo derivation carrier/proof is deferred with #17/#23; the staged rule and target here specify its required semantics without claiming an implementation.

For comparison, transport every reference row, signature stage, exact premises/guards, closure/context, origin, support and extension edge. After independently justified common signature/identity/assignment alignment, `tr_sufficient` states:

```text
B |= All(P) -> All(R)
```

`tr_all` takes the whole closed graph range; split/merged obligations require checked group implication and complete coverage. The converse is insufficient. A production-only axiom, extra premise, missing guard, symbol identification, Skolemization or definition extension needs its own sound alignment/extension argument. It is not admissible because production uses it. Pending facts and axioms remain outside unconditional `B`; staged edges must be composed by the checked correspondence rather than smuggled into `B`. `TrComparisonSufficiency` assumes actual validity of P separately. #19 supplies the checker, #23/#24 the sufficiency/refinement proofs and #7/#25 evidence assurance. No second proof search of R or production-certificate replay is prescribed for ordinary translation validation; a timeout/unknown result validates nothing.

## Owner findings and extension handoff

Recipient: **aabaa**, through independent audit of this branch. No upstream edits or external messages are made.

| Finding | Disposition / bounded reproducer |
| --- | --- |
| **S1 — authentic source/static and staged integration** | S0 has no declaration nodes; a fabricated row with premise `false` must not justify a registration or definition. Require the exact origin derivation/static receipts and source-ordered identity mapping in #16/#17, plus negative fixtures in #20. Mathematical carrier validity alone is insufficient. |
| **S2 — execution/checking** | Parenthesized predicate applications reject at the unchanged pin (existing L2). A prefix control is syntax-clean. No type checking/runtime/evidence producer is available for these artifacts; do not turn syntax-localization results into acceptance. |
| **D2 — owner-decided; upstream implementation pending** | [DEF-OTHERWISE-REQUIRED at `589d2b2`][otherwise] requires explicit fallback for every conditional term/formula definiens. Preserve parameter guards and explicit declared assumptions; each guard controls its branch; fallback is `not(OR all guards)`. Coverage is structural, not a new correctness goal or use-site policy. Preserve all pairwise term-equality/formula-equivalence overlap agreements with correct result binding, typing, definedness and introduction prerequisites. Two true guards yielding different values cannot be rescued by selecting the first. Missing fallback is refused; never synthesize one. Conditional definitions remain unsupported by SRC-04/v1 and this milestone. This decision does not repin the language. |
| **S3 — strategy/extension coverage** | A proof using an unsupported contradiction/case/`take` strategy or #13 construct is not approximated by erasing steps. Report the unsupported strategy/surface and retain original provenance. The selected direct/leading skeleton is the minimal reviewed target. |

[translation-fixtures.md](translation-fixtures.md) traces complete positive and negative bundles without a parser. The 38 mathematical examples cover guards, shared closure, missing/failed/future/circular/transitive dependencies, complete coverage, pending versus accepted registrations, exact inhabitation, preserved support, missing uniqueness/static receipts and comparison direction/extra premises. None was evaluated or proved.

[variables]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md
[terms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[statements]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[registrations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[modes]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/07.modes.md
[otherwise]: https://github.com/aabaa/mizar-evo/blob/589d2b234e858744c419ffa152bf45c3a57c0aa9/doc/design/task_contracts/en/DEF-OTHERWISE-REQUIRED.md
