# Environments and resolution: SRC-02/v2

Issue [#9](https://github.com/aabaa/mizar-evo-formal/issues/9), against the merged [SRC-01/v1 unresolved AST](README.md) (#8). [environments.miz](environments.miz) drafts independent nonrecursive judgments; [environment_examples.miz](environment_examples.miz) contains open expectations; [environment-fixtures.md](environment-fixtures.md) gives concrete occurrence traces and negative designs. [environment-review.md](environment-review.md) records checks and owner findings. [TR-03](../../tracer/resolution-typing.md) supplies draft Algorithm refinements; no executable resolver, host semantics, new parser, upstream change or proof acceptance is supplied.

The specification and syntax tool remain **`22d63fd0673b9b00e589ef4c363f67ca350277ec`**, under [INIT-02/v1 S0](../../docs/supported-fragments.md). Ordinary predicate calls retain the owner-approved, pending parentheses direction described in [SRC-01's review](review.md); it is not implemented at this pin. Both authored files reject there; temporary prefix variants are syntax-clean with unchecked imports. **All definitions/examples are drafted, none type checked, executed as mathematical judgments, or proved.**

## Authority and supported constructs

| Independent clause | Pinned authority | Coverage / limit |
| --- | --- | --- |
| Declaration identity separate from spelling | [§4.6][variables], [§12.1/12.6.2][modules] | Local occurrence identity; frozen external declaration identity plus namespace map. No compiler IDs or ATP mangling used as semantic identities. |
| Lexical scope, variable shadowing, same-scope rejection | [§4.6][variables], [§14.4][formulas], [§15.10][statements], [§16.4.2][theorems] | Explicit `object` quantifier binders and proof `let`, including several single-variable segments. |
| Local label order, uniqueness, visibility | [§15.10][statements], [§16.4/16.5.1][theorems] | Labeled `assume`, assertions and `thus`; only earlier local labels can supply S0 `by` references. Module theorem/lemma labels are tracked for collisions and unsupported nonlocal references. |
| Namespace and dependency inputs | [§12.1–12.3][modules], [§23.3][packages] | Frozen namespace-to-module identity association and explicit dependency DAG. No path search or package loader. |
| Public signatures and explicit re-exports | [§11.2][symbols], [§12.4–12.6][modules] | Abstract supplied artifact interfaces for the fixed core; dependency reachability alone grants no visibility. Source imports/exports remain outside S0. |
| Candidate selection and ambiguity | [§11.2.4][symbols], [§19.4][overloads] | Nearest lexical variable; unique earlier local label; unique visible explicit core-role provider. No import-order tie break or overload algorithm. |
| Equality and inequality identity | [§9.9.2][predicates], [§14.7][formulas] | `Eq` and `Neq` request the same equality identity. Logical negation/encoding and guards remain #11–#14. |

S0 still excludes imports/exports as source constructs, user symbols/notation, qualified/dotted references, overloads/redefinitions, reservations, inferred or dependent types, definitions, registrations, nested proofs, statuses and external citations. A `SrcInput` carrying these via `Unsupported`, `Notation` or `Alternatives` must be refused before resolution; no first-alternative choice. A valid upstream extension is **unsupported**, not invalid merely for being outside S0. Dotted variable/namespace precedence follows [§2.5.3][lexical] when that extension is implemented; this draft does not guess a dotted classification.

`env_variable` and `env_proposition` are **query roles** for distinct AST forms, not a declaration that the upstream language has globally disjoint identifier namespaces. Raw names compare exact nonempty token bytes, case sensitively, without normalization or qualification. This presupposes the SRC-01 name anchor describes an identifier occurrence. Identifier grammar and source-to-AST fidelity remain the external parser/adapter trust boundary, not something `env_name` establishes. E1 is now owner-decided (PR #34): a variable and proposition label may share spelling, including when both are visible. SRC-02/v2 now implements the owner-approved E1 overlay at upstream task-contract revision `f3cf0b613403c4643128dae491b25c4313d18b40`: spelling sharing is legal, lookup stays role-directed, and same-role rules remain. The normative specification/tool pin is unchanged; upstream acceptance is unclaimed.

## Identity and explicit environment

`env_local_id(source_id, occurrence)` is tagged separately from `env_external_id(module_id, declaration_key)`. Locals include the entire SRC-01 bundle/unit identity and node ordinal, so equal spellings, offsets in different sources, or repeated binders do not collapse. External IDs include a frozen module identity and natural declaration key. A spelling, FQN alone, source span or production parser node number never substitutes for an identity. Source/module identities must change with the identified input revision, as required by SRC-01; allocation/authentication is an input obligation, not proved by pairing sets.

`SrcEnvironment` is an explicit second input to `env_resolution(I,E,R)`. It has these fields:

| Field | Exact draft contract |
| --- | --- |
| `syntax_environment` | SRC-01 snapshot carrier; must equal `I.environment`. Equality checks consistency only, not snapshot authenticity or semantic correctness. |
| `modules`, `namespaces` | Finite active module IDs and an exact-domain, injective map to nonempty canonical namespace-path bytes. A frozen module ID is an SRC-01 identity. No two active IDs occupy one path in this snapshot. Path parsing and source-file/FQN authentication are external input obligations. |
| `dependencies` | Finite relation `(importer, dependency)` over supplied modules. Missing endpoints and junk entries are invalid. It is the supplied artifact dependency relation, not an inferred source prelude. |
| `roots` | Explicit base providers for this S0 unit, including any core/prelude. Empty roots never trigger filesystem, package, global-index or implicit-core lookup. |
| `order` | Duplicate-free sequence enumerating exactly `modules`, with every dependency strictly before its importer. Self-edges, cycles, omissions, duplicates and reversed edges fail. Several independent valid orders are allowed; the order never selects a symbol. |
| `reexports` | Explicit whole-namespace republication edges, a subset of `dependencies`. Covers only the namespace-export interface of §12.4; aliases, selective exports and source elaboration are unsupported. |
| `symbols`, `owners` | Finite supplied declarations with an exact-domain owner graph; each ID has its owner's module and natural key. No proof bodies, axioms or acceptance bits are implied. |
| `public_symbols` | Explicit subset of declarations marked public by the supplied interface. Private entries never become accessible through an export path. The source default of public in §12.5 is not a reason to infer missing artifact metadata. |
| `roles` | Finite partial function from supplied declarations to fixed `Object` or `Eq` core roles. Several identities may have the same role; a declaration cannot have both roles. These are **explicit core contract assignments**, not inferred signatures or semantic facts established by the resolver. O2 remains open. |

`env_reach(M,D,a,b)` has a finite nonempty path witness, allowing the zero-edge path at a module. `env_closure(M,D,roots,C)` specifies **exactly** the modules reachable from roots. `env_environment` requires that closure to equal the supplied `modules`; adding an unrelated module is an error, rather than silently broadening the roots. Dependencies include private/transitive compilation needs, so membership in this closure does not grant name visibility.

`env_exported(E,m,d)` requires a public declaration whose home is reachable from `m` through **re-export edges only**, including its own public declarations by the zero-edge path. `env_accessible` takes the union of these interfaces over explicit roots. Traversal through ordinary dependency edges is forbidden here. Reaching the same declaration by two export paths yields one identity, not two candidates. Distinct visible providers for a core role remain distinct candidates. These definitions are for supplied interfaces; their correspondence to authenticated upstream artifact summaries and actual core inputs is unproved. They do not activate logical premises/registrations or declare imported theorems accepted.

## Scope judgments over the unresolved tree

Scope is derived from SRC-01 child slots and order, never from a caller-provided arbitrary lookup table or from overlapping byte ranges. `env_descendant` uses a finite child path, including its starting occurrence. The structural S0 precondition ensures a unique rooted occurrence tree. Node ordinals are postorder storage indices; they **do not** determine declaration visibility. `env_slot` uses child sequence order.

| Declaration | Scope identity | Availability |
| --- | --- | --- |
| Quantifier `Binder` | Its `All`/`Ex` node | The quantifier's body subtree only. All segments in one binder list share that scope. S0 types are `object` and contain no variable references. |
| Proof `let` binder | Enclosing `Proof` node | Subtrees of strictly later proof steps. It does not scope over the theorem's formula or earlier proof steps. |
| `assume`/assertion/labeled `thus` label | Enclosing `Proof` node | Subtrees of strictly later proof steps. It is unavailable in its own formula/justification, and outside this proof. |
| Theorem/lemma label | Unit `Root` | Strictly later item subtrees. It is unavailable in its own proof and cannot be selected by S0's local-only `by` rule. |

A theorem formula and its proof are **siblings**. Its quantified `x` does not bind a proof `x`; a proof must introduce its own `let`. Likewise, quantification inside a proof assertion does not leak into the following justification or later steps ([§16.5.1][theorems]). Binding/proof-skeleton correspondence is a later obligation, not a name-equality shortcut.

`env_declaration_conflict` rejects equal names with the same query role and scope, regardless of reference use. This includes duplicate variables within one quantifier's segment list, repeated proof lets, duplicate proof labels and duplicate module theorem/lemma labels. It also rejects a proposition label whose equal-name declaration is visible at the other declaration, across visible scopes; label shadowing is forbidden by §15.10. Separate proof blocks may reuse a local label when neither is visible in the other. `env_cross_role_conflict` is now explicitly empty and no longer gates `env_resolution`. Cross-role spelling sharing is permitted; same-role uniqueness and no cross-role lookup fallback remain mandatory.

`env_local_candidate(I,u,role,d)` requires equal spelling and lexical availability, then excludes any candidate shadowed by an equal-name declaration in a strictly nested scope. For variables this selects the innermost declaration, including a quantifier inside a proof `let` scope; after leaving that body the outer binding is restored. The same-scope uniqueness check remains mandatory even if no reference uses the name. Labels receive no legal shadowing choice: their collision check blocks the whole resolution. Names in a different query role are never lookup fallbacks.

## Resolution, errors and assurance

`env_reference` enumerates exactly `Var`, `LabelRef`, `Object`, `Eq` and `Neq` rows needing identities. Logical connectives, falsum, parentheses, declaration occurrences and omitted justifications need no symbol lookup. `env_candidate` maps local candidates to tagged local IDs and fixed core-role candidates to external IDs. `env_selected` requires exactly one **distinct identity**, without sorting names, keys, modules or imports.

`env_resolution(I,E,R)` requires structural S0 input, valid explicit environment, snapshot equality, conflict-free declarations and an exact-domain reference graph `R` whose every entry is uniquely selected. No missing/extra mappings or unchecked reference is permitted. It is a **binding-resolution judgment only**. It does not assert source validity/fidelity, typing, core interpretation, premise admissibility, accepted obligations, truth, FOL correspondence or proof. A resolved label names a proposition occurrence; an assertion with an omitted justification still has an unresolved proof obligation. #14/#16 must retain that distinction before using its premise.

The whole-request Tracer must expose these dispositions in this precedence order. TR-03 supplies draft subroutines, not the complete diagnostic/result protocol:

1. Malformed carrier/environment, unknown version, bad dependency order/closure or snapshot mismatch, recovery or diagnostics: **invalid input**, no resolution graph.
2. Preserved unsupported syntax, alternatives, known module-result citation outside local S0, but not E1 spelling sharing: **unsupported/blocked**, no selection.
3. Declaration conflict: **invalid declarations**. Cross-scope label shadowing is an error, even if a nearest-label lookup could return one identity.
4. `env_missing`: supported reference with no candidate; **missing reference**. Later/local-self/out-of-proof references are not repaired with an import or a guessed binder. A bare reference to an earlier module theorem is identified separately by `env_nonlocal_reference` as an unsupported nonlocal citation.
5. `env_ambiguous`: two distinct candidates; **ambiguous reference**, no import-order or key-order choice.
6. `env_resolution`: unique binding graph, **resolution complete; typing/verification deferred; acceptance unset**. It contains no accepted status.

Remaining formal obligations include tag/pair injectivity; finite-path and rooted-tree lemmas; derivation of lexical scope uniqueness; exact closure/order equivalence to a finite DAG; public export-path properties; uniqueness of resolution and invariance under valid dependency-order permutations; and all open examples. No lemma is discharged by a parser run or differential agreement. Core object/equality interpretation, source guards and FOL binding correspondence remain explicit #11–#14 obligations against the reviewed FOL/LIB drafts; source-to-AST assurance remains #15. Algorithms and runtime refinement remain #16/#10/#18.

[lexical]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md
[variables]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[symbols]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/11.symbol_management.md
[modules]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[statements]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
[theorems]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[overloads]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/19.overload_resolution.md
[packages]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/23.package_management_and_build_system.md
