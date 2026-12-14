# Supported-fragment inventory: INIT-02/v1

Specification and parser inspection revision:
[`22d63fd0673b9b00e589ef4c363f67ca350277ec`](upstream-spec.md).
This inventory selects scope. It grants no implementation, execution or
proof credit. The [README progress record](../README.md#current-status)
tracks those dimensions separately for each unit.

The [Issue #60 migration design](migration-assurance.md) describes proposed
[TG and typing judgments](migration-assurance.md#tg-sethood-and-static-typing),
[membership controls](migration-assurance.md#membership-identity-and-checking-stages),
[#33 chain expansion](migration-assurance.md#ordered-predicate-chains),
[Reflection and coverage](migration-assurance.md#reflection-and-obligation-coverage)
and the [strict SubsetTrans pilot](migration-assurance.md#strict-subsettrans-pilot).
These proposals do not extend INIT-02/v1.

## Prioritized minimal fragment

1. **F0 — mathematical foundation first (#4–#7).** Define mathematical objects in Mizar-evo without adding source-language syntax. [FOL-01/v1](../formal/fol/README.md) (#4) specifies finite signatures, locally nameless variables, finite-arity function and predicate applications, equality, falsum, connectives, quantifiers and scoped formation. [FOL-02/v1](../formal/fol/binding.md) (#5) covers free variables, freshness, canonical binding identity, renaming, lifting and simultaneous capture-avoiding substitution. [FOL-03/v1](../formal/fol/semantics.md) (#6) specifies nonempty interpretations, evaluation, satisfaction, identity equality, consequence and substitution targets. Make equality evidence and foundation assumptions explicit. See [foundations and logic](../README.md#foundations-and-logic) and [evidence](../README.md#proofs-and-evidence) for checks and open work.
2. **S0 — first source correspondence target (#8–#14, #16–#20).** [SRC-01](../formal/source/README.md) (#8) specifies the independent source syntax and input contract. Structural examples and parser-free fixtures cannot establish source-to-AST fidelity. One source unit with an explicit fixed core syntax environment; ordinary identifiers, whitespace/comments, variable terms and parentheses; explicitly typed `object` binders (one variable per binder segment); `=`, `<>`, `contradiction`, `not`, `&`, `or`, `implies`, parenthesized `iff`, `for ... holds` and `ex ... st`. Include unmodified named `theorem`/`lemma` items with omitted justification or explicit `proof ... end`, and proof steps limited to explicitly typed `let`, single labeled `assume`, labeled formula assertions and `thus` with an explicit formula. Explicit `by` lists cite earlier in-scope local proposition labels only. Unjustified leaves become obligations, never accepted facts.
3. **Later extensions.** Set typing/membership, general signatures at source level, definitions, modes, attributes and registrations follow their existing issues after the S0 interface is stable. Algorithm semantics (#21 onward) and the Mizar-evo language features needed to implement Tracer (#3/#10/#16) are separate capability questions. Selecting S0 does not restrict the mathematical authoring language or require a runnable upstream runtime before drafting.

S0 has no explicit imports, exports, user notation, overloaded names, numeric literals, type inference from `reserve`, multi-variable segments, restricted `for ... st`, elided nested `holds`, formula repetitions, type/attribute `is` assertions, `thesis`, `then`/`hence`, `take`/`consider`, cases, diffuse proofs, computation, annotations, alternate theorem statuses or external citations. Other constructs in the matrix are unsupported by S0. Valid upstream constructs outside S0 must produce an explicit unsupported outcome; malformed inputs must be diagnosed. No silent approximation or forwarding to production semantics.

[SRC-05/v1](../formal/source/elaboration.md) (#13) specifies separate resolved
rules for ordinary-root overload over SRC-03 types, non-structure widening,
explicit value-template instances and guarded unary-chain reductions. Each
family has explicit exclusions. These rules do not change S0 or parser
coverage. See [source judgments](../README.md#source-judgments) for the
S0 and resolved families' examples, checks and proof obligations.

Even S0 needs explicit core identity/type/equality assumptions and proof-context rules. [Owner finding O2](parser-boundary.md#owner-handoff) records the core-input question. The guarded quantifier encodings of [§14.7.5][s14] and typing rules of [§3.7][s03] remain obligations for #9/#14; this selection does not erase guards by fiat or select a set-theoretic foundation.

## Chapter and grammar correspondence

Grammar references below are sections of [Appendix A][aa]; Chapters 8 and 19 reuse other grammar as A.22 explains. “P” means the pinned upstream [parser audit][parser-audit] reports syntax surfaces in this family; source APIs were inspected, but no parser tests or executions were reproduced here. P does not establish complete grammar coverage, semantic implementation, or proof availability. “N” means no separate parser surface is being claimed. Unless qualified below, the #2 inspection did not assess downstream semantic coverage. See [project progress](../README.md#current-status) for subsequent checks.

| Chapter | Grammar / semantics to inventory | S0 disposition | Upstream availability evidence at the #2 inspection |
| --- | --- | --- | --- |
| [1 Introduction][s01] | Language goals, foundation and design boundary; no new production | Context only | N; prose |
| [2 Lexical structure][s02] | A.2; encoding, reserved tokens, active lexicon, longest match, comments and dot/string contexts (§§2.3, 2.5, 2.7, 2.10) | Fixed core environment, identifiers and comments only | Lexer APIs inspected; environment-sensitive cases deferred |
| [3 Type system][s03] | A.3; radix/mode/attribute type syntax, guards and widening (§§3.3–3.7) | Only explicit `object`; no type inference | P; general typing not established here |
| [4 Variables/constants][s04] | A.4; `let`, `reserve`, `set`, `reconsider`, scope and substitution (§§4.6–4.7) | Explicit single-variable `let`/binders only | P; semantic scoping/substitution pending |
| [5 Structures][s05] | A.5; fields/properties, constructors, selectors, inheritance and reducts (§5.8) | Deferred, including diamond inheritance | P; no structure assurance claim |
| [6 Attributes][s06] | A.6; parameterized adjectives, negation, redefinition, predicate encoding (§6.8) | Deferred | P; `is` classification remains unresolved at parse boundary |
| [7 Modes][s07] | A.7; mode expansion, property implementations, correctness (§§7.8–7.9) | Deferred | P; audit limits property-implementation credit to syntax |
| [8 Type inference][s08] | A.3/A.4/A.13/A.15; widening, `qua`, `reconsider` and obligations (§8.4) | Deferred | P for syntax only; no inference result reproduced |
| [9 Predicates][s09] | A.9/A.14; definitions, notation, built-in equality/membership, FOL axioms (§9.9) | Built-in equality/inequality use only; no definitions or membership | P; core identity/equality contract pending |
| [10 Functors][s10] | A.10/A.13, B; `means`/`equals`, partiality, correctness, operators and function representations (§§10.9–10.12) | Deferred | P; no overload or definitional correctness credit |
| [11 Symbol management][s11] | A.11; synonyms/antonyms, scope/visibility and import conflicts (§11.5) | Local proposition labels only via Chapters 15/16; aliases deferred | P; semantic alias/conflict handling unassessed |
| [12 Modules/namespaces][s12] | A.12; imports/exports, definition blocks, visibility, separate compilation (§12.6) | One unit; fixed core input; no explicit module operations | P; no dependency loader selected |
| [13 Terms][s13] | A.13, B; variables, applications, selectors, sets, choice, `qua`, Binder and logical encoding (§§13.8, 13.10) | Variable references and parentheses only | P; reflection/Binder semantic routes deferred |
| [14 Formulas][s14] | A.14, B; atomic boundaries, connectives, quantifiers and guarded FOL encoding (§§14.6–14.7) | Equality/inequality, falsum, ordinary connectives, explicit single-variable quantifiers | P; no correspondence proof |
| [15 Statements][s15] | A.15; context transitions, local binding, assumptions, conclusions, justifications (§§15.10–15.11) | Only the listed `let`/assume/assertion/`thus` subset | P; proof-context transformation pending |
| [16 Theorems/proofs][s16] | A.16/A.15; statuses, skeleton extraction, scope, citation expansion and obligations (§§16.1, 16.3–16.7) | Unmodified named items, local references, flat proof steps only | P; omitted justification requests proof search, not acceptance |
| [17 Clusters/registrations][s17] | A.17; existential/conditional/functorial clusters, reduction, resolution and axiom activation (§§17.7–17.9) | Deferred to registration/definition work | P; no registration-soundness claim |
| [18 Templates][s18] | A.18; parameter roles/instantiation, schemes and encoding (§18.10) | Deferred, including bracket actuals and schemes | P; syntax acceptance does not identify semantic roles |
| [19 Overload resolution][s19] | A.9/A.10 and other declaration/use syntax; candidates, specificity, ambiguity and conflicts | Deferred; no implicit unique-candidate fallback | N for new grammar; resolution unassessed |
| [20 Algorithm/verification][s20] | A.20; mutable state, exits, loops, ghost/snapshot, reflection, contracts, termination, E1–E5 and VC rules (§20.13) | Deferred as parsed source target; [SRC-07/v1](../formal/source/algorithms.md) drafts a separate resolved scalar-block fragment | P; bounded Core/VC evidence, full MVM route blocked ([details](parser-boundary.md#implementation-and-verification-availability)) |
| [21 Annotations/ATP][s21] | A.21; metadata, proof hints, computation and solver boundary | Deferred | P for annotations; ATP success is not independent evidence checking |
| [22 Diagnostics][s22] | A.22; syntax/type/proof failures, warnings and recovery | Explicit invalid/unsupported outcome required; full upstream code vocabulary deferred | Parser diagnostics exist; no verdict or recovery-conformance test run |
| [23 Package/build][s23] | A.22; manifests, artifacts, versioning, build trust, premise/citation metadata | Deferred; dependencies must be explicit inputs | N for new source grammar; no build/runtime integration selected |
| [24 Documentation][s24] | A.22; doc comments, references and rendering | Comments preserved as provenance where needed; generation deferred | N for new grammar; no documentation generator assessed |

| Companion | Role / disposition |
| --- | --- |
| [A Grammar summary][aa] | Canonical normalized grammar, A.1–A.22; map productions above without importing production AST semantics |
| [B Operator precedence][ab] | Separate term/formula domains; S0 uses fixed formula precedence; user metadata deferred |
| [C Glossary][ac] | Terminology reference, not additional formal definitions |
| [D Coding rules][ad] | Recommendations, not additional accepted semantics |
| [E Annotation reference][ae] | Cross-check Chapter 21; deferred with annotations |
| [Sample code][samples] | Illustrative examples only; no conformance or verification evidence inferred |

<a name="spec-derived-check-designs-not-executed-fixtures"></a>

## Spec-derived check designs

These documentation examples derive from the cited grammar and semantic rules for use in #20. See [#2 observations](../README.md#foundations-and-logic) and [#20 results](../README.md#transport-parsing-and-tests). Invalid and unsupported must remain distinct.

| Input / setup | Expected independent outcome and authority |
| --- | --- |
| `theorem EqRefl: for x being object holds x = x;` | S0 candidate; generate guarded equality obligation; omitted justification is not evidence ([§16.2][s16], [§14.7][s14]) |
| `theorem Id: for x being object holds x = x implies x = x proof let x be object; assume A: x = x; thus x = x by A; end;` | S0 candidate; preserve binder scope, local premise identity and final leaf obligation ([§15.11][s15], [§16.3][s16]) |
| `theorem Bad: for x being object holds x = x iff x = x iff x = x;` | Invalid syntax: unparenthesized chained `iff` ([A.14][aa], [§14.6][s14]) |
| `theorem Bad: for x being object holds (x = x) & x;` | Invalid formula: right operand is a term ([B.3][ab]) |
| `theorem Bad: for x holds x = x;`, with no reservation | Invalid implicit binder typing; never guess `object` ([§14.4.4][s14]); implicit binders are outside S0 |
| `theorem Bad: for x being object holds x = y;`, no `y` in scope | Invalid free source reference ([§4.6][s04]); structural AST validity alone cannot diagnose it |
| `thus x = x by A;` after A's proof scope has closed | Invalid reference; no leaked premise ([§16.4.2][s16]) |
| `theorem Num: 0 = 0;` | Valid upstream example shape but unsupported S0 numeric terms ([§16.1][s16]) |
| `open theorem Pending: for x being object holds x = x;` | Valid upstream status but unsupported S0; never promote to proved ([§16.1][s16]) |
| Recovered AST with error nodes, missing AST, malformed ranges or unsupported node kinds | Reject/diagnose before semantic translation; never fill missing syntax from elaborated output ([parser contract](parser-boundary.md)) |

[s01]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/01.introduction.md
[s02]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md
[s03]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[s04]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md
[s05]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[s06]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/06.attributes.md
[s07]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/07.modes.md
[s08]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/08.type_inference.md
[s09]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[s10]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[s11]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/11.symbol_management.md
[s12]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md
[s13]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
[s14]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[s15]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
[s16]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[s17]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[s18]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md
[s19]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/19.overload_resolution.md
[s20]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[s21]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/21.source_code_annotation_and_atp.md
[s22]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/22.error_handling_and_diagnostics.md
[s23]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/23.package_management_and_build_system.md
[s24]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/24.documentation_generation.md
[aa]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[ab]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_b.operator_precedence.md
[ac]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_c.glossary.md
[ad]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_d.recommended_coding_rules.md
[ae]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_e.annotation_quick_reference.md
[samples]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/sample_codes.md
[parser-audit]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-parser/en/source_spec_audit.md
