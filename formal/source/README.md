# Source syntax: SRC-01/v1.1

Issue [#8](https://github.com/aabaa/mizar-evo-formal/issues/8), fragment [INIT-02/v1 S0](../../docs/supported-fragments.md). Language and syntax-probe tool pin: [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md). The independent mathematical definitions are in [syntax.miz](syntax.miz); [examples.miz](examples.miz) contains open expectations. [Fixtures](fixtures.md) are hand-authored, independent of any parser. [Self-review](review.md) records actual checks and blockers.

**Drafted only.** Authored Mizar-evo syntax acceptance is blocked at the unchanged pin by the previously reported parenthesized-predicate issue L2. No definition or example has been type checked, evaluated by Tracer, or proved. Temporary syntax-localization copies, if reported in the review, do not change this status.

## Authority and three syntax layers

Appendix A normalizes grammar; the chapters supply scope and semantic rules. These citations all refer to the pinned revision, never the current upstream branch.

| Independent surface family | Pinned correspondence | S0 selection |
| --- | --- | --- |
| Exact bytes, raw chunks, comments and lexical inputs | [Chapter 2 §§2.1–2.6, 2.9–2.10][lexical], [A.2][grammar] | UTF-8 source, ASCII code, Unicode comments; fixed core syntax environment; retain whitespace, comments, BOM and original CRLF bytes |
| Type occurrence and explicit binder segment | [§3.3][types], [Chapter 4 §§4.2/4.6][variables], A.3/A.4/A.14/A.15 | Written `object` only; one variable in each explicit `be`/`being` segment; one or more comma-separated segments |
| Variable term and explicit parentheses | [§13.1.1/13.1.3][terms], A.13 | Unresolved variable spelling; separate parenthesis occurrence |
| Equality, inequality, falsum, connectives, quantifiers | [§§14.1–14.6][formulas], A.14, [B.3][precedence] | `=`, `<>`, `contradiction`, `not`, `&`, `or`, `implies`, parenthesized `iff`, unrestricted `for ... holds`, `ex ... st` |
| Proof steps and justifications | [§§15.1/15.3/15.4/15.8/15.10][statements], A.15 | Explicit `let`; single labeled `assume`; labeled formula assertion; `thus` with explicit formula and optional label; omitted justification or nonempty explicit local `by` list |
| Named items and proof blocks | [§§16.1–16.4][theorems], A.15/A.16 | Unmodified named `theorem`/`lemma`, with omitted justification or `proof ... end`; flat proof steps |
| Unresolved notation and alternatives | §2.5.3, §14.2/A.14; [parser-boundary O3](../../docs/parser-boundary.md#owner-handoff) | Carriers preserve the syntax; these extensions cannot enter S0 translation |

The raw chunk classes and set encodings below are **our representation**, not new Mizar-evo grammar. They do not replace the active-lexicon/longest-match rules. A successful structural predicate does not even establish that a chunk tagged `code` is a legal token.

1. **Surface/unresolved syntax (this issue):** exact bytes, syntactic grouping and occurrence identity; names and notation remain spellings with token references. `Neq` is distinct from `Not(Eq)`, `be` from `being`, and written parentheses from their contents. No free/bound index, overload root, type identity or premise ID is installed.
2. **Resolved syntax (#9 onward):** a separate result may link a reference occurrence to a binder/declaration identity and carry type/core identities. It must retain a provenance map back to this tree. No resolved-syntax datatype or lookup algorithm is claimed here.
3. **FOL ([FOL-01/v1](../fol/README.md)):** mathematical symbol identities, free variables and de Bruijn indices, without source spelling/grouping. These are not surface node IDs. Guarded quantifier translation, inequality rewriting and proof-context transformations require the later correspondence rules; `object` guards are not erased by this AST design ([§14.7.5][formulas], [§15.11][statements], [FOL-03 guard boundary](../fol/semantics.md)).

## Stable independent input contract

SRC-01/v1.1 is a mathematical contract over finite sets, not a JSON format, parser export schema or execution API. #10/#18 may choose a wire encoding only if it preserves these fields and distinctions. No upstream type, reflected `expr`, TypedAst, elaborated ID or compiler dependency is used. Unknown versions, unknown kinds, missing fields and malformed sequences fail closed. A feature code in a known `Unsupported` node is distinct from an unknown constructor tag.

The set substrate is [FOL-01](../fol/README.md): `fol_pair` is the Kuratowski pair, natural numbers are finite ordinals, and a finite sequence of length `n` is an exact single-valued graph with domain `n`. Bytes and addition reuse the reviewed **draft** [LIB-01](../foundation/README.md) interface; this indirect #3 dependency introduces no executable library assumption. All finite-ordinal, pair/tag, graph and arithmetic facts remain conditional on those drafts. No unbounded recursive definition is used. Sort and constructor tags are the distinct singleton-chain constants in source definition order, starting above `fol_tag_predicate_symbol`; disjointness and injectivity still need proof. Names in the tables abbreviate `src_` constants, with `TermParen` = `src_term_paren`, etc.

| `SrcInput` field | Contract |
| --- | --- |
| `version` | Exactly ordinal 1; binds this contract, S0 inventory and full specification pin above. A carrier change requires a new version and explicit migration. The #16 bounds correction is revision v1.1 with unchanged carrier version 1; request profiles must select it explicitly. |
| `source_id` | Pair of nonempty bundle identity bytes and unit ordinal. The producer must use an immutable bundle identity; spans are always relative to that original byte object. Changing bytes/environment requires a new bundle identity. Local node/token numbers alone are not globally stable IDs. |
| `source_bytes` | Exact finite byte sequence, including BOM, comments and original line endings. Never a normalized parser snapshot. |
| `environment` | Pair of nonempty environment identity bytes and exact syntax-environment snapshot bytes. The producer supplies edition, full specification pin, fixed core lexical spellings/kinds and their provenance, and any preprocessing/coordinate-map information in the snapshot. S0 has no imports, local notation declarations or dynamic fixities. The encoding/validation of a real snapshot is for #10/#18; this draft only checks that bytes exist. It does not select a semantic core or certify the snapshot's contents. |
| `origin` | `Pair(Hand, 0)` or `Pair(External, Pair(parser_revision_bytes, adapter_revision_bytes))`, with both revisions nonempty. External transport must identify exact launcher/dependency and preprocessing inputs in the environment snapshot. Hand-authored inputs need neither installed parser nor fabricated parser revision. |
| `tokens` | Ordered exact byte partition, including trivia; see below. |
| `nodes` | Nonempty finite sequence of occurrence rows in child-before-parent order; last row is the unit root. No hidden or unreachable rows. |
| `diagnostics` | Exact diagnostic transcript bytes, empty if none; this is not an upstream diagnostic-code vocabulary. |
| `recovered` | Ordinal 0 or 1. A missing AST cannot construct an input. Any recovery/error syntax must be reported, never cleared to obtain a candidate. |

Identity immutability, truthful external revision metadata and environment fidelity are producer obligations, not consequences of nonempty byte strings. A wire decoder also needs unambiguous decoding, duplicate/extra-field rejection and resource limits; none is implemented here. There is no accepted/proved status field.

### Raw tokens and original byte spans

`Span(id, lo, hi) = Pair(id, Pair(lo, hi))` uses zero-based, half-open **original byte** offsets with `0 ≤ lo ≤ hi ≤ length(source_bytes)`. No Unicode scalar, character, UTF-16 or line/column coordinate is substituted. Empty spans represent omitted syntax; token spans are nonempty. Preprocessing must map back to original coordinates before constructing these spans; that map and its inputs stay in the snapshot. Its correctness is not proved by range checks.

`Token(span, class, bytes) = Pair(span, Pair(class, bytes))`. Classes are `Code`, `Space`, `LineComment`, `BlockComment`, `DocComment`, `Bom`, `Opaque`. `Code` intentionally makes **no** resolved identifier/symbol choice; the bytes retain the spelling. Class assertions, token boundaries, comment nesting/termination, UTF-8 validity and longest match belong to lexical correspondence, not these structural predicates. An opaque chunk preserves an unclassified/error region for inspection and blocks S0.

`src_slice` itself requires natural endpoints with `0 <= l <= h <= n`, including an empty slice at EOF; an empty slice past EOF is invalid. The #16 correction retains byte equality and length/addition conditions. `src_tokens` separately checks natural bounds, source identity, nonempty chunks, ordered adjacency, complete coverage and byte-for-byte equality with the corresponding original slice. It checks no keyword/identifier grammar or lexer semantics. EOF is a position, never a fabricated byte token. Trivia has its own ranges; syntax nodes may omit trivia anchors because the full byte partition remains available.

### Occurrence rows and formation table

`Node(sort, span, kind, anchors, children, detail)` is the right-nested pair encoded by `src_node`. `anchors` is an ordered sequence of **token ordinals**; `children` is an ordered sequence of **node ordinals**, not nested upstream objects. Every child must precede its parent, be contained in the parent's span, and occur only once in that list. Every nonroot row has exactly one parent. Consequently all rows lead to the final root, relative to finite-ordinal facts. Ordinary siblings are in nonoverlapping source order; alternatives may overlap. Alternative branches duplicate occurrence rows rather than sharing subtrees.

Anchors refer to nonempty `Code` chunks inside the node, strictly in token order. The roles below are correspondence requirements for producers: structural checking verifies anchor counts/ranges, **not the bytes at those roles** or their separation from child spans. Delimiters, commas, colons and semicolons that have no anchor remain in the original token stream. `Missing` has an empty span at the omitted justification position. Root spans the entire source. All core rows have empty `detail`.

| Kind | Sort | Anchors, in written order | Child sorts, in order |
| --- | --- | --- | --- |
| `Var` | term | variable-name token | none |
| `TermParen` | term | `(`, `)` | term |
| `Object` | type | `object` | none |
| `Binder` | binding | variable-name token, `be`/`being` | type (only `Object` in S0) |
| `BinderList` | bindings | none | one or more binding segments |
| `Eq`, `Neq` | formula | `=` / `<>` | term, term |
| `False` | formula | `contradiction` | none |
| `Not` | formula | `not` | formula |
| `And`, `Or`, `Imp`, `Iff` | formula | `&` / `or` / `implies` / `iff` | formula, formula |
| `FormulaParen` | formula | `(`, `)` | formula |
| `All`, `Ex` | formula | `for`, `holds` / `ex`, `st` | bindings, formula |
| `LabelDecl`, `LabelRef` | label / reference | unresolved label-name token | none |
| `Missing` | justification | none | none |
| `By` | justification | `by` | one or more reference occurrences |
| `Let` | step | `let` | bindings |
| `Assume` | step | `assume` | label, formula |
| `Assert` | step | none | label, formula, justification |
| `Thus` | step | `thus` | formula, justification; or label, formula, justification |
| `Proof` | justification | `proof`, `end` | zero or more steps |
| `Theorem`, `Lemma` | item | `theorem` / `lemma` | label, formula, justification |
| `Root` | unit | none | zero or more items |

Item justification is `Missing` or `Proof`; step justification is `Missing` or `By`. `Proof` cannot be used as a nested step justification. `Iff` requires an immediate `FormulaParen` parent in the S0 subset, deliberately narrower than upstream's allowance of a single unparenthesized `iff`. `And`/`Or` left grouping, `Imp` right grouping, nonassociative `Iff`, and the extent of quantified bodies follow §14.6/A.14; structural shape alone does not enforce this source grouping. A hand-authored tree can preserve explicitly chosen grouping without claiming it was parsed from bytes.

### Binding and unresolved names

A binder occurrence identity is `(source_id, binder_node_ordinal)`. Equal spellings do not identify binders. `All`/`Ex` retain the ordered binder list and exact body child; `Let` retains declarations at their position in a `Proof` sequence, so later work can reconstruct their enclosing block and subsequent-step scope. A theorem's formula binders are not its proof's `let` binders. A reference remains `(source_id, var_node_ordinal, name_token_ordinal)` until resolution. No source identifier is replaced by a de Bruijn index here.

Likewise `LabelDecl` and `LabelRef` are distinct occurrences with unchanged spelling; a `By` list retains order and repeated references rather than deduplicating premises. Earlier-local-label eligibility, undefined names, same-scope redeclarations, duplicate labels and scope escape are **resolution/context** checks ([§4.6][variables], [§15.10][statements], [§16.5][theorems]), not shape checks. An unresolved local-shaped citation to `Later` is representable without pretending it resolves. #9/#16 must diagnose the semantic error; it is never an accepted premise. There is no premise or symbol identity minted by the syntax adapter.

### Unsupported and ambiguous syntax

Three explicit carriers use any declared syntactic sort:

- `Unsupported`: no children; nonempty `detail` bytes identify the feature/reason. The span plus original bytes retain the entire unavailable construct. Optional code anchors preserve known tokens. This is a known excluded surface, not a claim that its semantics or even its source validity has been checked.
- `Notation`: nonempty family/detail bytes and ordered syntactic children, with raw spellings preserved by the span/tokens. It preserves a generic shell such as `is_assertion` without assigning a type/attribute meaning or choosing overloads.
- `Alternatives`: at least two children of the same claimed sort, empty detail; overlapping candidate spans are permitted. No preferred/accepted child exists. Candidate completeness and identical source coverage are correspondence obligations, not guaranteed by the shape check.

All three are allowed by the **carrier** predicate `src_input`, including in a normally restricted justification slot, and all block `src_s0_input`. Generic notation and alternatives are preservation facilities for the parser boundary, not implemented language extensions. If the external parser has already lost an alternative, the adapter must report unavailable export/unsupported input; it must not reconstruct it by semantic guesswork. For `x is A`, retaining the generic shell is sufficient; inventing two resolved meanings is forbidden. For unresolved dotted surfaces, keep notation/candidates without choosing namespace versus selector.

Features outside S0 follow the inventory: `reserve`/implicit typing, multi-variable segments, restricted universal `st`, elided `holds`, membership/set typing, numerals, user notation, definitions, annotations, theorem statuses, imports/exports, `thesis`, `then`/`hence`, `take`/`consider`, cases, diffuse/nested proofs, computation and nonlocal/grouped/bulk/template citations. The syntax-only adapter must report them explicitly. Known valid exclusions are unsupported; malformed syntax is invalid; unavailable information is unsupported/export failure, never silently approximated. No fallback to elaborated output is allowed.

## Structural validation and source correspondence

`src_input` describes a well-formed **carrier**, including inspectable unsupported/recovered candidates. `src_s0_input` adds core rows only, parenthesized `iff`, no opaque tokens, no diagnostics and no recovery. It is a **structural subset predicate**, never “parsed”, “accepted”, “well scoped”, “true” or “proved”. Both are declarative drafts; no structural validation Algorithm runs yet.

A translation entry point in #16 must reject malformed carriers, and then refuse unsupported, ambiguous, opaque, recovered or diagnosed candidates before semantic work. An adapter with no AST fails rather than manufacturing a root. Independently supplied ASTs may be used as mathematical inputs without asserting any source-text guarantee. In either route, unresolved leaves still require resolution and obligations.

The separate, **unproved and not implemented**, relation `Faithful(bytes, syntax_environment, tokens, ast)` would require lexical correctness (including Unicode/comments, context and longest match), exact original-coordinate mapping, grammar derivation/grouping, all written/omitted forms, and preservation of unresolved syntax/required alternatives. This relation is a named research target, **not an assumed Mizar-evo predicate definition or an axiom**. #15 owns discharge; #18's initial external route trusts it explicitly. Original-byte slice equality, successful parsing, AST structure, snapshots, ATP results and differential agreement individually prove none of it. The deliberately unrelated NUL-byte/empty-tree example demonstrates the structural boundary without pretending to parse NUL.

Remaining formal obligations include tag/constructor disjointness and injectivity; finite-tree reachability/unique ownership; span/token identity properties; refinement of future validators to these predicates; and all open examples. Resolution, type/core interpretation, FOL correspondence, context/VC generation, evidence checking, and runtime execution are outside SRC-01. Existing [O2/core and O3/export findings](../../docs/parser-boundary.md#owner-handoff) remain owner inputs, not reasons to invent semantics or require a runtime to finish a mathematical draft.

[lexical]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[variables]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md
[terms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[statements]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
[theorems]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[precedence]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_b.operator_precedence.md

## Environment and resolution dependency

[SRC-02/v2](environments.md) (#9) consumes this unchanged unresolved interface. It drafts explicit environment/dependency inputs, declaration identities, lexical scope and name resolution with missing/ambiguous-reference rejection. [Concrete traces](environment-fixtures.md) consume the hand-authored fixtures without a parser. Its [50 open expectations](environment_examples.miz) are unevaluated; authored sources reject at the unchanged syntax pin. Binding resolution is separate from structural validity, faithful parsing, typing and proof acceptance. See the [environment self-review](environment-review.md).

[SRC-03/v1](types-registration.md) (#11) adds a separate resolved mathematical interface for object/set guards, unary attributes, registration obligations and closure. It links S0's existing object-role identities without extending this AST or SRC-02 roles. Attributed/set source syntax and registration parsing/resolution remain unsupported by S0. The [55 open examples](type_registration_examples.miz) and [19 open correctness targets](type_registration_lemmas.miz) have no evaluation/proof credit; see the [self-review](type-registration-review.md).

[SRC-04/v1](definitions.md) (#12) adds a separate resolved mathematical contract for fresh unary predicate/functor definitions and unparameterized modes over SRC-03 types. It separates old-signature existence/uniqueness/coherence goals, candidate defining formulas and externally authenticated release/availability. The source AST and resolver remain unchanged. Its [49 expectations](definition_examples.miz) and [15 open targets](definition_lemmas.miz) are unevaluated/unproved; see the [self-review](definition-review.md).

## Source translation layer

[SRC-05/v1](elaboration.md) (#13) supplies a separate resolved extension draft:
ordinary-root overload specificity/ambiguity over SRC-03 closure, implicit and
same-radix `qua` widening, explicit value-template instances, and guarded
unary-chain reductions with pattern/guard/FQN priorities and innermost traces.
Its [45 hand cases](elaboration-fixtures.md), 44 expectations and 18 theorem
targets are unexecuted/unproved. Every authored file is syntax-blocked;
temporary prefix copies are syntax-clean with unchecked imports. Scope and
status are separate per family. This adds no S0 source support or Tracer
routine; see the [self-review](elaboration-review.md).

[SRC-06/v1](translation.md) (#14) consumes this unchanged S0 occurrence contract through SRC-02 resolution. It drafts guarded FOL translation, an independent source interpretation, declarative proof skeletons and complete pending obligations with exact provenance and prerequisite IDs. Resolved conditional registration/definition interfaces do not extend this syntax. Its [parser-free traces](translation-fixtures.md), 47 open examples and 18 open Mizar-evo targets, including staged sufficiency and declaration-stage availability claim no source acceptance, execution or proof. See the [self-review](translation-review.md) for syntax observations and blockers.

## Bounded Algorithm semantics

[SRC-07/v1](algorithms.md) (#21) independently drafts initialized scalar state,
control exits, partial/safety and total normal-return judgments, and complete
reference VC schemas. This resolved mathematical block fragment does not extend
S0 or implement source lowering. [37 hand cases](algorithm-fixtures.md),
17 open Mizar expectations and 11 theorem targets remain unexecuted/unproved.
See the [self-review](algorithm-review.md) for exact syntax observations and
source/prerequisite/runtime boundaries.

[TR-02/P0 parsing assurance](parsing.md) (#15) extends the research layer with exact lexical/ordered-yield/grammar/grouping certificate relations and five open auxiliary targets. It preserves SRC-01/S0 unchanged. The bounded Algorithm checker and 19 draft comparisons are unexecuted; source/export/adapter correspondence and all soundness/completeness proofs remain open. See the [route decision](../../docs/parsing-route.md) and [self-review](parsing-review.md).
