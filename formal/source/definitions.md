# Definitions and admissibility: SRC-04/v1

Issue [#12](https://github.com/aabaa/mizar-evo-formal/issues/12), against the reviewed #6/#9/#11 draft interfaces. Language and syntax tool pin: [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md). [definitions.miz](definitions.miz) supplies the independent mathematical judgments; [definition_examples.miz](definition_examples.miz) has **49 open expectations** and [definition_lemmas.miz](definition_lemmas.miz) has **15 open correctness targets**. See the [self-review and audit handoff](definition-review.md) for actual checks.

**Drafted only.** No declaration, theorem, correctness receipt, registration or defining axiom is accepted by this work. All authored sources reject at the unchanged syntax pin; separate prefix localization copies are syntax-clean with unchecked imports. No source type checking, judgment execution or proof checking is claimed. The definitions are written in Mizar-evo; there is no host semantic implementation.

## Authority and selected fragment

English chapters govern semantics; Appendix A normalizes grammar. The following references all use the unchanged specification pin.

| Selected rule | Authority | Independent treatment |
| --- | --- | --- |
| Predicate `means`, typing, assumed domain | [§§9.1, 9.4–9.5, 9.9.3–9.9.5][predicates], A.9 | Fresh unary predicate; full type/attribute guard and optional `assume` antecedent; no existence/uniqueness correctness goal |
| Functor `means` and `it` | [§§10.3.2, 10.6, 10.12.3–10.12.6][functors]; [§16.6.1][proofs] | Fresh unary function, one result placeholder; old-vocabulary existence and typed uniqueness, plus guarded result assertion/definiens after release |
| Functor `equals` and optional coherence | §§10.3.1, 10.6, 10.12.2/10.12.6; §16.6.2 | Fresh unary function, existing well-typed RHS; no existence/uniqueness blocks; optional coherence only for the selected unconditional form, using the actual old RHS |
| Nonrecursive, sequential definitions | §§9.1, 10.1, 10.3.3; [§16.9][proofs] | Definiens checked against old signature; fresh symbol absent there; exact signature extension and separate correctness/receipt gate |
| Mode `is`, chain expansion and mandatory inhabitation | [§§7.2, 7.6, 7.8, 7.9.1–7.9.4][modes]; [§17.3.4][registrations] | Unparameterized mode over the full SRC-03 normalized RHS; membership biconditional; exact active inhabitation evidence at declaration site |
| Type guards, attributes, quantification | [§3.7][types], [§14.7][formulas], SRC-03 | Preserve radix and every signed attribute; capture-avoiding free-ID closing/substitution from FOL-02 |

This is a **resolved mathematical extension**, not an extension of INIT-02 S0 syntax or its resolver. No source parser/adapter, token spelling, raw definition AST, overload resolution, evidence checker or executable Tracer is added. Records are independent inputs. A future producer must independently connect exact source occurrences and declaration identities to these records and certify source typing/definedness. FOL well-formedness alone does not do so.

Supported parameter/result/RHS types are exactly SRC-03 `typ_type(radix, signed_attributes)` over authenticated input object/set identities and unary attributes. Parameter types and result types are nondependent. An unparameterized mode RHS cannot itself refer to another new mode: SRC-03 has no such radix. Existing attributes are inputs whose definitions/acceptance require separate authentication; this issue does not silently define them as arbitrary unary predicates. Domain restrictions are formulas in the old signature. They can be false; vacuous obligations do not permit calls outside that domain.

Excluded, with no semantic approximation: multi-parameter/dependent definitions, conditional definientia/`otherwise`, redefinitions, predicate/functor properties, mode `sethood`, property implementations, structures, recursion/promoted algorithms, templates, overloaded notation and new attribute definitions. See the owner findings below for the obligations those extensions need. This bounded fragment leaves the existing S0 source support unchanged.

## Input and FOL construction

`DefDeclaration` has an opaque `identity`, `kind`, fresh `symbol`, `parameter_type`, `assumption`, `result_type`, `body` and `coherence_request`. Kind codes 0/1/2/3 mean predicate `means`, functor `means`, functor `equals`, mode `is`. These codes and fields are our representation, not source syntax. Identity provenance/uniqueness is an external source-environment obligation, not a property inferred from an arbitrary set. Receipts refer to the **whole exact record**, so evidence for a different body or identity cannot be reused by identity spelling alone.

For the first three forms, free ID 0 is the parameter `x`; for `means`, free ID 1 is result `y`, and free ID 2 is reserved for the second uniqueness candidate `z`. Body formulas can have nested FOL quantifiers. They are well formed in the **old** signature with context `{0}` or `{0,1}` and no ambient bound indices. Mode body is the normalized RHS type, with canonical empty unused fields. Coherence flags are 0/1; only fresh unconditional `equals` can set 1. The representation cannot encode conditional branches, property requests or redefinition targets; such source requests must be refused as unsupported before constructing a record, never dropped.

`def_declaration` checks that shape, vocabulary, freshness and FOL well-formedness. It is not a source type checker or proof acceptance judgment. A body cannot refer to its pending symbol or any later symbol absent from the supplied old signature. The caller must supply an old signature/background containing **only already justified visible dependencies**, with authenticated identity mapping and an acyclic prerequisite ledger; supplying all future declared symbols would violate that input contract. No semantic inference is performed by the host.

`def_signature(S,D,N)` adds exactly one unary predicate or function and its arity, retaining all old symbols/arities. `def_domain` constructs `D(x) = Guard_A(x) ∧ Assume(x)`, where `Guard_A` includes the radix and every signed attribute. Guards are never erased merely because object is intended to be universal. Let `R(y)` denote the full result guard and `φ(x,y)` the `means` body.

`def_forall` closes the finite ordinal context (at most three IDs) by FOL-02 `fol_close` and `fol_all`, with a finite sequence witness. Ascending ID closing means the largest ID is outermost. Thus the uniqueness AST quantifies `z,y,x`; these universal quantifiers commute semantically, and this is not a claim of syntactic identity with a source binder order. `def_instance` substitutes result ID 1 once, using `fol_subst`, preserving nested binders and surviving parameter ID 0. Existence closes result ID 1 under `fol_ex` before closing parameter ID 0. No string substitution or unproved insertion under binders is hidden.

## Obligations and defining formulas

Every correctness goal is a **closed formula in the old signature**. No pending defining equation, pending result-type fact or newly generated goal is available as a premise. `B` is an explicit old-signature theory, with SRC-03 core hypotheses; its consistency/model existence is not assumed from validation.

| Form | Generated correctness bundle | Defining formula, eligible only after release |
| --- | --- | --- |
| Predicate `means φ(x)` | Empty; source well-formedness, typing and call definedness still required | `∀x. D(x) → (P(x) ↔ φ(x))` |
| Functor `means φ(x,y)` | Existence: `∀x. D(x) → ∃y. (R(y) ∧ φ(x,y))`; uniqueness: `∀x,y,z. (D(x) ∧ R(y) ∧ R(z) ∧ φ(x,y) ∧ φ(x,z)) → y=z` | `∀x. D(x) → (R(F(x)) ∧ φ(x,F(x)))` |
| Functor `equals t(x)` | Empty if no optional coherence; if requested: `∀x. Guard_A(x) → R(t(x))` (the selected unconditional form has `Assume = true`) | `∀x. D(x) → (R(F(x)) ∧ F(x)=t(x))` |
| Mode `M is T` | Existence: `∃y. Guard_T(y)`; also mandatory declaration-site evidence availability | `∀x. M(x) ↔ Guard_T(x)` |

For `means`, unique existence is split into two obligations; the released defining formula realizes that unique value. The split and defining formula correspond to §10.12.3/§16.6.1. Uniqueness is **among values of the declared result type**, not all FOL values satisfying the body. The type guard belongs inside the existential conjunction; implication there would allow spurious witnesses. Mode subclass consequences follow from its full biconditional; no additional unproved subclass theorem is installed.

`def_required` gives exactly the required goal keys (0 existence, 1 uniqueness, 2 coherence). `def_obligations` is a finite graph with that exact domain and one construction witness per key. Omitting uniqueness, adding keys, or duplicating a key with different formulas fails the bundle contract. SRC-03 conjunction witnesses can have different enumeration orders/repetitions, so collecting *every* possible goal AST would be wrong. Semantic witness independence is an open target; no canonical AST equality is asserted.

`equals` requires ordinary static result typing even when the optional correctness block is absent. `def_result_typed` states the semantic requirement `B ⊨ ∀x. D(x) → R(t(x))` separately. This is a conditional mathematical obligation for a future source-typing soundness proof, **not an invented mandatory source `coherence` block**. When optional coherence is written, the bundle includes that actual RHS goal, even for an empty justification (§16.6). A goal using `R(F(x))` would be circular and is rejected by old-signature well-formedness.

`def_admissible` requires structural validity, justified old registrations/core, semantic consequence from `B` for every goal in a complete bundle, and the separate static result-typing condition. `def_type_evidence` applies §17.3.4 to **all** type uses: parameter declarations, functor returns and mode RHS. Each requires exact full-type inhabitation evidence; a vacuous domain cannot bypass this requirement. For modes this is `typ_inhabitation(S,V,R,T)` for the exact full RHS. Here `R` is explicitly the visible, accepted, **active at this declaration site** registration set, obtainable conditionally via SRC-03 activation. A true existential alone is insufficient for an attributed RHS without the required registration key. Bare object/set uses SRC-03's base inhabitation table and core conditions. A later registration cannot repair an earlier mode declaration.

## Declaration, evidence and environment boundary

The following are distinct:

1. A declaration record and its structural judgment.
2. Generated correctness goals and candidate defining formulas.
3. Mathematical semantic admissibility relative to explicit old premises.
4. Authenticated proof/static/dependency receipts and actual environment release.

`def_release(S,V,B,R,J,D,N,C)` requires `D ∈ J`, semantic admissibility and an exact defining formula `a`, then specifies **exactly** `C = B ∪ {a}` in the extended signature. `J` is an explicit **external assumption** of authenticated receipts for the entire declaration: source typing, all partial-call definedness, exact source/identity correspondence, completed introduction checks and justified acyclic dependencies. The caller supplies `J` relative to this exact old signature/vocabulary/background/registration set and source revision/site; receipt authentication and context binding are external obligations. No function here constructs `J`, interprets unchecked bytes as a receipt, or marks any declaration accepted. Even an obligation-free predicate cannot release with empty `J`. This is a conditional release relation, not an implemented verifier or a claim that the current draft definitions passed such a gate.

At use sites, `def_available` additionally requires actual visibility and receipt membership, plus either a visible import or a strictly earlier local item. Its imported/position inputs must come from authenticated source environments; it does not certify their truth. Release is a completion event; availability is separately checked at each use site. Neither supplies a theorem-acceptance transition. In particular, unresolved theorem declarations and open targets are never added to `B` or `C` by these relations. #14 owns source proof contexts/theorem obligations, #16 their Algorithm realization, and evidence/Kernel assurance stays separate.

FOL functions are total on the model domain, while assumed source domains can be partial (§10.4). The guarded formula constrains only legal arguments; values outside the domain are unconstrained totalizations. Such values license no source call, typing fact or rewrite. Source typing/definedness receipts and the later use-site VC rules must prove the domain antecedent. The model-expansion target permits an arbitrary domain value outside the guard; it does not invent an error value or make an undefined source application legal.

## Open soundness obligations and examples

`def_domain_holds`, `def_relation_holds` and `def_introduction_holds` describe introduction conditions directly in an old interpretation, independent of goal constructors. `def_reduct` preserves the domain and every old function/predicate table across an extension. The **15 open targets** cover closure correspondence, signature/bundle/axiom existence, introduction correspondence and witness independence, admissibility soundness, old-formula preservation, conditional model expansion and conservativity, receipt refusal, exact mode/parameter/return evidence, strict availability and exact release contents. No target is imported as an accepted theorem or used as a proof receipt.

Model expansion is conditional on an **actual** old model and admissibility. Fresh predicates are defined on the guarded domain, fresh functors use unique typed results or the typed old RHS, and mode membership expands the full RHS guard. No foundation consistency or old model existence follows. Definable separation/table formation, pair/tag facts, finite sequences and FOL syntax/binding/model-theory lemmas remain open prerequisites. Source typing/definedness soundness, acyclic authenticated dependency integration and source-to-record correspondence are further obligations; these are not implied by FOL conservativity.

The **49 expectations** use a synthetic two-element old model: object holds for both values; set and one attribute hold only for 0. Its old background contains explicit object/set and attributed-inhabitation sentences. No real foundation artifact or language parser input is claimed. Cases cover a false but admissible predicate; identity `means`; false existence/nonunique/wrong-return `means`; typed uniqueness; vacuous domain/no call; capture-avoiding substitution and closing; `equals` with/without optional coherence; false coherence/static typing; bare and attributed modes; missing, wrong and late registration evidence; attributed parameter/return evidence even under vacuous domains; contradictory RHS; fresh symbol and arity/scope failures; missing receipts; same-item and invisible-import refusal. These are unevaluated mathematical expectations, not successful runtime tests or proof results.

## Owner findings and handoff

Recipient: **aabaa, upstream language/processor owner**, through this branch's requested independent audit. No upstream changes, external messages, repin or parallel task queue are introduced.

| Finding / bounded reference | Disposition |
| --- | --- |
| **D1 — source declaration integration unavailable** | S0 has no definition nodes or definition-role resolver; SRC-03 authentic object/set/attribute meanings and the source identity/typing/evidence bridge remain inputs. A record claiming `kind=means` is not evidence that bytes declared it. #14/#16 must connect these boundaries independently; #18 must preserve pre-elaboration syntax. No host elaboration or invented AST syntax. |
| **D2 — owner-decided; upstream implementation pending** | [DEF-OTHERWISE-REQUIRED](https://github.com/aabaa/mizar-evo/blob/589d2b234e858744c419ffa152bf45c3a57c0aa9/doc/design/task_contracts/en/DEF-OTHERWISE-REQUIRED.md) resolves the earlier coverage-policy question: every conditional term/formula definiens requires an explicit `otherwise`. Declared parameter guards/assumptions remain the domain; fallback is negation of all explicit guards, with pairwise overlap agreement, typing, definedness and introduction prerequisites preserved. Coverage is structural, not a separate correctness condition or use-site policy. No first-match priority or invented fallback. Conditional records remain unsupported; SRC-04/v1 and the language pin are unchanged. [SRC-06](translation.md#owner-findings-and-extension-handoff) records the current disposition; the earlier self-review remains historical. |
| **D3 — additional introduction families unsupported** | §9.6 predicate and §10.7 functor redefinitions retain the original symbol and require coherence under the refined domain; §§9.5.1/10.6.1 properties each need their goals. §7.8.1 sethood requires a set-bound witness, and §7.8.2 overlapping property implementations require agreement with **all** earlier visible overlaps. Bounded examples: reusing an old symbol fails freshness; a mode carrying `sethood` cannot be represented by dropping that request. No fresh-symbol, source-order or arbitrary-overload approximation is allowed. |
| **D4 — dependent/mode composition and recursion unsupported** | §7.8 requires parameter-guarded inhabitation for dependent modes; §§10.5/10.3.3 require dependent result guards/nonrecursive definitions. The unary/nondependent contract refuses an `Element of x` result or a new-mode radix. Direct self-reference fails old-signature formation; indirect cycles require the authenticated prerequisite ledger. Terminating Algorithm promotion belongs to later semantics, never a recursive `func` equation here. |
| **Prior O2/L2/L3/L4 and T findings** | Authentic core/dependency artifacts, pending parenthesized-predicate tool support, source checking, runtime and SRC-03 limitations remain. Prefix localization is a diagnostic observation only. No unavailable runtime is required to draft these mathematical definitions; no unavailable proof is silently discharged. |

These are explicit local support boundaries or unresolved integration/policy obligations, not assertions that upstream has no semantics for the excluded constructs. This draft raises no new grammar extension. The owner-approved pending predicate-parentheses direction remains unchanged and unimplemented at the pinned tool.

[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[modes]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/07.modes.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[registrations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
