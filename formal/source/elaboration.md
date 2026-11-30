# Overload, coercion, templates and reductions: SRC-05/v1

Issue [#13](https://github.com/aabaa/mizar-evo-formal/issues/13), building on
the reviewed draft interfaces of [SRC-03](types-registration.md) (#11) and
[SRC-04](definitions.md) (#12). Specification and syntax-probe pin:
**`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. These are independent,
resolved mathematical rule families written in Mizar-evo. They add no source
syntax, S0 node, host semantics, Tracer routine or Checker rule. The carrier
names below are our mathematical encodings, not proposed language constructs.

| Family / authored definitions | Selected scope | Drafted | Mechanically checked | Semantically executed | Proved |
| --- | --- | --- | --- | --- | --- |
| [Specificity and overload](specificity.miz) | SRC-03 object/set radixes, signed unary attributes, conditional-cluster closure; finite-arity ordinary roots in one current-module semantic scope | Yes | Authored syntax rejected; separate prefix copies syntax-clean with unchecked imports | No | No |
| [Coercions](coercions.miz) | Implicit object/set/attribute widening; explicit same-radix attribute `qua`, identity term encoding | Yes | Same syntax boundary | No | No |
| [Template instances](template_instances.miz) | Explicit value parameters of fixed SRC-03 types, arbitrary FOL formula bodies, simultaneous substitution and use guards | Yes | Same syntax boundary | No | No |
| [Reductions](reductions.miz) | Binder-free unary chains ending in a variable or nullary symbol; zero/one pattern variable; guarded, activated, size-decreasing rules | Yes | Same syntax boundary | No | No |

[44 open expectations](elaboration_examples.miz),
[18 open theorem targets](elaboration_lemmas.miz) and
[hand-reasoned fixtures](elaboration-fixtures.md) accompany the families.
Actual commands, counts, limitations and implementer self-review are in
[elaboration-review.md](elaboration-review.md). A syntax-clean transformed
copy neither accepts its authored original nor checks imported mathematics.

## Authority and exclusions

| Rules | Pinned independent authority | Deliberate boundary |
| --- | --- | --- |
| Type closure, preorder, vector comparison, unique maximal root, equivalent-root ambiguity, declaration conflicts | [Chapter 19 §§19.1–19.2.3, 19.4.1–4][s19]; [§17.7.1][s17] | No structure/submode hierarchy beyond set-to-object, `expr`, imports/shadowing priority, aliases or `redefine` families |
| Legal widening and identity encoding | [§§19.2–19.3.1][s19], [§13.8.7][s13] | No `reconsider` narrowing, structure/inherit paths or reduct functions; no implicit numeric conversion |
| Explicit value parameters, scope, symbolic body and use constraints | [§§18.2.1, 18.2.5–6, 18.10.1/5][s18]; [§4.7][s04] | No type/bounded-type parameters, pred/func schema symbols, inferred actuals, scheme lookup or parameterized declaration allocation |
| Guarded equality, orientation, traversal, pattern/guard/FQN priorities | [§§17.6.4, 17.9.4][s17]; guard ordering [§19.2.3][s19] | No branching/binder terms, multi-variable patterns, general pattern-correspondence construction, `identify` or ATP-selected rewrite strategy |

In particular, the pin requires unique **syntactic** inheritance paths for
implicit upcasting. Renamed/multiple paths lower to distinct reduct terms,
and attributes on one view do not transfer to another ([§13.8.7][s13],
[§18.10.2][s18]). This draft refuses that entire family; the identity coercion
relation must never be reused to erase a structure view. Likewise omitted
template inference compares mode-unfolded **declared** types without cluster
expansion, before overload comparison; non-template priority applies only to
equivalent expanded signatures (§§18.2.7/19.6.1). Neither feature is silently
approximated by the ordinary-root/value-instance rules here.

The §19.3.2 illustrative `reconsider` example describes a less attributed
type as narrowing. This draft relies only on the explicit §19.2.3 preorder
and §19.3.1 widening rule; it supplies no interpretation of that example and
no `reconsider` relation. No specification amendment or new upstream defect
is asserted. Full schema-parameter substitution and general reduction
correspondences require further specification review before extending scope.

## Specificity and complete ordinary-root resolution

`spc_closure(S,V,R,T,H)` starts from **all** radix and signed attribute
requirements of T on the fresh mathematical marker `Free(0)` and uses the
SRC-03 finite, conflict-free fixed-point relation. R contains only conditional
registrations, externally authenticated as active and visible at this site.
Ground-functorial facts cannot influence a type-level comparison. Missing
negative facts remain unknown. A contradictory closure does not succeed.

`spc_le(T,U)` requires radix compatibility and inclusion of **U's closure** in
**T's closure**. It compares both closures, not the raw written attribute
counts. Strictness is one-way `le` without the converse. Reflexivity is
conditional on a successful closure; transitivity and semantic guard
preservation remain open targets. Distinct types can be equivalent; there is
no raw-expression antisymmetry claim. Object/set guard meanings depend on
the SRC-03 core theory and justified registrations, not a host oracle.

A candidate record stores root identity, category/name, parameter vector and
an opaque result contract. This is a projection of an externally checked
declaration; validating its mathematical result contract is outside overload
comparison. `spc_catalog` requires a finite **complete earlier prefix** of
ordinary declarations in one semantic scope, unique identities, and rejects
duplicate raw argument signatures for the same name/category regardless of
return contract. The external source adapter/resolver must justify that this
prefix contains every eligible declaration, excludes future/private/out-of-scope
declarations, and carries the checked typing/definedness/inhabitation gates.
These facts do not follow from catalog shape. Imports and lexical precedence
are outside this selected scope rather than treated as arbitrary tie-breaks.

`spc_candidates` collects **exactly all** matching name/category/arity rows.
`spc_viable` requires successful argument-type closure and collects **exactly
all** componentwise compatible roots. `spc_maxima` retains every root for which
no viable root is componentwise at least as specific in every position and
strictly more specific in at least one position. On well-formed compatible
closed vectors, this is `spc_vector_le` in one direction and not in the reverse.
Each comparison uses the same frozen R. O13 has (A,O) uniquely beat (O,O)
for arguments (A,O), with equality in the second position; O11 retains the
incomparable (A,O)/(O,A) control. Resolution exposes both viable E and maximal M:

- E empty: no matching definition, with well-formed/conflict-free arguments.
- M singleton: a selected root identity, conditional on complete inputs.
- At least two roots in M: ambiguous, including equivalent closures.
- Catalog conflict, contradictory argument closure or malformed vector: no
  resolution derivation; do not relabel as no-match or successful selection.

There is no return-based, declaration-order or first-success tie-break.
O09 and `SpcNoLostCandidate` require the losing/alternative lookup rows too.
Deleting a row from both U and the result can evade this mathematical check;
source-prefix completeness remains a separate authentication obligation.
Selection identifies a declaration; it accepts no theorem, call or obligation.

`SpcResolutionExists` states existence of E,M from an explicit `spc_catalog`,
`spc_database`, natural arity and `spc_closed_vector` of arguments. The last
premise includes well-formedness and successful conflict-free closure of every
argument type; database shape alone does not guarantee it. No selected root or
resolution derivation is assumed. Finite subset construction and extensionality
are inherited mathematical obligations: C is a subset of finite U, E of C,
and M of E. No extra candidate-closure premise is needed for existence of
these sets: a parameter type without successful compatible closure cannot
pass `spc_vector_le`. `SpcResolutionUnique` states that identical frozen inputs
determine identical E,M. This is uniqueness of result sets, including empty
no-match and multi-root ambiguous results, not a promise of a unique root.
`SpcFiniteOutcome`, `SpcUniqueSelection` and `SpcNoLostCandidate` retain their
separate outcome, singleton-selection and exact-candidate coverage targets.
All remain open, including inherited closure/preorder facts needed for the
outcome argument; no mechanical existence or uniqueness proof is claimed.

## Coercions retain the term and change dispatch

`coe_implicit(T,U,t,u)` requires `spc_le(T,U)` and a well-formed term with
`u=t`. This covers attribute loss/closure consequences and the selected
set-to-object widening. `coe_qua` further requires the **same radix**, selecting
the precise supported cluster-based `qua` family. Its absence for a different
radix means outside this `qua` fragment, not that the full language forbids it.
Reverse strict narrowing is refused. `coe_use` additionally requires known
facts classifying actual t at T; comparison of type expressions alone cannot
type an arbitrary term. Authentication of those facts remains external.

After `qua U`, subsequent dispatch starts from U, with its own closure.
It must not reuse T's stronger closure as the selected type. The original
proof-context facts about t are not erased, but they do not change the explicit
dispatch view back to T. Coercion adds no axiom and proves no validity goal.
The open `SpcGuardSound` target justifies the supported widening under actual
models of the core/registration background. A future generator must retain
the static validity obligation and all supporting prerequisites.

## Capture-safe explicit value templates

A `TplSchema` contains n explicit value parameters, an exact vector of their
fixed normalized types, a constraint formula and a body formula over free IDs
`0..n-1`. The schema's local quantifiers use FOL-02 de Bruijn binding.
Undeclared free IDs are invalid. This fragment covers value-parameterized
formula instances only; it allocates no fresh parameterized definition and
does not encode a schema functor as a domain object.

`tpl_instance` checks the exact-domain substitution graph and instantiates
constraint and body **simultaneously** using `fol_subst`. Actuals are inserted
once, with their ambient bound indices shifted under each local binder. The
ambient-depth interface is for mathematical capture controls; source proof
integration must authenticate binder identity and lower it to this interface.
Missing, surplus or conflicting actual keys and ill-scoped actuals refuse.
Symbolic parameter scope is represented by the exact free context; this does
not by itself check module visibility or the §18.2.6 block restrictions.

At depth zero, `tpl_pending` records a guard for **every** actual plus the
instantiated constraint on the exact key domain `n+1`. It does not install the
body as an axiom. `tpl_usable` additionally requires an external exact schema
receipt J (symbolic declaration/body verification, visibility, source/static
gates including attributed parameter-type inhabitation) and already discharged
formulas E at the use site. No such receipts are produced here. E membership
without authenticated provenance is not proof. No later use repairs a missing
declaration gate, and no pending use constraint discharges itself.
The exact-AST use-guard boundary and required future evidence adapter are
specified in the [guard evidence contract](#guard-evidence-contract).

`tpl_meaning` states a separate model-level contract: under every assignment
of typed parameter values satisfying the constraint, the body holds.
`TplInstanceSound` assumes this contract and truth of **all** instantiated
guards/constraints under a valid model and assignment. Its conclusion is
conditional truth of the instance; J membership alone is insufficient.
Soundness of symbolic source checking, body-to-FOL correspondence and receipt
authentication remain separate targets. No type-actual inhabitation rule is
invented: type parameters are excluded rather than instantiated vacuously.

## Guarded reduction and specified strategy

`red_chain` is a finite occurrence spine from root to leaf, with unary
applications internally and a free variable or declared nullary function at
the leaf. This is a strict subset of ordinary FOL terms. The spine length is
the resolved term-AST size for this fragment. A `RedRule` has a nonempty FQN
byte key, zero or one pattern variable, LHS/RHS, the variable's type (if any)
and a `such` formula. The LHS uses exactly the declared variable context;
RHS variables stay in that context. There is at most one occurrence of the
variable in either chain, so no duplication can hide inside a smaller RHS.
RHS must be **strictly smaller** before substitution. Same-size structural
sorting never justifies registration, and direct/inverse cycles cannot both
be registered. Rank preservation under substitution is an open proof goal.

`red_goal` generates the closed guarded equality
`forall params. (type_guard & such) -> LHS=RHS` in the old signature. Its
existence does not activate a rule. `red_applicable` requires an externally
authenticated active receipt in J, one shared exact substitution for both
sides, and discharged type/attribute and `such` guards in E. Only literal
truth needs no `such` evidence. Receipts also carry declaration typing,
definedness, reducibility, prerequisite, visibility and order obligations.
The same source/staged obligations as SRC-03/04/06 must be authenticated by a
future integration; opaque set membership is not a new evidence checker.

### Guard evidence contract

The existing relations retain **exact formula-AST membership** in E.
`typ_conjunction` permits enumeration permutations and repetitions of the
same fact set, so `typ_guard` is not a canonical formula constructor.
`red_applicable` existentially chooses `red_goal`'s guard and its substitution:
either permitted conjunction order already in E can witness applicability.
Membership of all individual atom formulas alone does not supply a conjunction
AST in E. For templates, `tpl_pending` can choose either order, but a **fixed**
pending graph O stores a particular AST at each parameter key. `tpl_usable`
requires exactly those formulas in E; a different order alone fails that O.
These are representation limits of the drafted relations, not evidence that
a required type fact is false or absent. No invariance for arbitrary E follows.

Future supported integration must satisfy an explicit, independently justified
**evidence-adapter soundness and completeness premise**. Its semantic input
contract is correspondence to the complete required typed facts, rather than
equality to a mandatory guard AST:

- For each matched reduction variable or template actual t at declared type T,
  take the full F from `typ_requirements(T,fol_zero,t,F)`. Every radix and
  every signed attribute fact a in F must have authenticated support for its
  `typ_fact_formula(a,p)`, at the **exact source site, free/binder context,
  assignment/substitution and model stage** of that use. A positive fact never
  supplies its negative, nor does unknown mean false. Support may use an
  independently justified SRC-03 type closure/core consequence, with all its
  active earlier registration and context assumptions; raw closure/table
  membership alone is insufficient.
- Soundness must justify each exposed guard AST from all those supported
  facts through its `typ_conjunction` witness and capture-safe substitution.
  Preserve the full transitive prerequisite origins, including core, typing,
  registration, declaration and stage dependencies. Reordering or repeating
  leaves must neither drop origins nor admit unsupported facts. A missing
  required fact with no justified derivation blocks use; matching, a receipt,
  or a pending guard cannot produce that support.
- Completeness for each supported demand must expose a suitable exact guard
  formula in the supplied E whenever the whole required fact set has such
  support. For a reduction, expose a guard/substitution witness allowed by
  `red_goal`/`red_applicable`. For an already frozen template O, expose the
  particular guard AST at **every** parameter key. This need not enumerate
  all possible conjunction ASTs. Equivalent ordering of complete fact support
  must not become a false missing-type-evidence outcome. If support is complete
  but the demanded AST is unavailable, that is a representation/adapter
  mismatch and blocked integration, not a missing fact or accepted use.
- Discharge the instantiated reduction `such` condition and template constraint
  separately, with their own full origins at the same site/context/assignment/
  stage. Preserve exact constraint key n and every guard key in O. Only the
  existing literal-True reduction exception needs no `such` evidence. Type-fact
  correspondence never substitutes for these conditions or for authenticated J.

This premise is a future integration obligation, not an implemented producer,
data structure, canonicalizer, ATP equivalence search or proved acceptance
rule. Until independently discharged, the present exact-AST membership results
say only what the given E/O express. T11/R15 distinguish order permutations
and representation mismatches; T12/R16 genuinely omit +A with no independent
derivation. All are mathematical fixtures/open expectations, not executions.

### Fixed reduction strategy

For fixed active A, closure database R, receipts J and site facts E:

1. Match every applicable rule at the redex; discard unavailable side conditions.
2. Retain pattern-subsumption maxima: r is pattern-more-specific when a
   substitution of s's variables yields r's LHS, without the converse.
3. Among these, retain guard-specificity maxima. In the one-variable fragment
   equivalent matching patterns have the unique variable correspondence;
   ground patterns have no corresponding variable. Missing correspondences
   are incomparable. `such` is never a specificity input.
4. Select the lexicographically least FQN among remaining equal/incomparable
   rules. `red_name_less` compares exact byte sequences including prefixes;
   canonical source module/label encoding and unique FQNs are external gates.
5. `red_step` chooses the deepest applicable occurrence and rebuilds every
   ancestor unchanged. A unary chain has no competing sibling, so this is
   precisely the restriction of **leftmost-innermost** traversal.

At one unary-chain redex, matching patterns are comparable by subsumption:
their head strings must be prefixes of that same chain. Thus pattern maxima
are equivalent, or a ground pattern wins. This is why the staged maxima here
implement §17.6.4's pattern-first rule without choosing an interpretation of
mixed, multi-variable pattern correspondences outside the fragment. Guard
strictness is the one-position restriction of §19.2.3, not a total ordering.

`red_normalize` records the complete finite sequence and every rule FQN,
ending only when **every** occurrence has no applicable rule. There is no fuel
success, import-order priority, arbitrary ATP orientation or reverse rewrite.
Termination, deterministic step/normal-form uniqueness and denotation
preservation are **open** targets. `RedStepSound` explicitly assumes a valid
interpretation/assignment, truth of every discharged site fact and universal
validity of every active rule's guarded equality. Neither ATP success nor
receipt shape establishes these hypotheses. This is strategy normality,
not confluence or canonical equality across rule/evidence changes.

## Obligations and integration

All 18 theorem targets remain open. Foundation finite-graph/tag facts,
FOL substitution and model lemmas, SRC-03 closure correctness and SRC-04
declaration gates are also drafts, not accepted premises. In addition to the
named targets, source integration must establish complete lookup/negative
alternatives, parameter/binder identity, typed/static/declaration validity,
strict site order, exact prerequisite closure and authenticated origins.
Full family extensions above are unsupported, not silently sent to production.

This revision adds no execution route to #16/#17/#19/#22. A future consumer
must version the supported resolved interface and preserve complete pending
reference obligations; S0 continues to refuse these source constructs.
Follow-ups to #23/#24 are conditional on later SRC-05 support and add no S0
gate or dispatch dependency. Any production comparison must use the justified
complete `B |= All(P) -> All(R)`
direction. Agreement, timeout, unknown, unsupported, ATP output and syntax
acceptance establish no semantic verification or original theorem proof.

[s04]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md
[s13]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
[s17]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[s18]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md
[s19]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/19.overload_resolution.md
