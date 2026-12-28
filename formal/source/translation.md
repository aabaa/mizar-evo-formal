# Source-to-FOL judgments and obligations: SRC-06/v1

Issue [#14](https://github.com/aabaa/mizar-evo-formal/issues/14), on the reviewed draft interfaces of #5/#6/#8/#9/#11/#12. Specification and syntax tool remain pinned to [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md). This is the independent reference semantics **R**. Production output is a separate, untrusted comparison input **P**.

See the [README progress record](../../README.md#source-judgments) for the
original #14 inventory, the additional #23 helper and the status of checks
and proof targets, including staged sufficiency. The [#14 self-review](translation-review.md)
records the commands and syntax observations. These observations establish
no source typing, translation execution, accepted proof receipt or theorem proof.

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

[translation.miz](translation.miz) defines `tr_translation(I,E,R,S,V,G,T)`. `I` is the exact SRC-01 occurrence tree/bytes/environment; `E,R` satisfy the SRC-02 resolution judgment (v2 under the explicit #16 E1 overlay); `S,V` provide the explicit FOL signature and SRC-03 vocabulary alignment. Authentic core meanings, equality-as-identity, artifact/dependency revisions and visibility are external hypotheses, never inferred from a name or a nonempty byte string. Issue #16 removes the old cross-role collision gate under the owner-decided E1 overlay; term/citation identities remain separate. No repin or current upstream acceptance claim occurs.

`G` contains exactly all binder occurrence ordinals in this one unit. It is an allocation context, **not** a set of premises or permission to reference a future variable. A source variable resolving to `env_local_id(I.source_id,a)` translates to `fol_free(a)`. SRC-02 controls its lexical scope. Equal spellings with distinct occurrences remain distinct. `T` has exactly all term/formula occurrences as its domain, with no extra rows, missing constructors or substituted production ASTs. The source graph is child-before-parent; the translation clauses refer only to children.

| Source constructor | Translation |
| --- | --- |
| variable / parentheses | Resolved free occurrence ID / child translation |
| `=`, `<>` | FOL identity equality / its negation |
| `contradiction`, `not`, `&`, `or`, `implies`, parenthesized `iff` | Corresponding FOL constructor |
| `for a being object holds p` | `all(close_a(Object(a) → T(p)))` |
| `ex a being object st p` | `ex(close_a(Object(a) ∧ T(p)))` |

`tr_bind_list` folds right, keeping the first written single-variable segment outermost. `fol_close` is the capture-avoiding FOL-02 operation: nested locally bound indices survive, a matching free ID becomes the correct bound index, and external bound indices shift. There is no textual substitution. The bare-object guard is `typ_atom(V.object_symbol,t)`, semantically the full SRC-03 bare-radix guard; the latter's conjunction witness may include an initial true formula. The argument requires guard equivalence and FOL-02 correctness. See [FOL proof status](../../README.md#foundations-and-logic). No source type is erased by using an untyped FOL universe.

`tr_typed_term` records a variable term's **required** object guard. It is not proof that the guard holds. At a proof leaf, earlier `let` guards supply these facts; inside a quantified formula the enclosing connective supplies them. S0 has no partial applications or attributed declarations, so its remaining static side conditions are resolution, exact object/equality alignment and the justified core assumptions. Outside S0, a functor application requires the entire parameter guard, explicit declared assumptions, result typing, definedness and their exact prerequisites; a total FOL value outside the source domain never licenses a source call. Such source applications are not implemented by this draft.

[meaning.miz](meaning.miz) defines a separate source interpretation. Its tables assign source terms values and source formulas classical truth under assignments to declaration occurrences. Equality compares domain values; quantifiers vary the source binder assignment over values satisfying the object predicate. It uses no translated formula, production interpretation or FOL binder conversion. Its semantic tables may be infinite; existence requires the foundation/table-formation assumptions of [FOL-03](../../README.md#foundations-and-logic). `TrTermMeaningPreserved` and `TrFormulaMeaningPreserved` state equivalence with evaluation/satisfaction of `T`. Neither target defines source truth by translation. See [SRC-06 proof status](../../README.md#source-judgments).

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

[staged_origins.miz](staged_origins.miz) now defines the finite staged origin derivation mathematically. `TrOriginData` records the exact request identity, natural event count, signature at every event boundary, original provenance, full lexical contexts, premise witnesses, direct side-condition keys and extension records. `tr_origin_ledger` checks every row, and `tr_staged_reference` additionally checks the signature schedule and **every** extension's introduction gates. These are finite mathematical predicates, not implemented Algorithms or evidence producers. Conditional-use constructors are internal gates of this complete judgment; an origin ledger or signature schedule alone does not license an edge.

The only premise witnesses `tr_premise(p,K,tag,w)` admitted by `tr_premise_origin` are:

1. **Background/import:** `p` is in the authenticated old closed background, with empty local support. Its interpretation, exact visible import closure and core identities are external hypotheses; a production status flag supplies none.
2. **Lexical:** `p` is an active assumption or guard in the consumer's full context `C`, with the same free occurrence IDs and assignment. Its witness identifies this event. It is discharged with that context, never exported unconditionally.
3. **Earlier claim:** witness `w` identifies an actual earlier row whose goal is `p`. Its entire allocation context and **all** active assumptions/guards must be applicable in the consumer context, even if absent from the earlier row's explicit hint set. Support is exactly `{w}` plus its recorded transitive support. Every earlier row is itself checked by this same finite derivation, preventing laundering. No independent closure or untracked instantiation is allowed.
4. **Definition:** witness `w` identifies an earlier extension event, with exactly its defining formula and full introduction/type/static support. `tr_staged_reference` checks the edge against the actual declaration and fresh signature extension; an arbitrary formula entered in an edge table is insufficient.

For each row, the chosen witness set retains distinct origins for equal formulas. Its formula projection is **exactly** `A`. `K` is exactly the union of those witness supports, the closure of its authenticated direct side-condition keys, and its signature-stage support. The chosen whole-stage policy includes the full supports of **all** prior definition edges, including unused definitions; minimal symbol slicing is outside this fragment. `tr_ledger` also checks that every key is present, not failed, strictly earlier and transitively closed. No hint, guard, support or row may be silently dropped.

Every row is well formed in its actual event signature, not merely the final signature. Its origin must match that event's original provenance, with declaration-owned rows additionally matching the exact declaration/goal stamp. Thus a future symbol fails its stage boundary, and a false premise cannot enter a closed introduction row as a lexical assumption. A fabricated `A={false}` is refused unless it has an admissible origin; if an earlier row genuinely claims false, its own obligation remains in the complete bundle. Generation may still produce a false goal with **no** unjustified premise; validity and acceptance remain separate.

External authentication must cover `(F,U,O)` together: exact bytes/revisions and faithful supported resolved records, event order and identity, source spans, full contexts, complete required row coverage, direct side-condition dependencies and declaration snapshots. It also authenticates visible accepted imports and exact conditional source-static receipts. These input assumptions are explicit in the theorem below. They cannot substitute for the mathematically specified origin/extension checks. #16/#17 implement and authenticate the interface; its central origin invariant is no longer deferred to them.

### Registrations and types

`tr_registration_use` now requires `tr_origin_ledger`, a supported visible earlier registration, and its exact declaration-owned SRC-03 goal row. Declaration and goal share the old signature, the row has empty lexical context, and both the registration and its entire goal support precede the use. Accepted imports continue through the ordinary accepted activation route. A conditional local registration is available **only under** that support. It never becomes an unconditional premise in `B`.

`tr_fact(f,K)` and `tr_propagation` retain support on every derived fact. For a conditional/functorial SRC-03 instance with antecedent fact set `A`, choose one existing derivation of each `a in A`; its support is exactly the registration support union all selected guard-fact supports. Built-in set-to-object widening retains the premise support. `tr_conditional_fact` gives a finite earlier-row derivation on frozen existing terms. It is a derivability relation, not a completed conflict-free closure algorithm: a future producer must also preserve SRC-03's complete closure/conflict checks before reporting a successful type classification. No fresh terms, negation by absence or arbitrary instances from existential registrations are permitted.

`tr_type_use` preserves exact full normalized inhabitation keys. Bare object/set depend on the justified core; an attributed type needs the matching existential registration and **all** its support. A conditional type judgment consists of the full SRC-03 guard facts with the union of their derivation supports, plus this inhabitation support at value-introducing uses. It is not an accepted typing receipt. Wrong, weaker, later, hidden or unsupported keys cannot satisfy it.

### Definitions and theorem claims

`tr_definition_goals` uses all SRC-04 goal keys, adding the separate static result-typing formula for `equals` (key 3) even when optional source coherence is absent. This semantic condition is not a new source correctness block.

Three boundaries are distinct:

| Boundary | Required availability |
| --- | --- |
| Declaration `d` | Frozen `TrDeclarationSite`: original source identity/span, old signature, visible input set and declaration-position map. Exact parameter/result/mode-RHS inhabitation and every static prerequisite must be strictly earlier than `d`. |
| Introduction events `i`, extension `e` | Every required goal has its own exact ID, declaration/old-signature/goal-kind stamp and original span, with `d <= i < e`. All introduction dependencies precede `e`. Goals are closed in the old signature with empty external lexical context; declared assumptions and guards remain **inside** them. |
| Later use `u` | `e < u`, declaration visible at use, and the exact checked edge/formula/full support already present. Later visibility cannot change the declaration snapshot or repair its missing evidence. |

`tr_definition_rows` binds every required goal to that declaration's immutable `tr_declaration_stamp(S,V,D,L)`. Equal goal ASTs belonging to another declaration, stage, old environment or context are insufficient. `tr_definition_candidate` constructs the exact extended signature/guarded axiom but licenses no use. `tr_definition_types` performs each type gate at **`L.declaration_event`**, using **`L.visible_inputs` and `L.declaration_positions`**, never the later use site. Exact full-type keys remain mandatory even for a vacuous domain.

`tr_definition_introduction` also requires an external static receipt whose key includes the complete old declaration stamp and exact direct static prerequisite set. All their support precedes declaration, and the direct claims have empty lexical context. Each introduction row retains exactly the combined declaration type/static support as its side-direct set, in addition to its chosen premise and signature-stage supports. The receipt asserts independently established source identity/typing/definedness under precisely those prerequisites, **not pending correctness**. `tr_definition_use` adds later visibility and identity with the actual extension record. Missing checking blocks source integration; an empty or fabricated membership flag is not authentication. Pending earlier registration evidence may support conditional generation at declaration without being accepted; a registration after declaration can never do so.

The defining formula `a` is licensed by an edge `(S,M) -> (N,H)` only after introduction/type/static gates. `H` has the same domain and exact old reduct, and satisfies the full guarded `def_axiom`. Introduction conditions must hold in `M` **before** choosing `H`. The event at `e` still has old signature `S`; its successor has `N`. Later rows carry the entire edge support and may mention the new symbol only in the extended stage. No pending axiom proves itself; arbitrary totalization outside the declared domain licenses no source call. See [source judgments](../../README.md#source-judgments) for the status of this model-expansion theorem.

`tr_claim_use` retains the separate exact **whole** closed S0 theorem bundle, including unused assertions and all transitive support. The staged premise rule above handles earlier row claims only under their applicable full contexts. It does not treat a final proof leaf as an exported theorem: whole-proof exports must use `tr_claim_use`/the S0 skeleton sufficiency target, preserving every leaf. No general resolved theorem-export adapter or nonlocal S0 citation support is introduced here. Resolved staged closed claims may instead have their own closed-target row, as in the selected omitted-justification route.

### Declaration and extension bounds

**Hand derivation only.** The [original open target](translation_lemmas.miz#L139-L145)
uses `goals` for `M` in [TrDefinitionIntroductionDef](conditional_obligations.miz#L167-L192).
Keep one tuple of five witnesses. Its declaration bound is on `stat`, so a
direct static key still needs a membership argument. In
[TrSupportDef](proof_obligations.miz#L65-L74), instantiate `(O, D, K)` with
`(O, static_keys, stat)`. Read the equivalence from right to left using
the first disjunct. This works even if the row has no prerequisites.
The extension bound already applies to the theorem's entire `K`, including
the introduction goals. It gives no declaration bound for those goals.

The draft below uses [guarded predicate definitions (§9.9.3–5)][predicates],
[witness selection (§15.3.4)][statements] and [conjunction discharge (§16.3.3)][proofs].
The local name `deps` keeps the row's set separate from the declaration site `L`.

```mizar
open theorem TrDefinitionDeclarationBoundary:
  for S, N being FolSignature, V being TypVocabulary, D being DefDeclaration,
      F being TrOriginData, L being TrDeclarationSite,
      U, O, failed, goals, ids, J, static_keys, K, a being set st
    tr_definition_introduction(S, V, D, N, F, L, U, O, failed, goals, ids, J, static_keys, K, a) holds
      (for k being set st k in static_keys holds k in L.declaration_event) &
      (for k being set st k in K holds k in L.extension_event)
proof
  let S, N be FolSignature;
  let V be TypVocabulary;
  let D be DefDeclaration;
  let F be TrOriginData;
  let L be TrDeclarationSite;
  let U, O, failed, goals, ids, J, static_keys, K, a be set;
  assume A1: tr_definition_introduction(S, V, D, N, F, L, U, O, failed, goals, ids, J, static_keys, K, a);
  consider intro, param, result, mode_keys, stat being set such that
    A2: tr_definition_candidate(S, V, D, N, F, L, U, O, failed, goals, ids, intro, a) &
      tr_support(O, static_keys, stat) &
      (for k being set st k in stat holds k in L.declaration_event) &
      (for k being set st k in static_keys holds
        fol_value(F.contexts, k, fol_pair(fol_zero, fol_zero))) &
      tr_definition_types(S, V, D, F, L, U, O, failed, param, result, mode_keys) &
      (for goal, i being set st fol_value(ids, goal, i) holds
        ex direct being set st fol_value(F.side_direct, i, direct) &
          (for k being set holds (k in direct iff
            k in param or k in result or k in mode_keys or k in stat))) &
      fol_finite(K) &
      (for k being set holds (k in K iff k in intro or k in param or k in result or k in mode_keys or k in stat)) &
      (for k being set st k in K holds k in L.extension_event)
    by A1, TrDefinitionIntroductionDef;
  Support: tr_support(O, static_keys, stat) by A2;
  Direct: (for k being set st k in static_keys holds k in stat)
  proof
    let k be set;
    assume Key: k in static_keys;
    Exact: (k in stat iff k in static_keys or
      ex d, G, A, p, deps, origin being set st d in static_keys &
        fol_value(O, d, tr_row(G, A, p, deps, origin)) & k in deps)
      by Support, TrSupportDef;
    thus k in stat by Key, Exact;
  end;
  Before: (for k being set st k in stat holds k in L.declaration_event) by A2;
  thus (for k being set st k in static_keys holds k in L.declaration_event) by Direct, Before;
  thus (for k being set st k in K holds k in L.extension_event) by A2;
end;
```

**Verification remains open.** On the [fixed Formal source](https://github.com/aabaa/mizar-evo-formal/tree/fd43b57bd2edc065faa20dad4195af9913a0a914),
the definition binds `S, N, V, D` first and writes `S, V, D, N`.
The [comparison collector](https://github.com/aabaa/mizar-evo/blob/34c594cdc7564213f10c220238bc57461b90a760/crates/mizar-checker/src/source_sequent.rs#L4024-L4031)
in the source tree shared with `b909a5f` requires positional agreement.
No CLI comparison was run. The [#299 argument comparison](https://github.com/aabaa/mizar-evo/blob/94f4103bc6c3a20930fdc295d272de2e1b43ec35/doc/design/mizar-resolve/en/imports.md#L109-L121)
supplies no definition or proof evidence. A separate typing obligation remains
in [the declaration stamp](staged_origins.miz#L80-L87), where `fol_pair(D, L)`
passes two Structures to [set parameters](../fol/syntax.miz#L24-L27).

### Sufficiency target and comparison interface

`TrStagedObligationsSuffice` in [translation_lemmas.miz](translation_lemmas.miz) now states the **full conditional staged sufficiency target in Mizar-evo**:

> Assume independent authentication of the exact `(request, complete row domain, rows)` and source-static receipts, justified core/import meanings in the initial signature (and vocabulary alignment at each extension), `tr_staged_reference`, and validity of every correctly closed reference sequent under its justified stage background. For each initial model of the background there exists a reduct-preserving path through all admitted definition edges. On every such path, introduction conditions hold before each extension and every row claim holds under its full recorded lexical context. A closed final claim therefore holds without a local assumption. No model existence or consistency of the background follows.

The external authentication sets in that target denote independently established facts; their membership is an explicit hypothesis, never an authentication algorithm. Request authentication covers exact source/record correspondence, order, contexts, complete coverage and side-condition selection. Static authentication is bound to the exact old signature, declaration snapshot and prerequisite IDs. Neither hypothesis asserts validity of the pending correctness goals. `tr_stage_validity` supplies that **separate semantic hypothesis**; the reference generator need not prove it or perform another proof-search pass.

`tr_stage_background` includes only the justified old background and earlier licensed defining formulas. `tr_model_path` states exact reduct preservation and the actual truth of introduction conditions at each edge. `tr_path_claims` states same-assignment truth under the full lexical contexts. `TrStagedClosedClaimSuffices` gives the closed-claim consequence, and `TrStagedSourceClaimSuffices` composes it with the independent translation/source interpretation at the actual claim signature; `TrDefinitionDeclarationBoundary` records the static/introduction ordering split.

The existing S0 skeleton and source-meaning targets compose with these staged
targets at an applicable signature. The argument requires FOL binding and
model theory, SRC-03/SRC-04 introduction and model expansion, and source/static
authentication. See [foundations and logic](../../README.md#foundations-and-logic)
and [source judgments](../../README.md#source-judgments) for proof status.

Proof plan (not proof): induction on natural event order and finite premise derivations; shared-assignment sequent closure; context restriction without dropping assumptions/guards; exact support propagation; old-goal introduction soundness and model expansion **before** fresh-symbol use; reduct preservation; S0 skeleton and independent source-meaning preservation. #16/#17 own implementation. #23 owns the sufficiency proof.

For comparison, transport every reference row, signature stage, exact premises/guards, closure/context, origin, support and extension edge. After independently justified common signature/identity/assignment alignment, `tr_sufficient` states:

```text
B |= All(P) -> All(R)
```

`tr_all` takes the whole closed graph range; split/merged obligations require checked group implication and complete coverage. The converse is insufficient. A production-only axiom, extra premise, missing guard, symbol identification, Skolemization or definition extension needs its own sound alignment/extension argument. It is not admissible because production uses it. Pending facts and axioms remain outside unconditional `B`; staged edges must be composed by the checked correspondence rather than smuggled into `B`. `TrComparisonSufficiency` assumes actual validity of P separately.

#19 supplies the checker. The [roadmap](../../docs/roadmap.md#assurance-and-composition)
assigns sufficiency to #23, refinement and Checker soundness to #56 and
evidence assurance to #7/#25. Ordinary translation validation requires
neither a second proof search of R nor production-certificate replay.
A timeout or unknown result validates nothing.

## Owner findings and extension handoff

Recipient: **aabaa**, through independent audit of this branch. No upstream edits or external messages are made.

| Finding | Disposition / bounded reproducer |
| --- | --- |
| **S1 — authentic source/static and staged integration** | S0 has no declaration nodes; a fabricated row with premise `false` must not justify a registration or definition. Round 1 specifies the exact finite origin derivation and declaration-stage gates here; #16/#17 must authenticate and implement them, with execution fixtures in #20. Mathematical carrier validity alone is insufficient. |
| **S2 — execution/checking** | The [#14 review](translation-review.md) contrasts L2 predicate applications with the prefix control. Localization supplies no type checking, runtime or evidence producer. See [source judgments](../../README.md#source-judgments) for check results. |
| **D2 — owner decision** | [DEF-OTHERWISE-REQUIRED at `589d2b2`][otherwise] requires explicit fallback for every conditional term/formula definiens. Preserve parameter guards and explicit declared assumptions; each guard controls its branch; fallback is `not(OR all guards)`. Coverage is structural, not a new correctness goal or use-site policy. Preserve all pairwise term-equality/formula-equivalence overlap agreements with correct result binding, typing, definedness and introduction prerequisites. Two true guards yielding different values cannot be rescued by selecting the first. Missing fallback is refused; never synthesize one. Conditional definitions remain unsupported by SRC-04/v1 and this milestone. This decision does not repin the language. |
| **S3 — strategy/extension coverage** | A proof using an unsupported contradiction/case/`take` strategy or #13 construct is not approximated by erasing steps. Report the unsupported strategy/surface and retain original provenance. The selected direct/leading skeleton is the minimal reviewed target. |

[translation-fixtures.md](translation-fixtures.md) traces complete positive and negative bundles without a parser. The mathematical examples include false registration/definition premise laundering, contextual claim reuse, a positive staged dependency, late mode-RHS/functor-parameter/functor-return registrations and earlier declaration support, alongside guards, shared closure, missing/failed/future/circular/transitive dependencies, complete coverage, pending versus accepted registrations, exact inhabitation, preserved support, missing uniqueness/static receipts and comparison direction/extra premises. These are specification expectations.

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
