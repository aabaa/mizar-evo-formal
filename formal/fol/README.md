# First-order abstract syntax: FOL-01/v1

[FOL-04/v1 evidence](evidence.md) (#7) extends the binding/model interfaces
with draft explicit-premise replay rules, equality and ordered-hint RUP.
[Hand-reasoned examples](evidence-examples.md) and nine open soundness targets
do not constitute executed checks or proofs; checker implementation is deferred
to #25. See the [self-review](evidence-review.md) for actual syntax observations.

[Issue #4](https://github.com/aabaa/mizar-evo-formal/issues/4) implements the syntax portion of F0 in [INIT-02/v1](../../docs/supported-fragments.md). The independent definitions are in [syntax.miz](syntax.miz); [examples.miz](examples.miz) contains 57 **draft expectations**, including malformed mathematical ASTs. Both files are **drafted only**. No Mizar-evo parser/checker has accepted either file, no reference algorithm has run, and no theorem has been proved. Mechanical acceptance is a separate milestone; see the [review record](review.md).

## Authority and authoring language

The language reference is upstream [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md), unchanged from #2. These are original definitions of mathematical objects, not a copy of SurfaceAst, TypedAst, reflected `expr`, production UIDs or elaborated syntax. FOL-01/v1 is a mathematical interface revision, not a new source-language fragment or a parser export schema. Source ASTs remain #8's responsibility.

The authoring forms follow [A.5/A.9/A.10/A.12–A.14][grammar]: structures and named fields ([§5.2][structures]), labeled nonrecursive `func ... equals` and `pred ... means` definitions ([§9.1][predicates], [§10.3][functors]), finite set enumerations and structure construction ([§13.3–13.4][terms]), and formulas ([Chapter 14][formulas]). The example file uses relative `import .syntax` ([§12.3][modules]) and `open theorem` ([§16.1][proofs]); an open item records an unsettled expectation, never an accepted axiom or a verified theorem. There are no placeholders disguised as proofs.

[§10.3.3][functors] prohibits cycles through `func`, `pred`, `mode` or `attr` definitions. Accordingly, the mathematical inductive rules below are implemented by **finite derivation witnesses**, using only nonrecursive definitions. No assumed datatype, inductive-definition command, recursive predicate, promoted algorithm, MML import, numeric notation or higher-order inference is needed. Syntax recognition and type correctness of these concrete authoring forms still require a checker run; a manual grammar comparison cannot establish them.

## Mathematical background and representation

The intended background is classical extensional set theory with empty sets, pairing and the usual finite-set reasoning. Its binding to actual Mizar-evo core artifacts is an unresolved dependency, not a newly selected foundation. In particular, #2's [owner finding O2](../../docs/parser-boundary.md#owner-handoff) about `object`/`set` and core inputs remains open. All AST payloads, IDs, graphs and derivation entries here are ordinary sets; `FolSignature` is a record with four set-valued fields. No claim that a structure is a subtype of `set` is used.

The following auxiliary definitions are explicit in `syntax.miz`, so a library function named `Nat`, `FinSequence`, tuple, or lookup is not silently assumed:

- `fol_pair(x,y)` is the Kuratowski pair `{{x},{x,y}}`.
- `fol_natural(n)` says that `n` is a transitive set of transitive sets, membership on its elements is irreflexive and total, and every nonempty subset has both a membership minimum and maximum. In the intended background these are precisely the finite von Neumann ordinals. This characterization and its closure under successor are not mechanically proved here. `fol_zero`, `fol_one`, `fol_two`, `fol_three` are explicit finite enumerations.
- `fol_successor(n,m)` says that both are natural ordinals and `m = n ∪ {n}`, expressed by membership, with no recursive functor or comprehension.
- `fol_graph(R,A)` requires all domain members to be sets, requires every entry to be an encoded pair whose first component lies in `A`, and requires exactly one set-valued output for each member of `A`. It permits no extraneous entries.
- `fol_sequence(R,n)` is such a graph with domain the natural ordinal `n`. Indices are zero-based; the empty sequence is the empty set. `fol_value(R,i,x)` is graph membership, not a defaulting or partial lookup function.
- `fol_finite(A)` requires a finite sequence whose range is exactly `A`. Duplicate enumerated values are harmless; all members must be sets. `fol_context(G)` further requires every member of `G` to be a natural ordinal.

A sequence is an ordered mathematical value, even though its graph is represented by a set. Serialization and duplicate wire entries are outside this interface. Malformed graphs, including conflicting outputs, holes and extra entries, fail the graph condition.

## Signatures, identity and arity

A signature `S = (F,P,af,ap)` has finite sets of function and predicate identities and arity graphs with **exact** domains `F` and `P`. Every arity is a natural ordinal, including zero. Constants are nullary function applications; nullary predicates are allowed. The empty signature is allowed.

Function identity with serial `n` is `fol_pair(fol_tag_function_symbol,n)`; predicate identity with serial `n` is `fol_pair(fol_tag_predicate_symbol,n)`. These two tags extend the singleton tower after all AST constructor tags. Symbol IDs therefore cannot be confused with variable or other AST node codes. Only natural serials may be registered. Thus the two kinds are disjoint even when their serials agree. Identities are set values supplied explicitly with the signature; a spelling, arity, overload candidate or production UID is never an identity. The two arity graphs are total and single-valued, so an identity cannot have two arities in one signature. Arity is signature data, not an extra field in each application node.

Serial allocation is local to an explicitly supplied signature. No allocation algorithm or canonical mapping from source declarations is claimed. Later source resolution must supply an explicit map with provenance, distinguishing genuinely different declarations and preserving any required shared identity. The source-language facts about symbol identity, redefinition and qualification ([§9.6/9.9][predicates], [§12.1][modules]) do not by themselves define that map.

## Constructors and independent formation rules

The notation in this section is mathematical notation, **not additional Mizar-evo grammar**. `T(S,G,d,t)` and `W(S,G,d,p)` mean a term and formula well formed at ambient binder depth `d`, with allowed free-variable IDs `G`. They correspond to `fol_wf_term` and `fol_wf_formula`. They require `fol_signature(S)`, `fol_context(G)` and natural `d` in every case.

| Mathematical constructor | Mizar-evo functor | Formation condition |
| --- | --- | --- |
| `Free(a)` | `fol_free(a)` | `a ∈ G` |
| `Bound(k)` | `fol_bound(k)` | natural `k < d` |
| `App(f,args)` | `fol_app(f,args)` | `f ∈ F`; `args` has length `af(f)`; every argument satisfies `T` at the same `G,d` |
| `Atom(p,args)` | `fol_atom(p,args)` | `p ∈ P`; `args` has length `ap(p)`; every argument satisfies `T` at the same `G,d` |
| `Eq(t,u)` | `fol_eq(t,u)` | both operands satisfy `T` at the same `G,d` |
| `False` | `fol_false` | no premises |
| `Not(p)` | `fol_not(p)` | operand satisfies `W` at the same `G,d` |
| `And(p,q)`, `Or(p,q)`, `Imp(p,q)`, `Iff(p,q)` | `fol_and`, `fol_or`, `fol_imp`, `fol_iff` | both operands satisfy `W` at the same `G,d` |
| `All(p)`, `Ex(p)` | `fol_all(p)`, `fol_ex(p)` | body satisfies `W` at `G,d+1` |

These are the only formation rules. The intended syntax is their finite inductive closure. Raw candidates are arbitrary set codes; being constructible by a coding functor does not imply well-formedness. A formula cannot serve as a term or argument. A term cannot serve as a formula. Application heads are fixed registered identities, never variable terms, formulas, function-valued objects or schema variables. Quantifiers bind individual variables only.

Each constructor has a distinct tag: successive singleton towers starting at the empty set, in order `free, bound, app, atom, eq, false, not, and, or, imp, iff, all, ex`, followed by the two symbol-kind tags. Every node is a pair of tag and payload. Binary payloads are ordered pairs; `app` and `atom` pair an identity with an argument graph. `false` has exactly the empty payload. The tag towers are distinct finite sets; they are not calls to a numeric library. Constructor injectivity and disjointness depend on the ordinary pair and tag properties; those lemmas remain unproved mechanically.

`fol_atomic` includes well-formed predicate applications and equalities, and excludes falsum. `fol_sentence(S,p)` is exactly `W(S,∅,0,p)`. A free formula can be well formed relative to `G` without being a sentence. Equality is a dedicated constructor and needs no signature entry. This issue specifies its syntax only: [FOL-03/v1](semantics.md) (#6) drafts interpretation as identity; equality evidence/axioms remain #7. No equality axiom is added here. `True` and inequality need no additional constructors (they can later be defined using `Not(False)` and `Not(Eq(...))`). No reductions or logical equivalences are built into AST equality.

## Binder invariants

This is a locally nameless representation: free variables have stable natural IDs; bound variables use de Bruijn **indices**, with zero denoting the nearest enclosing binder. Quantifiers store no name. Every quantifier increases the depth by exactly one for its whole body; connectives, equality, atoms and applications preserve depth. Every bound index must be smaller than the depth at that occurrence. Reusing a subtree at another depth requires a fresh well-formedness judgement at that depth.

At depth zero a bound index is invalid. Under `All(Ex(Eq(Bound(1),Bound(0))))`, index one refers to the universal binder and zero to the existential binder. A `Free(0)` remains free under either binder; it is unrelated to `Bound(0)`. Vacuous binders are permitted. A judgement at positive ambient depth describes a fragment with that many external binders; a top-level sentence always uses depth zero and an empty free context.

Named source binders and alpha-renaming do not enter this interface. Consistent renaming of bound source names should eventually yield the same index tree, but that correspondence is not proved here. The [FOL-02/v1 extension](binding.md) (#5) drafts free-variable sets, canonical binding identity, lifting, renaming, opening/closing and simultaneous capture-avoiding substitution on this unchanged interface. [FOL-03/v1](semantics.md) (#6) drafts model semantics and consequence on that interface, with open substitution targets and an explicit conditional account of source guards. Substitution must preserve these indices and distinguish free IDs from bound indices; no naive textual substitution is supplied.

## Finite-witness definition

A judgement code is `fol_pair(sort,fol_pair(d,node))`, with sort zero for terms and one for formulas. A derivation is a finite sequence `D` of length `k+1`, with a designated last index `k`. Every row must be a judgement at a natural depth and satisfy one of the formation rules. Each premise must occur at an index **strictly less** than that row, with the exact required sort, depth and node; `fol_prior` expresses this. For quantifiers the premise depth is the successor, although its row index is smaller.

`fol_wf_term` and `fol_wf_formula` require a valid signature/context/depth and the existence of such a derivation ending in the requested judgement. This is a first-order existential definition over finite set-coded data. Its definitions have no dependency cycle. Unused earlier rows and repeated valid judgements are allowed. They cannot justify an invalid last row because every row is independently subject to a formation rule.

Informal justification: induction over the finite row indices shows that every row belongs to the inductive closure above. Conversely, concatenate finite witnesses for the premises, then append the conclusion, to witness any formation rule. Empty argument lists require no premises. This argument requires finite-sequence concatenation/reindexing and the ordinal facts listed earlier; it is **not a mechanically checked equivalence or induction theorem**. Formal proofs of this equivalence, constructor disjointness/injectivity, and preservation properties remain obligations. No recursive syntax was introduced to bypass those obligations.

`ExplicitWitness` in `examples.miz` supplies three concrete rows for `All(Eq(Bound(0),Bound(0)))`: term at depth one; equality at depth one; universal formula at depth zero. `SelfSupportingWitnessInvalid` and `DepthMismatchWitnessInvalid` rule out circular and incorrectly scoped witnesses.

## Examples and scope limits

The example file defines a finite signature with serials zero, one and two of each kind, with corresponding arities. Its 57 open assertions cover valid/empty signatures, distinct kinds, finite ordinals, constants, nested applications, nullary predicates, equality, falsum, all connectives, both quantifiers, nesting, vacuity and free variables. Negative assertions cover unknown/wrong-kind symbols, wrong arities, malformed argument graphs, sort errors, dangling/off-by-one/non-natural indices, invalid free contexts/depths, open formulas used as sentences, unknown tags/payloads, invalid arity tables and forged witnesses. Each has a local comment explaining the expected result. They test mathematical candidates, not malformed authoring-language source.

[§9.9][predicates], [§10.12][functors] and [§14.7][formulas] motivate this FOL vocabulary. This issue does not translate source expressions or prove correspondence. In particular, the typed quantifiers in §14.7.5 require guards; our untyped `All`/`Ex` do not erase them by assumption. Membership could later be an explicitly selected predicate identity; no set-theory predicate, axiom, core guard, partial-functor encoding, type system or overload resolution is silently installed. Higher-order terms, lambda binders, reflected syntax, source notations, parsing, semantics, substitution, proof evidence and Tracer execution are outside FOL-01/v1.

[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[terms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[modules]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md

[ASSURE-03/v1](../../checker/README.md) (#25) drafts the independent RUP-first checker, [exact occurrence/encoding and FOL evidence relations](encoding.miz), and [five open composition targets](sat_evidence_lemmas.miz). The nine original evidence targets and 52 hand groups are unchanged; execution and proofs remain blocked/open.
