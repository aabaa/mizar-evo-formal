# Initial parser boundary and owner findings

Applies to fragment INIT-02/v1 and upstream [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](upstream-spec.md). This records the original inspected candidate boundary for #10/#18. [HOST-01/v1](../host/README.md) now demonstrates an external pinned launcher and separate import-free S0 syntax adapter; its field view is not a runtime codec. The broader environment-sensitive export proposal below remains deferred. Independent semantic definitions must consume [SRC-01/v1’s unresolved AST contract](../formal/source/README.md) (#8), with [hand-authored AST fixtures](../formal/source/fixtures.md) available first. This is a drafted mathematical contract, not an installed exporter/adapter or a mechanically accepted definition. They must not depend on compiler-private types, IDs or algorithms.

## Available pre-elaboration surfaces

| Pinned source | Observed boundary (source inspection only) |
| --- | --- |
| [Lexer crate root][lexer] | `scan_raw`/`scan_raw_recoverable`, preprocessing/loading maps, import prescan, scope skeleton, lexical environment construction and context-sensitive `disambiguate`. Raw scan or reserved-shell `lex` alone is not full environment-dependent tokenization. |
| [Parser crate root][parser] | `parse(ParseRequest) -> ParseOutput`. Request: source ID, edition, token kind/text/ranges, operator fixity entries and string-required context. Fixity carries spelling, prefix/infix/postfix form, precedence, associativity and `active_from` position. Output: optional `SurfaceAst` plus syntax diagnostics. |
| [Frontend parsing seam][frontend] | `MizarParserSeam` assembles parser tokens and fixity metadata. `ParserInputs` derives imported/local metadata and maps activation offsets into parser coordinates. Position-sensitive string recognition occurs in frontend lexing; its seam maps that mode to parser `None`, distinct from the synthetic uniform test mode. |
| [Syntax AST][syntax] | Public node/accessor/token/trivia/range views, `snapshot_text` and `snapshot_text_with_trivia`; `canonical_bytes` and `from_canonical_bytes` implement source-free storage under `mizar-syntax/surface-ast/v1`. These expose syntax, not resolved meanings. |
| [Parser dependencies][parser-cargo], [frontend dependencies][frontend-cargo] | Parser depends on session/syntax; frontend depends on lexer/parser/session/syntax and utility libraries. Neither listed production dependency set includes a resolver/checker. This supports a possible pre-elaboration route, not a proof of semantic independence of every implementation path. |
| [Syntax boundary policy][syntax-policy] | Upstream explicitly calls SurfaceAst internal compiler data, not a stable public artifact schema. An internal storage schema/version is not an interoperability commitment. |

The [upstream parser audit][audit] reports broad syntax-only coverage and recovery tests, including an unrecoverable stray `end` returning no AST. It also distinguishes parse-only credit from semantic acceptance. None of those upstream test results was rerun here. The [parser README][parser-policy] records an overbroad frontend string-position heuristic outside parser ownership; this remains a reported limitation requiring #18 checks, not a newly reproduced defect.

## Syntax environment and unresolved ambiguity

[Chapter 2 §§2.5/2.10][s02], [Appendix A §§A.2/A.14][aa] and [Appendix B][ab] require more than source bytes:

- Imports seed an active lexicon; local declarations activate only after their complete declaration items. Operator declarations attach metadata to an already active functor spelling and affect later tokens only. Record lexical summaries, source positions, edition and provenance; do not let the host select overloads.
- Identifier-shaped notation can be an identifier or an active symbol depending on grammar context. Longest match, symbol-kind context, parameter-prefix hyphens and source-position-aware metadata must be represented in the parser input. Do not replace this with a fixed punctuation lexer.
- Term precedence is metadata-driven; formula precedence is fixed. Parsing a syntactic grouping must not choose semantic overload roots. Import conflicts cannot be resolved by arbitrary input order.
- A dotted surface can require later selector-versus-namespace classification under variable shadowing. Preserve qualified/unclassified syntax rather than resolving it in the adapter.
- A generic `is_assertion` must survive parsing: an attribute test and a type assertion overlap syntactically. Template type/value actuals, bracket notation and ordinary identifier/symbol roles similarly require later classification where syntax alone is insufficient. Preserve alternatives/raw notation; if the candidate parser has irreversibly selected an alternative the independent contract needs, report unsupported input or a missing export capability.
- Quotes require grammar-position-sensitive recognition, not general string lexing. Preserve preprocessing-to-original-byte maps (including BOM/CRLF/comments) and token ranges. Retain original bytes separately; AST serialization and range containment cannot establish faithful parsing.

S0 excludes these environment-sensitive extensions, but still requires an explicit, pinned core environment. Their exclusion is not a license to assign new meanings to ambiguous source.

## Possible external export route

A small **external** launcher could use the candidate frontend/lexer and public parser seam, stop at `ParseOutput`, and export a syntax-only record through public AST accessors. Alternatively, the existing source-free canonical storage bytes could be a temporary upstream-facing transport input. Human-readable snapshots can aid review; they have not been established as a complete interchange format. There is no claim here of a ready standalone exporter command.

A separate syntax-only adapter would map that record to the independent unresolved AST. Its eventual contract must preserve original source identity/ranges and tokens, declaration order, syntax-environment identity, unresolved spellings, relevant alternatives, diagnostics, recovery and unsupported outcomes. Any internal node numbers are export-local references only; they cannot become semantic symbol identities. The host only invokes the launcher and transports bytes. The adapter performs no name/type resolution, overload selection, elaboration, logical rewriting, VC generation or proof acceptance.

Reject missing ASTs, recovered/error syntax, unknown versions, malformed structure and unrepresentable constructs before translation. A valid-looking recovered AST is not successful source parsing. Do not substitute TypedAst, CoreIr, CFG, verified artifacts or `*.mizir.json` for unresolved syntax.

This proposal introduces no build dependency or implementation. #8 owns the independent AST; #10/#18 must select/version the actual launcher and transport, test syntax sufficiency with positive/invalid/unsupported sources, and establish exact range/environment preservation. Source-to-AST correspondence remains trusted until #15; AST validation or differential agreement alone does not discharge it.

## Implementation and verification availability

| Layer | What this review establishes | Remaining gate |
| --- | --- | --- |
| Independent formal definitions / Tracer / host | Bootstrap directories; inventory documents only | Draft/check definitions in #4 onward; implement algorithms/host in their owning issues |
| Upstream lexer/parser/SurfaceAst | Public source APIs and upstream audit exist at the pin | Build/run/export and independent syntax sufficiency checks not performed |
| Upstream general resolution/typing/proof processing | Production crate paths exist in the pinned tree; no whole-language coverage assessment here | #3 capability probes; do not infer acceptance from parser coverage |
| Algorithm typing, Core and VCs | [MVM readiness inventory][mvm] reports bounded source typing/lowering and Open VC generation, plus bounded proof checks | An Open VC or return-step proof is not a verified complete algorithm |
| Verified executable serialization/loader and MVM evaluator | Same upstream inventory marks these routes dependency-blocked | Authentic verified body/call inputs, export/loader, evaluator and normal-return evidence |
| Computation admission / proof import | Upstream inventory marks full closure admission and certified computation import/replay dependency-blocked | Applicable contracts, uniqueness/admission evidence and result provenance; resource exhaustion proves no non-return theorem |
| Extraction / independent interpreter | [§20.10][s20] describes extraction as a separate tool; neither route assessed or executed here | #3/#10 choose a demonstrated route against capabilities; no host semantic fallback |

These blockers do not prevent mathematical drafts. Algorithm and VC semantics stay in Mizar-evo. For deferred Algorithm work, [§20.13][s20] requires old-state assignment, distinct exits, loop havoc/joins, normal-return and termination guards; none can be inferred from a successful ATP call.

## Owner handoff

Recipient: **aabaa, upstream language/processor owner**, via this local review report. No upstream issue/comment, code change or external message was sent. The existing formal-project #2 remains the task record. These are findings/questions to resolve with the owner, not newly authorized upstream tasks.

| Finding | Minimal review case, expected authority and observed limitation | Disposition |
| --- | --- | --- |
| **O1 — string/fail specification conflict** | `fail "message";` as an Algorithm statement: [§20.2.6][s20] and A.20 permit the message, while [§2.7][s02] says strings occur after `(` or `,`, and A.2 lists only operator declarations and string-valued annotations as current positions. The [parser audit][audit] explicitly records message/report failure forms blocked by this conflict; bare `fail;` has syntax-only coverage. No execution attempted here. | Owner must reconcile lexical recognition with the Algorithm rule; #18 must not invent a tokenization. Outside S0; bare-fail parsing earns no runtime credit. |
| **O2 — core/foundation contract to identify** | `theorem EqRefl: for x being object holds x = x;` needs the core identity of `object`, equality and its guard. [§3.1][s03] describes values as sets, while §3.4 distinguishes structures from `set`; [B.2][ab] identifies an implicitly imported core for built-in predicates. These prose descriptions do not by themselves identify the exact dependency artifact/axioms for an independent run. This is a clarification request, not a demonstrated compiler defect. | Ask owner for the canonical core/foundation inputs and intended object/set interpretation. Keep core assumptions explicit in #6/#9/#14; no S0 execution or foundation theorem claimed. |
| **O3 — export sufficiency and notation boundary** | Parse the same `a ++ b` with and without an active functor spelling/fixity summary, or `x is A` with different constructor kinds. Chapters 2/14 and A.14 require context and unresolved classification; API access does not establish preservation of all required alternatives. Frontend's documented string-context heuristic is another check target. No comparative run was made. | Ask owner which public pre-elaboration export contract can preserve these inputs. #18 must freeze/export or explicitly exclude the cases. External syntax-only adapter only; no upstream modification assumed. |

[s02]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md
[s03]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[s20]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[aa]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[ab]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_b.operator_precedence.md
[lexer]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-lexer/src/lib.rs
[parser]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-parser/src/lib.rs
[frontend]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-frontend/src/parsing.rs
[syntax]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-syntax/src/ast.rs
[parser-cargo]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-parser/Cargo.toml
[frontend-cargo]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-frontend/Cargo.toml
[syntax-policy]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-syntax/en/README.md
[audit]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-parser/en/source_spec_audit.md
[parser-policy]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-parser/en/README.md
[mvm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-vc/en/mvm_readiness.md

## HOST-01 available-boundary implementation

Issue #18 now builds the external launcher against the unchanged pin and tests syntax-only conversion of import-free S0, including the independent 25/136-byte tables, BOM/CRLF/Unicode-comment original maps, diagnosed/recovered/missing ASTs and unsupported surfaces. [Host documentation](../host/README.md) freezes the narrow project export/snapshot/view schema and its trust assumptions; [self-review](../host/review.md) records actual commands and runtime/production-export capability gaps. The earlier source-inspection-only statements describe the original review; they do not replace these later bounded observations. No general notation/import exporter, runtime payload codec, source fidelity proof or semantic acceptance is claimed.

## TR-02 bounded assurance development

Issue #15 now records a [certificate-first route decision](parsing-route.md)
and [P0 checking implementation draft](../formal/source/parsing.md). This does
not discharge the trusted boundary above. In particular, the
[HOST-01 B1/N1 correspondence target](../formal/source/parsing.md#host-01-source-correspondence-b1n1)
separates original byte partition, structural validity, complete token
consumption, intended grammar/grouping and both source/export/AST completeness
legs. An injected real-export control preserves bytes and consumes all tokens
while changing unary/binary grouping; the adapter accepts that representation.
No upstream misparse is asserted. Exact Algorithm checks and all fidelity,
refinement and completeness proofs remain unexecuted/open; see the
[self-review](../formal/source/parsing-review.md).
