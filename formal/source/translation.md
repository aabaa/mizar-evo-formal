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

### Declaration stamp proposal for SRC-06/v1

**Design only, pending specialist review.** At #350
`fd43b57bd2edc065faa20dad4195af9913a0a914`, tree
`7d96ccfc7aeb5928e2da1993c9539f02b1857c87`,
[line 86](staged_origins.miz#L79-L92) passes **four** Structures to three
set-only pairs, including `V` and `S` at the outer levels. **No existing
encoding found.** [Pinned §§5.5, 5.7–8][structures] give selectors and
exact-instance extensionality. These laws and [TG sethood](../../docs/migration-assurance.md#tg-sethood-and-static-typing)
supply no static conversion. [LIB-02](../lib02-row-view-migration.md) starts
with a set-coded row. [`lib_code`](../foundation/collection_lemmas.miz#L115-L143)
is a private object-pair helper. Typed identity alone cannot fill the
set-valued owner and receipt slots.

**Proposed mathematical representation.** Keep four typed inputs. Write
`P` for `fol_pair`. For each resolved nominal owner T below, use a distinct
fixed set tag bound to that declaration and schema, independent of aliases.
Encode its ordered selector values as `E_T(x) = P(tag_T,P(x₁,…P(xₙ,∅)…))`.
Keep the grouping `σ = P(E_S(S),P(E_V(V),P(E_D(D),E_L(L))))`, with
subscripts abbreviating the owners. All 22 fields already return sets.

| Owner | Fields in declaration order |
| --- | --- |
| S · [FolSignature](../fol/syntax.miz#L253-L258) | functions, predicates, function_arities, predicate_arities |
| V · [TypVocabulary](types.miz#L37-L43) | object_symbol, set_symbol, attribute_symbols, attribute_bases, identities |
| D · [DefDeclaration](definitions.miz#L12-L21) | identity, kind, symbol, parameter_type, assumption, result_type, body, coherence_request |
| L · [TrDeclarationSite](staged_origins.miz#L11-L17) | declaration_event, extension_event, visible_inputs, declaration_positions, source_origin |

**The specialist decision hinges on identity.** Prove constructor and
selector guards, totality, uniqueness and distinct tags. Pair injectivity
would recover owners and all fields.
Separately prove that their agreement is equivalent to original typed equality
over the entire existing domain. If descendants can share these projections
without being equal, this design fails. Neither flattening nor an extra
exactness premise is admissible. Require both round trips on values and
canonical codes, refusal of wrong tags, lengths or tails, and preservation
and reflection of all checks below. A changed field may still encode but
must defeat reuse of the old receipt. No byte compatibility is assumed.

#### Nine direct uses of the stamp

| Sites in the fixed tree | Required agreement |
| --- | --- |
| [conditional_obligations:126](conditional_obligations.miz#L114-L130), [tracer/obligations:193](../../tracer/obligations.miz#L172-L224) | Check and construct the same [owned origin](staged_origins.miz#L70-L77) `P(request_identity,P(raw_i,P(1,P(σ,goal_kind))))` for each goal ID. Registration kind 0 uses its own set pair. |
| [conditional_obligations:175](conditional_obligations.miz#L167-L192), [tracer/definitions:33](../../tracer/definitions.miz#L19-L45) | Require `P(σ,static_keys)` in J, using direct keys before support closure, even for zero goals. |
| [translation_lemmas:124](translation_lemmas.miz#L115-L127), [soundness_lemmas:68,85](../soundness_lemmas.miz#L57-L89) | Staged sufficiency and composition (statement and A1) require the same key in `authenticated_static`, using H at e and X's vocabulary, declaration, location and static_direct. Membership alone authenticates nothing. |
| [tests/tracer/translation:260](../../tests/tracer/translation.miz#L260), [validation:261](../../tests/tracer/validation.miz#L261) | Fixture receipts with empty direct keys. |

In [conditional_obligations](conditional_obligations.miz#L114-L222), rows
feed candidate (143), then introduction (179), required for use (205) and
every staged edge (221). Preserve S at declaration d, each goal d ≤ i < e
and extension e, with N at its successor. Freeze provenance, visibility and
positions at d. Preserve empty contexts at d, goal rows and direct static
keys. Parameter, result, mode-RHS and static supports precede d and their
union is each goal's side-direct set. Full K precedes e. [Later use](../../tracer/definitions.miz#L58-L68)
requires e < site, visibility and the identical installed edge. Preserve
[guarded goals, introduction truth and reducts](staged_origins.miz#L193-L209)
independently of receipt identity. [Resolved replay](../../tracer/validation.miz#L128-L142)
compares the full output. [Alignment and basis](../validation.miz#L133-L185)
retain origins and support.

#### Separate set arguments and verification boundary

[FolValueDef](../fol/syntax.miz#L213-L228) requires sets for both key and
value. Changing σ alone leaves these obligations open.

| Scope | Structure arguments in the originals |
| --- | --- |
| Introduction itself | Rows require the origin ledger. [staged_origins](staged_origins.miz#L54-L156) reads signature S at 59 and extension X for stage support and premise origin at 103,122. Reuse the S code and separately encode [all nine X fields](staged_origins.miz#L20-L32), nesting D,V,L. Prove exact graph lookup both ways, including that no required edge disappears through failed decoding. |
| Use and schedule | X also at conditional_obligations 206,218, staged_origins 169,180,205,206, translation_lemmas 121 and soundness_lemmas 65,82. |
| Semantics and authentication | FolInterpretation path values at staged_origins 200,204 (twice),217, translation_lemmas 136,178 and soundness_lemmas 33,45,49,100,113. Request pairs take TrOriginData at translation_lemmas 118 and soundness_lemmas 61,78. |
| Separate SRC-04 availability | [definitions:270](definitions.miz#L253-L271) uses D as a lookup key, also [definition_lemmas:88](definition_lemmas.miz#L86-L89) and [example pairs:268,272](definition_examples.miz#L267-L272). Left membership operands such as `D in visible` at conditional_obligations 204 and typed equalities at 207 are different from set-only arguments. |
| Resolved transport | tracer/obligations 88 pairs F and V, 126,224 pair F, 101 reads X. tracer/validation 53,141 pair origins and 60 reads X. The `is/as` reads in obligations 41–42,57–58,141–142,156–157,173–180,220–221 and validation 133–134,185–188 still need exact decoding. Missing or ambiguous [lookup](../../tracer/values.miz#L37-L45) cannot supply a witness. |
| Shared tables | Signature writes in tracer/translation 299,305 and extension reads in tracer/algorithm_vcs 50–51 also depend on the table representation. See [example signatures](translation_examples.miz#L135-L136) and tests/tracer fixtures in translation 165,213–214,220,236–237, validation 269,272,299, validation_fixtures 39,121,131, refinement 74 and algorithm_fixtures 28. |

The [open boundary](translation_lemmas.miz#L139-L145) assumes introduction
and reaches σ through it. [TrSupportDef](proof_obligations.miz#L64-L74)
binds only sets. The reported Core #300 match (three formulas, 251 nodes) establishes
no declaration admission or proof. Ordinary replay still needs the original
binder-to-argument mapping and typed Structure functors. An explicit code
would change the definition and require separate review and linked checking.
It gives no verification credit to #350 or the #351 hand derivation.

Static inventory only. `git show fd43b57:formal/source/staged_origins.miz | sha256sum`
returned `f99ab7cbdeec18d325a81f3294b16ac36e9db2fa2f1a08eb7729f579ed6b1966`.
`git grep -nF 'tr_declaration_stamp' fd43b57 -- '*.miz' | tee /dev/stderr | sha256sum`
returned `4fdbbcfe1bcb3598ce4d3419a3ee24fd5bb4b0863461ce889b60eaea87596f66`
for ten lines including the definition. All pipeline stages exited 0.
No test, processor, solver or proof run.

[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md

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
