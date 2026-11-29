# Binding and substitution: FOL-02/v1

[Issue #5](https://github.com/aabaa/mizar-evo-formal/issues/5) extends the reviewed [FOL-01/v1 syntax](README.md), without changing its constructors, signature or well-formedness. [binding.miz](binding.miz) contains nonrecursive relational definitions, [binding_examples.miz](binding_examples.miz) contains 47 open expectations, and [binding_lemmas.miz](binding_lemmas.miz) contains 19 open theorem statements. All are **drafted only**: no Mizar-evo source acceptance, evaluated mathematical judgement, Algorithm execution or proof is claimed. The [review report](binding-review.md) records actual syntax observations and deferred checks.

## Authority and scope

Language and tool pin: [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md); research fragment: INIT-02/v1 F0. FOL-02/v1 is an independent mathematical interface revision. It specifies operations on FOL-01 set-coded ASTs, not new source-language binding or substitution syntax. The only imported foundation operation is the owner-reviewed #3 `lib_nat_add` from `foundation.integers`, over the unchanged finite ordinal substrate. Its mathematical/MML correspondence and core assumptions remain those recorded in [LIB-01/v1](../foundation/README.md#authority-and-reuse).

The authoring forms follow [A.9–A.14][grammar], [§9.1][predicates], [§10.3][functors], [§12.3][modules], [§13.4][terms] and [§16.1][proofs]. **Exception already approved by the owner:** ordinary predicate applications retain parenthesized arguments, as in #3/#4, following the pending [PRED-ARG-PARENS direction][parens] at its separate reference revision. This extension is absent from the language/tool pin; it is an explicit syntax blocker, not an invented accepted grammar or a repin. No recursive definitions are assumed: §10.3.3 prohibits definitional cycles. All traversal is specified by finite witnesses with earlier premises.

[§4.6][variables] specifies lexical scope and inner-scope shadowing. [§4.4.1/4.7.3][variables] and [§15.2.2/15.11.2–3][statements] require capture-avoiding expansion using definition-time binding identity. Multiple source `set` assignments are introduced left-to-right (§15.2.2); the simultaneous AST substitution here does not redefine that sequencing. Building definition-time closures and mapping resolved source identities to these ASTs remain source-translation obligations.

[§14.4/14.7.5][formulas] supplies source quantification and typed FOL encodings; [§9.9][predicates] and [§10.12][functors] motivate first-order symbols. These chapters do not select this locally nameless representation or supply a named-source-to-index correctness theorem. This issue makes that independent representation explicit. Typed source guards, name resolution, source shadowing legality, parsing and source-to-FOL correspondence remain later work. Named readings below are mathematical mnemonics, not submitted Mizar-evo source or assertions that shadowing is legal in every source context. The owner handoff in the review report retains these boundaries.

## Scope, identity and free variables

Write `W(S,G,d,s,t)` for `fol_wf_node`, with `s=0` for terms and `s=1` for formulas. It delegates to #4's finite formation derivations. `G` is a finite set of natural free IDs; `d` is the number of available ambient binders. At an occurrence beneath `c` additional quantifiers, `Bound(k)` selects the `k`th nearest binder, with `k<d+c`. Indices below `c` select local binders; indices at or above `c` select ambient ones. Only quantifiers increase `c`; all other constructors preserve it. A subtree must be judged again when moved to another depth.

Canonical binding identity (`fol_alpha`) is **literal AST equality on well-formed nodes of the same sort, signature, context and ambient depth**. Binder names are absent; no bound-name renaming operation is necessary. A consistent mathematical change of bound spelling leaves the index tree unchanged. Free-ID renaming changes identity. Equality on malformed raw sets is not alpha equivalence. This is structural binding identity, with no logical simplification, quantifier permutation or commutation.

`fol_child` selects immediate AST children only. Application arguments contribute in their sequence positions; function/predicate identities, graph keys and bound-index payloads are not children. `fol_occurs(t,a)` means a finite downward path ends at `Free(a)`, allowing a zero-edge path when `t` itself is that leaf. It never ends at `Bound(a)` merely because the serial agrees. Public `fol_fv(S,G,d,s,t,V)` requires `W`, a finite natural context `V`, and exact membership `a∈V iff fol_occurs(t,a)`. Thus the independent FV equations are:

| Node | Free-variable set |
| --- | --- |
| `Free(a)` | `{a}` |
| `Bound(k)`, `False` | empty |
| `App(h,args)`, `Atom(h,args)` | union of FV of arguments |
| `Eq(t,u)` and each binary connective | union of the two children’s FV |
| `Not(p)`, `All(p)`, `Ex(p)` | FV of the child |

`fol_fresh` requires `W`, a natural ID and absence from FV. A natural ID matching a bound index can be fresh. Freshness outside a finite set of IDs and a finite AST exists in the intended infinite natural supply; the theorem is open. FV existence, uniqueness and containment in `G` also remain open. The finite context guard does not prove existence.

## Structural reconstruction and lifting

`fol_rebuild(E,s,c,t,u)` is an auxiliary relation, not a public well-formedness or acceptance judgement. `E` is a finite, single-valued exact-domain graph. Its key is `(local depth, input variable node)` and its value is the inserted output term. Every term leaf uses one graph entry. Applications retain the same head and argument length/order; every formula constructor retains its exact tag and operand sorts. A quantifier rebuilds its body at successor local depth. Inserted outputs are **not traversed again**.

A witness row is `(sort,(local_depth,(input,output)))`. Its child rows must occur strictly earlier at the required sort and depth. The last row is the requested transformation. No self-supporting row, missing argument, wrong sort or changed connective tag can justify a result. The generic relation alone permits arbitrary leaf outputs: each public operation constrains **every** entry of its leaf graph and checks source/target well-formedness. No public operation exports the unconstrained relation as a substitution. Unused graph entries and unused valid witness rows are harmless; there must still be a finite witness for the requested result.

Informal finite-witness justification: induction on row number yields the structural rules; conversely concatenate/reindex premise witnesses and append the conclusion. Finite unions of compatible leaf graphs suffice because an input leaf at one local depth has the same prescribed image. This relies on pair/tag injectivity, constructor separation, finite-sequence/graph operations, ordinal arithmetic and existence/uniqueness of each leaf operation. These are proof obligations, not checked induction or termination proofs.

`fol_shift(S,G,d,n,s,t,u)` shifts all ambient references by natural `n`, with target depth `d+n`. At a leaf under local depth `c`:

- `Free(a)` stays `Free(a)`.
- `Bound(k)` stays unchanged when `k<c`.
- Otherwise it becomes `Bound(k+n)` using #3's `lib_nat_add`.

The traversal starts at cutoff zero; quantifiers increase the cutoff. Hence shifting an entire closed formula preserves its own local indices. Shifting a replacement **term** at root cutoff zero raises all of that term’s ambient references. Source/target guards specify valid results; `BindingShiftExistsUnique` is the still-open substantive existence/uniqueness obligation.

## Simultaneous capture-avoiding substitution

`fol_substitution(S,G,H,d,A,R)` is the admissibility contract. `A` is a finite set of natural free IDs and `R` is a graph with exactly domain `A`. Every image must be a term well formed at root depth `d` over target free context `H`. Every untouched source ID in `G\A` must belong to `H`. `A` may include unused IDs, but their images must still be valid. Missing, extra, conflicting or non-natural entries fail the contract; absence from the declared domain means identity, whereas a missing entry *inside* that domain is invalid. No implicit default or repair is used.

`fol_subst(S,G,H,d,A,R,s,t,u)` requires that contract, source `W(S,G,d,s,t)` and target `W(S,H,d,s,u)`, and rebuilds from local depth zero with these leaf rules:

| Input leaf beneath `c` local binders | Output |
| --- | --- |
| `Free(a)`, `a∉A` | `Free(a)` |
| `Free(a)`, `a∈A`, `R(a)=r` | root shift of `r` by `c` |
| `Bound(k)` | `Bound(k)` |

This is simultaneous substitution: the original `R(a)` is shifted and inserted once; it is never itself substituted by `R` during this operation. For `{0↦Free(1),1↦constant}`, applying to `Free(0)` yields `Free(1)`. Applying the mappings sequentially could yield the constant, which is a different operation.

Capture avoidance follows the intended construction: a replacement bound index `k<d` becomes `k+c`, which refers past the `c` local binders to the same ambient binder; its free IDs remain `Free` nodes. No fresh bound names need allocation. At depth zero an image containing a dangling `Bound(0)` is invalid. At positive ambient depth the same image can be valid and **must** be lifted when inserted under local quantifiers. The draft supports these ambient images rather than silently treating them as closed terms.

Both input/output guards are part of the contract. They do not establish that a result exists for every admissible input. `BindingSubstExists` is the totality and preservation obligation; `BindingSubstUnique` states determinacy. `BindingSubstWellFormed` is explicitly just a projection of the guard. No preservation proof is claimed by writing that guard.

`fol_rename` specializes substitution to images `Free(b)` and requires the identity-extended ID map to be injective on **G**, including untouched IDs. Thus replacing `0` by already surviving `1` is not a renaming, though it is a valid general substitution. A swap is allowed simultaneously. This concerns free IDs only and is separate from alpha identity. A sufficient single-ID freshness condition for `a↦b` is `b∉G\{a}`; no name collision with bound indices exists.

`fol_subst_compose` defines `Q after R` on exact domain `A∪B`: transform every image of `R` by `Q`, retaining `Q(a)` for `a∈B\A`. Overlap is resolved by the first clause, without a disjointness assumption. Its existence and the equation relating two sequential substitutions to one composed substitution are open statements. The composition law requires the lifting/substitution commutation argument for ambient references, in addition to finite graph reasoning.

## Opening and closing a binder

These operations apply to terms or formula **bodies**. They do not remove or insert an `All`/`Ex` constructor themselves. The caller unwraps or wraps that constructor explicitly.

`fol_open(S,G,d,r,s,t,u)` removes the nearest ambient binder: source depth `d+1`, replacement term `r` at target depth `d`, output at depth `d`. At local depth `c`, free leaves remain free; `Bound(k)` for `k<c` stays local, `k=c` becomes `shift(r,c)`, and `k>c` becomes `Bound(k-1)`. Predecessor is expressed by `fol_successor(j,k)`, never truncated subtraction. Opening an outer binder under an inner quantifier replaces index one and leaves index zero intact.

`fol_close(S,G,d,a,s,t,u)` inserts one ambient binder for a natural free ID `a`: source depth `d`, output depth `d+1`. At local depth `c`, `Free(a)` becomes `Bound(c)`, other free leaves stay unchanged, indices below `c` stay local, and indices at or above `c` increase by one. Retaining `G` permits an unused free ID; exact FV of the result omits `a`. Closing is a deliberate binding operation, distinct from free substitution.

Opening a just-closed node with `Free(a)` recovers the node when `a∈G`. Closing after opening recovers the original body only if `a` was fresh in that body. Without freshness, closing would also bind its pre-existing free occurrences. Both inverse laws and existence/uniqueness are open.

## Representative readings and failures

All names in this table are informal mathematical readings; `Free(0)` is named `z` where useful.

| Reading / operation | Canonical AST / expected result |
| --- | --- |
| `∀x. ∃y. x=y` | `All(Ex(Eq(Bound(1),Bound(0))))`; FV empty |
| Shadowing: `∀x. ∃x. x=z` | `All(Ex(Eq(Bound(0),Free(0))))`; FV `{0}`; outer binder vacuous |
| Rename inner/outer bound spellings consistently | same canonical tree; alpha-identical |
| Replace free `z` in the shadowing tree by ambient `Bound(0)` at root depth one | `All(Ex(Eq(Bound(0),Bound(2))))` |
| Insert that ambient term without lifting | result with right `Bound(0)` is rejected by the substitution relation (silent capture) |
| Open outer body `Ex(Eq(Bound(1),Bound(0)))` with `Free(0)` | `Ex(Eq(Free(0),Bound(0)))` |
| Close that free ID again | original outer body, with freshness required for the general inverse |

The 47 open examples also cover FV through functions/atoms, vacuity, all connectives, fresh/nonfresh IDs, non-alpha free-ID changes, malformed alpha operands, simultaneous swaps and noncascading replacement, missing/conflicting/extra maps, non-natural domains, formula or unknown-symbol images, dangling input/images, sort errors, forgotten untouched IDs, renaming collisions, external-reference decrement on opening, closing with ambient indices, wrong local cutoff and changed connective tags. These are mathematical expectations; none is an observed language-tool verdict or evaluated substitution result.

## Proof status and boundaries

The 19 open lemmas state canonical-identity laws, FV existence/uniqueness/containment, fresh supply, shift existence/uniqueness/zero/FV preservation, substitution existence/uniqueness/guarded well-formedness/empty/irrelevance/exact FV, renaming FV, composition existence/law, opening/closing existence/uniqueness and their inverse laws. Each remains unresolved, including simple projections. Open items are isolated from the definition module; they are never imported as proved facts or used to force an accepted status.

Needed background includes #4's constructor and finite-derivation facts and #3's natural-addition properties. Named-source alpha conversion, source shadowing rules, semantic substitution/assignment lemmas (#6), evidence calculus (#7), executable Algorithm refinements, parser fidelity and Tracer correctness are outside this issue. The existing L2 predicate syntax and O2/L3/L4 core/library/checker findings block mechanical acceptance. No new upstream semantic defect is asserted. Runtime unavailability does not block these mathematical drafts; it also does not justify an execution or proof claim.

[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[modules]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md
[terms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[parens]: https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md

[variables]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md
[statements]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
