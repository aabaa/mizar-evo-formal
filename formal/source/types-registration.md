# Types, attributes and registration closure: SRC-03/v1

Issue [#11](https://github.com/aabaa/mizar-evo-formal/issues/11), against reviewed [FOL-03/v1](../fol/semantics.md) (#6) and [SRC-02/v1](environments.md) (#9). Specification and syntax tool remain pinned to [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md). Definitions: [types.miz](types.miz), [registrations.miz](registrations.miz). [Examples](type_registration_examples.miz) illustrate the [correctness targets](type_registration_lemmas.miz). [Self-review](type-registration-review.md) records checks and owner findings.

These mathematical judgments belong in Mizar-evo. They grant no registration
or generated obligation an accepted status. See the [SRC-03 progress
record](../../README.md#source-judgments) for syntax, type checking, execution
and proofs. Prefix copies only localize the L2 notation issue.

## Authority and selected fragment

| Rule | Pinned independent authority |
| --- | --- |
| Types as predicates; attributed types as conjunctions; widening as implication | [Chapter 3 §§3.2–3.5, 3.7][types] |
| Unary attribute predicates, `non` as negation, declaration domains | [Chapter 6 §§6.2–6.3, 6.8][attributes]; [§14.7.2][formulas] |
| Guarded universal/existential formulas | [§14.7.5][formulas] |
| Correctness before activation, strict local item order, visible imports, pending evidence | [§17.1][registrations] |
| Full normalized attributed inhabitation key and bare-base exceptions | [§17.3.4][registrations] |
| Conditional implications, full functorial result guard and compatible accumulation | [§§17.4–17.5, 17.7.2, 17.9.1–17.9.3][registrations] |
| Conjunctive single-consequent normalization, finite closure, fatal conflict | [§§17.7.1–17.7.3, 17.10][registrations]; grammar normalized in [A.17][grammar] |

SRC-03/v1 selects a small **resolved mathematical fragment**, not a new source grammar or a claim of source support. INIT-02/v1 S0 and its unresolved AST remain unchanged: S0 still has only explicit `object` types and no attributes or registrations. The syntax-only adapter must preserve excluded source constructs as unsupported. Future #12/#14/#16 connect declaration correctness, source occurrences and generation to these relations. Structural FOL/AST validity never establishes source correspondence or accepted declaration meanings.

Supported mathematical inputs:

- Radixes `object` and `set`; finite chains of unparameterized, resolved unary attributes with either polarity. Each attribute has a declared subject base of `object` or `set`. An attribute on `object` also applies to `set`; a set-only attribute cannot refine `object` in this fragment. Attribute definition bodies and their correctness are #12 inputs, not invented axioms here.
- Unparameterized existential and conditional registrations, with nonempty adjective lists. Their `for` types may themselves have attributes. A conditional with several antecedents needs all of them; all consequents contribute.
- Unparameterized functorial registrations for an **already translated closed FOL application**. The application and all queried terms belong to a frozen finite term set. No matching variables, term synthesis, rewriting or new application construction occurs during closure. This does not translate a source functor or establish its return type.

Unsupported: parameterized/dependent types or attributes, modes, structures/reduct inheritance, `expr`, templates, redefinitions, aliases/overloading/`qua`, parameterized registration matching (including `let`/`such` guards), and reductions. Their semantic rules are neither guessed nor erased. Known exclusions and the upstream grammar presentation differences are routed to the owner below.

## Vocabulary, types and facts

`TypVocabulary` supplies distinct unary FOL symbols for object/set, a finite disjoint attribute-symbol set, an exact attribute-to-base graph, and an injective exact-domain symbol-to-declaration-identity graph. `typ_vocabulary(S,V)` checks those carriers and signature arities. Identities retain SRC-02's declaration identity discipline; equal spelling is never a symbol identity. The mathematical graph checks do not authenticate declaration ownership, definitions, imports or the intended core.

`typ_s0_alignment(I,E,R,S,V)` requires the existing exact S0 resolution graph and links its object references to the **same** object-role identity as the vocabulary. It does not extend SRC-02's roles to `set`/attributes/registrations, or implement an enriched source resolver. Issue #16 separately aligns that resolution judgment with the explicit SRC-02/v2 E1 overlay; the vocabulary/object identity discipline is unchanged.

The following are set encodings, not Mizar-evo source syntax:

| Code / judgment | Meaning |
| --- | --- |
| `typ_type(r,L)` / `typ_wf_type(S,V,T)` | Radix symbol and finite signed attribute set, with declared-base applicability. Set representation removes duplicates/order only after explicit resolution; source normalization is deferred. A contradictory attribute chain can be a well-formed mathematical type, but has no inhabitation evidence. |
| `typ_positive(p)`, `typ_negative(p)` | Distinct signed keys. Negative means the classical FOL negation of the **same** predicate; it is never inferred from absence. |
| `typ_fact(t,l)` / `typ_state(S,V,G,W,F)` | Signed fact about a specific FOL term; positive object/set facts and signed attributes only. `W` is finite, all terms are well formed at depth zero in free-ID context `G`, and every fact's subject is in `W`. |
| `typ_requirements(T,A,t,F)` | Exactly the radix fact, every attribute in the full type `T`, and every extra antecedent in `A`, on that same subject. |
| `typ_known_type(S,V,G,W,F,t,T)` | Conflict-free factual classification: every full type requirement is known about that subject. Separate from the inhabitation gate at value-introducing sites. |
| `typ_guard(S,V,G,d,T,t,c)` | FOL conjunction of the complete type guard. Unary applications use `typ_atom(p,t)`; negative attributes use `fol_not`. |

`typ_conjunction` uses a finite enumeration/construction witness starting with truth (`not falsum`). Repeated entries or different enumeration orders may produce different syntax but identical truth conditions. The witness-independence target concerns semantics. It requires neither syntactic canonicalization nor an executable fold.

`typ_universal` constructs `forall (Guard(T,bound(0)) -> body)`; `typ_existential` constructs `exists (Guard(T,bound(0)) and body)`. The body is already scoped at depth one with index zero denoting the subject. No substitution beneath pre-existing binders is hidden. General dependent/multiple binder elaboration remains #14. In particular the existential guard is a conjunction: an implication would admit an unrelated-domain witness.

`typ_core_theory(S,V,B)` requires a closed background theory entailing universal object membership, set-to-object widening and set inhabitation. These express the selected source-base contract (§3.4 and §17.3.4), separately from arbitrary FOL interpretations. They are explicit hypotheses, not axioms asserted by this implementation. No guard is erased, no ZFC model is manufactured, and no consistency/model-existence claim follows. The two-element example is a synthetic FOL interpretation, not a foundation model.

## Obligations, activation and inhabitation

Registration codes carry an identity, kind and exact content. `typ_registration` validates the selected shape; `typ_database` additionally requires unique identities and rejects statically opposed consequents (and opposed existential type attributes). Invalid carriers, unsupported source constructs and fatal conflicts are distinct dispositions.

`typ_obligation(S,V,r,o)` constructs a **closed, unproved** FOL goal:

| Kind | Obligation | Subsequent role, conditional on justified evidence |
| --- | --- | --- |
| Existential | `exists x. Guard(T,x)` | Inhabitation evidence for that full normalized attributed type; no new subject or universal attribute fact. |
| Conditional | `forall x. (Guard(T,x) and AND A(x)) -> AND B(x)` | Single-consequent propagation instances on existing subjects, with every guard retained. |
| Ground functorial | `Guard(T,t) -> AND B(t)` | Attributes on that exact existing application only, once its **full** result guard is already known. Coherence does not establish the result guard. |

Existence, coherence and propagation are separate: the first two are correctness goals; a propagation step is a justified use of a registration plus already known premises. Mere goal generation, successful resolution, ATP output or inclusion in a graph supplies no correctness evidence.

`typ_activation(R,J,imported,P,site,A)` computes only a mathematical eligibility relation. `J` is an **external evidence premise**, not acceptance minted by these definitions. `imported` is the supplied set of registrations actually visible at the site; dependency reachability alone is insufficient. `P` assigns distinct local source item ordinals to exactly the non-imported registrations. `A` contains precisely the evidence-qualified imports and evidence-qualified local items strictly before `site`. An item cannot use itself or a later item. If correctness evidence arrives later, the final pass must still activate the earlier item for subsequent uses; no retrospective use is permitted.

These finite graph checks cannot authenticate the external evidence, prove import completeness or derive registration visibility from the unchanged S0 environment. That connection and evidence/prerequisite admissibility remain #12/#14/#16 inputs. A dependent site whose needed registration is pending/unavailable stays blocked; exhausting the currently active rules is not a final type-error verdict for such a site. A failed proof is not used as a fallback rule.

`typ_justified(S,V,B,A)` states the **semantic hypothesis** that every active registration's obligation follows from the admissible common background `B`. It is not an evidence checker or computable acceptance test. The later evidence interface must justify this hypothesis with an acyclic prerequisite ledger: no registration can prove itself, activate from its generated goal, or rely on an unaccepted/future registration. This draft grants no permission to place such goals into `B`. Foundation satisfiability is separate even if all consequences hold vacuously in an inconsistent `B`.

`typ_inhabitation(S,V,A,T)` requires an active existential for the **exact** normalized attributed type. No subset/superset key matching is added: an existential for `empty finite set` alone does not satisfy the specified registration gate for `empty set`. Bare object/set use their built-in inhabitation contract instead. Other bare-base exceptions from §17.3.4 are unsupported here. Inhabitation does not prove that an arbitrary existing term has the type; a guard proof remains necessary for narrowing. Quantifier encoding and this source use-site inhabitation gate are distinct judgments.

## Closure and correctness

Fix a valid active database `A`, context `G`, finite existing subjects `W` and explicit initial fact set `F0`. `typ_instance` splits each applicable conditional/functorial consequent into single-literal instances `(requirements, conclusion)`. It has **no existential case**. For each iteration:

```
Next(F) = F
        + { object(t) : set(t) in F }
        + { b : (requirements -> b) is an active instance,
                requirements is a subset of F }
```

The plus signs denote set union in this explanatory equation, not new language notation. Instances retain exact subject, attribute identity and polarity. Consequents never manufacture their own applicability guards. Several compatible functorial registrations accumulate attributes; no overload winner, import order or first-rule tie-break is selected. The only built-in widening in this fragment is set to object. An object-guarded rule therefore applies to a known set after widening. Attribute refinement is checked by inclusion of **all** required signed facts. No generic subtype oracle is assumed.

`typ_step` is the exact parallel immediate-consequence relation. `typ_trace` starts at the exact seed and records strict iterations; it can stop at a fixed point or the first conflicting state. `typ_closure` requires a conflict-free fixed point. `typ_fatal` requires a conflicting terminal state (including an already conflicting seed). Adding both polarities on the same syntactic subject is fatal; no explosion, preference, recovery, successful export or truncated-success result is defined. Static opposed consequents invalidate the database before propagation, even if their antecedents would not fire. A conflict discovered only through arbitrary FOL reasoning is outside this syntactic conflict detector, as §17.7.3 distinguishes.

Every possible fact lies in the finite universe
`U = W × {positive object, positive set, both signs of each attribute}`.
Thus `|U| = |W| * (2 + 2 * |attributes|)`. Every strict round adds at least one previously absent fact; a choice of fresh facts injects strict rounds into `U \ F0`. Cyclic implications therefore terminate too. No generated term, arbitrary attribute argument or existential witness can enlarge `U`. This is the semantic termination argument; a defensive timeout/resource limit must report incomplete/blocked, never closure success. The relation is the exact fixed point, independent of scheduling of fair single-rule additions; [#56](../../docs/roadmap.md#assurance-and-composition) must justify the executable scheduling and refinement of #16's Algorithms.

The [targets](type_registration_lemmas.miz) state guard/conjunction/obligation correspondence, obligation existence and witness independence, conditional inhabitation and instance soundness, inflationary monotone steps, finite universe/growth and termination, least/unique closure, conditional closure soundness, common-model exclusion of conflicts, disjoint success/fatal and nonretroactive activation. In particular:

> If an actual interpretation models the explicit background, all active registrations are semantically justified, and the exact seed facts hold under one assignment, every successful closure fact holds under that **same** assignment.

This is conditional on the existing FOL syntax, finite-set and model-theory lemmas (including evaluation totality, binder/assignment agreement and satisfaction clauses). Neither the theorem statement nor a parser observation discharges them. Leastness is completeness only for these finite forward rules; it is not completeness for arbitrary FOL entailment, source type inference, existential search or the full upstream cluster language.

## Representative cases and owner routing

The [examples](type_registration_examples.miz) use synthetic identities/signatures, hand-authored facts and a two-element interpretation. They specify expected judgments without assuming source parsing. See [SRC-03 evaluation and proof status](../../README.md#source-judgments).

| Coverage | Positive / negative expectation |
| --- | --- |
| Types and attributes | Well-formed unary vocabulary and model; set is not universal; negative attribute denotes negation; contradictory type lacks inhabitation; undeclared attribute, malformed polarity, wrong radix, negative radix and wrong declared attribute base rejected. |
| Obligation meaning | True registrations in the example model; false existence/conditional/functor coherence; vacuous functor coherence does not establish its guard. Universal guard retention and existential conjunction have explicit counterexamples to erasure/wrong implication. |
| Existence and activation | Exact attributed existence key, missing evidence, no weakening to another key, bare base exception; no universal facts or existential propagation instance; same/later item inactive, pending evidence inactive, earlier item and visible import active, duplicate positions invalid. |
| Propagation | Chains, all multi-antecedents, multiple consequents, negative antecedents, no inference of negation from absence, unrelated radix blocked, set-to-object widening, finite cycle, full functor guard required, compatible functor facts accumulate, no new subject. |
| Invalid/conflicting input | Empty antecedent/consequent, free/nonapplication functor outside this fragment, duplicate registration identity, static opposed consequents, dynamic and seed conflicts. |

Recipient of these findings: **aabaa, upstream language/processor owner**, through the requested branch audit handoff. No external message, new task queue or upstream edit is made.

| Finding / bounded example | Disposition and owner action |
| --- | --- |
| **T1 — unsupported parameterized clusters** | The pinned §17.4.4 `CyclicIsAbelian` and §17.5.2 `FactorialPositive` examples require parameter type guards, normalized positional identity and matching. This fragment explicitly refuses those source/semantic inputs; a free-variable application cannot pass `typ_registration`. Extend only with explicit parameter guards, identity/substitution and finite instance coverage; no erased-parameter approximation. This is a local support boundary, not a claim of an upstream defect. |
| **T2 — restricted adjective boundary** | §3.3 admits general use-site attribute arguments, while §17.10 forbids argument-list adjectives in registrations. A cluster using the attribute argument-list surface is outside the pinned cluster grammar, even if the corresponding type assertion is legal. Arbitrary-argument saturation has no rule here. Preserve the original excluded input for diagnosis; any future upstream extension needs a new termination argument (§17.7.1). |
| **T3 — presentation differences, no invented grammar** | §17.2's abbreviated block grammar omits parameter declarations while §17.10 includes them; introductory/Chapter 6 examples sometimes omit required labels or conditional `for`. Reproducer: compare the §6.8.4 schematic conditional with §17.10/A.17. Use canonical A.17/§17.10 for syntax and the main chapters for semantics; abbreviated examples grant no alternative grammar. Owner may clarify those examples. No source parser verdict is inferred. |
| **T4 — full source/definition integration unavailable** | `set`, attributed source binders, cluster items, declaration domains and imported registration identities are not represented/resolved by SRC-01/SRC-02 S0. The mathematical vocabulary and activation inputs cannot attest an actual provider or source normalization. #12/#14/#16 must supply that independent connection; #18 must export syntax before elaboration. Modes, structures, reductions and parameterized instances remain unsupported, not approximated by unary keys. |
| **O2/L2/L3/L4** | Require authentic object/set/attribute definitions, source core/dependency artifacts, predicate-parentheses support, type/proof checking and a runtime for execution. See the [prior owner handoff](environment-review.md#owner-handoff-and-obligations) and [#11 check record](type-registration-review.md). No silent repin, foundation model, host inference or upstream patch is supplied. |

[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[attributes]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/06.attributes.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[registrations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
