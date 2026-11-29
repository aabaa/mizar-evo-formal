# Tracer architecture: TR-01/v1

Issue [#10](https://github.com/aabaa/mizar-evo-formal/issues/10), a **design draft** over [INIT-02/v1 S0](../docs/supported-fragments.md), [SRC-01/v1](../formal/source/README.md), [SRC-02/v1](../formal/source/environments.md), [LIB-01/v1](../formal/foundation/README.md) and [FOL-01/v1](../formal/fol/README.md). Specification and inspected tool source remain [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../docs/upstream-spec.md). These are interface requirements and mathematical notation, not new Mizar-evo syntax, formal definitions, implemented Algorithms or accepted proofs. [Self-review](review.md) records the actual checks. Independent audit is pending.

## Ownership and authority

The pure translation is to be written in **Mizar-evo Algorithm**, with local state only, following [§20.1/§20.9.1][algorithm]. The host cannot supply a semantic fallback. Formal judgments stay in `formal/`; their Algorithm refinements stay in `tracer/`. A host transports data and runs tools. A separate syntax-only adapter constructs independent unresolved inputs from pre-elaboration syntax. Neither host nor adapter supplies binding identities, types, premises, obligations or acceptance decisions.

| Stage | Owner / independent authority | Limit |
| --- | --- | --- |
| Bytes to unresolved syntax | Pinned external lexer/parser and separate adapter; [Chapter 2][lexical], [A.2/A.14–A.16][grammar] | Trusted source correspondence until #15; never TypedAst, CoreIr or elaborated artifacts |
| Carrier and S0 validation | Tracer, refining SRC-01 predicates | Checks exact byte partition, ranges, occurrence tree and subset; does not establish lexing/grammar fidelity |
| Explicit dependency/scope resolution | Tracer, refining SRC-02's [pinned clause table](../formal/source/environments.md#authority-and-supported-constructs) (Chapters 4/12/15/16) | Unique identities only; no implicit core, package lookup, import widening or premise activation |
| Typing and source interpretation | Formal #11/#12, implemented in #16 | Actual core interpretation and source guards remain obligations; resolution alone is insufficient |
| FOL and proof-obligation generation | Formal #14, implemented in #17; [§14.7][formulas], [§15.11][statements], [Chapter 16][proofs] | Preserve guards, exact contexts and justification dependencies; this design does not define their translation rules |
| Evidence search/checking | Optional ATP invocation in host; independent checker #7/#25 | Search output is untrusted bytes; checking is a separate semantic component, never a host verdict |

The [parser boundary](../docs/parser-boundary.md) and SRC-02 judgments are reused unchanged. No source construct is added to S0 here. In particular, omitted justification is an outstanding obligation, and a resolved label does not assert that its proposition has been proved.

## Pure request

Conceptual entry point: `translate(request) -> TranslationResult`. This notation describes an interface to implement in #16/#17; it is not a declaration of a total or terminating Algorithm. The input consists entirely of finite values supplied in one request; no path, clock, process environment, network, mutable global cache or ATP callback is accessible to it.

| Field | Required value / validation |
| --- | --- |
| `contract` | Exactly `TR-01/v1`, the full specification pin above, and interface revisions `INIT-02/v1:S0`, `SRC-01/v1`, `SRC-02/v1`, `LIB-01/v1`, `FOL-01/v1`. Unknown or mixed revisions refuse translation. Later typing/obligation interfaces must be revisioned when delivered, before that stage can run. |
| `source` | One complete SRC-01 `SrcInput`: source bundle/unit identity, exact bytes, syntax environment, origin, tokens, nodes, diagnostics and recovery bit. No omitted bytes, implicit snapshot or pre-resolved leaves. |
| `environment` | Complete SRC-02 `SrcEnvironment`: exact snapshot equality, module/namespace identities, dependencies, roots/order, re-exports, symbols/owners, public declarations and core-role assignments. No defaults. |
| `dependencies` | Exact-domain table keyed by `environment.modules`. Each row binds the frozen module identity to its exact supplied artifact bytes, artifact format/version, specification/interface revisions, and the supplied interface represented in `environment`. Include the actual core providers; a path or mutable tag is insufficient. |

The host may acquire explicitly requested bytes, but it must not infer closure, compute exports or assign `Object`/`Eq` roles. An upstream-facing interface exporter is an identified, separately trusted input producer; its summaries are not accepted simply because the host copied them. Tracer checks internal table consistency, exact dependency closure/order, and interface equality using SRC-02. Authentication, completeness and correspondence of supplied artifact summaries to their actual declarations are additional producer/trust obligations. These checks cannot detect an undeclared dependency omitted from every supplied summary. No authenticated artifact schema/core binding is available yet (O2/L3/L4); a real translation requiring it is **blocked**, rather than using synthetic providers as accepted foundations.

Source identity is SRC-01's immutable `(bundle bytes, unit ordinal)`. A changed source, environment or dependency binding requires a new bundle identity and consistent spans. Reusing an ID for different content is an input-contract violation; a single request cannot prove global immutability. Tool revisions are separate from this identity. Bind each invocation/output to the exact request bytes plus Tracer implementation, decoder and runtime content revisions. IDs/hashes are bookkeeping, not authenticity or proof. Hand inputs use `Hand,0` without fabricated parser metadata; external inputs retain exact parser, launcher, adapter and syntax-input revisions.

## Typed result and phase gates

`TranslationResult` is the disjoint sum below. Each variant carries the request binding, actual implementation/runtime revisions, and an ordered diagnostic sequence. No variant contains a theorem-acceptance bit. Type names here are design notation; the finite encodings and refinements will be defined in Mizar-evo in their owning implementation issues.

| Variant | Payload and meaning |
| --- | --- |
| `InvalidInput` | Stage plus one or more structural/contract diagnostics; no translation bundle |
| `Unsupported` | Stage, feature or unresolved-ambiguity diagnostics with preserved occurrences/candidates; no translation bundle |
| `ResolutionError` | Conflict, missing-reference or ambiguous-reference diagnostics, with exact occurrence/candidate IDs; no translation bundle |
| `TypingError` | Diagnostics under the eventual #11 interface; no translation bundle |
| `Blocked` | Missing semantic interface/core authentication or required capability, with the owning issue/finding; no translation bundle |
| `Generated` | One complete `TranslationBundle` for the entire requested unit; obligations are pending, never accepted |

Partial intermediate traces may be retained as diagnostics, explicitly marked incomplete. They cannot populate a `Generated` bundle. Unavailable typing/generation stages must return `Blocked`; no empty obligations or successful resolution masquerades as completed translation. Transport/runtime failures have **no TranslationResult**; see the [host contract](../host/boundary.md).

Phase order is: decode/contract and carrier checks; clean syntax/environment checks; supported-subset checks; declaration conflicts; missing/ambiguous resolution; typing; complete generation. SRC-02's precedence is retained: malformed environment/snapshot/order and diagnosed/recovered inputs are invalid before unsupported syntax; cross-role E1 and nonlocal S0 citations are unsupported before resolution errors. Multiple applicable diagnostics within a phase may be returned, but no later-stage selection is published after a failed gate. Unknown carrier tags/versions are invalid; known `Unsupported`, `Notation`, `Alternatives` and opaque chunks are unsupported. An ambiguous reference in supported syntax is a `ResolutionError`; preserved syntax alternatives or an unresolved specification ambiguity are `Unsupported`. Do not choose the first alternative/provider.

Each diagnostic contains `stage`, a project-owned reason tag, nonempty explanatory bytes, and optional exact source ID/occurrence/span and related declaration/module IDs. Missing locations are absent, never a fake zero span. Proposed reason tags are protocol labels, not upstream diagnostic numbers. Keep the upstream transcript verbatim and separate from Tracer diagnostics. Order diagnostics by phase, source/unit identity bytes, occurrence ordinal, reason tag and related IDs; absent locations sort after present locations. Use explicit byte/ordinal comparisons, not locale or arrival order. The determinism/refinement proof remains open; resource exhaustion may prevent any complete diagnostic result.

## Translation bundle

| Component | Required content / invariant |
| --- | --- |
| `signature` | Independent FOL-01 signature, with an explicit source-declaration-to-FOL-symbol map. Source occurrence IDs, external IDs and FOL serials remain distinct. No compiler/ATP IDs become identities. |
| `premises` | Exact-domain table of premise IDs to formulas, source/dependency origin and their context role. Roles distinguish local assumptions, prior claims dependent on obligations, and explicit imported assumptions/evidence requirements. No role implies checked truth. |
| `obligations` | Ordered records `(id, context, goal, provenance, prerequisite_ids)`. ID is `(request binding, owning occurrence, local ordinal)`; `context` is the exact ordered list of premise IDs plus the explicit free-variable/binder context. FOL-01 well-formedness must hold at that context; dangling IDs or hidden premises invalidate the bundle. |
| `provenance` | Links every generated formula occurrence, premise and obligation to original source occurrences/spans or explicit dependency declarations, and a named translation-rule/interface revision. Retain the exact source `By` occurrence sequence, including repeats, separately from any logical set context. |
| `diagnostics` | Nonblocking information only; blocking diagnostics require another result variant. No diagnostic clears recovery or asserts source fidelity. |

Obligation prerequisites record proof-context dependency, including an earlier assertion's unresolved obligation when later referenced. No cycle or current/future claim can discharge itself. Repeated `by A, A` retains both written references; a later formal rule may identify one logical premise only with explicit provenance. The host and adapter never deduplicate, add built-in equality facts, erase `object` guards, widen imports, rewrite `<>`, simplify formulas or infer admissibility. Those decisions belong to #11–#14's independent definitions and #16/#17's refinements. The context ledger above constrains their eventual output; it does not preempt their proof calculus or assert soundness.

IDs and output order must depend only on explicit inputs and implementation revision, never fresh global counters, hash-table iteration or ATP search order. Traverse ordered AST occurrences; use explicitly ordered finite sequences for executable work. Multiple valid dependency topological orders must not select different declaration identities or change logical obligations (SRC-02's unproved order-invariance target). Compare those obligations modulo request-scoped output IDs; retain the actual supplied order in input provenance. If unordered set iteration/Pick is needed, record and prove result uniqueness under [§20.3/§20.9.2][algorithm]; do not invent a host choice function.

## Execution capability decision

**Decision:** remain AST-first and runtime-neutral at this pin. MVM is the first route to re-evaluate when authentic producers are available; no executable backend is selected or available for Tracer today. This does not block the architecture or mathematical/Algorithm drafts. No Rust semantic implementation, crate workspace, I/O/FFI extension or new language feature is justified by the evidence.

| Route | Pinned evidence | Plan and refusal gate |
| --- | --- | --- |
| MVM | [§20.9/§20.13][algorithm] requires validated executable content, contracts and complete inputs. [Readiness inventory][mvm] reports Open VC baselines, dependency-blocked definition/invocation/export/loader/evaluator producers. #3 actually ran bounded syntax/checker corpora, not an Algorithm. | In #18, first obtain a genuine checked identity/constructor body, validated artifact and concrete typed call, then observe a normal return bound to body/input/result. Only then try finite sequence/map and Result transport and Tracer. A source body, symbolic computation request, Open VC or invented return report is insufficient. |
| Extraction | [§20.10][algorithm] is a separate tool for verified `terminating` algorithms. [Selection proposal][extraction] leaves policy, target, projection and mappings unselected; signatures lack executable bodies. | Require an identified extractor revision, verified executable projection, required accepted contract/termination evidence, exact integer/collection bindings and supported target. Prove or explicitly trust the extraction/runtime correspondence. No manual rewrite of algorithms into host code. |
| Minimal independent interpreter | No implementation selected/demonstrated in #3 or here. [Chapter 20][algorithm] governs local state, control flow, calls, Pick, ghost isolation, failure and return. | A separately scoped runtime component would interpret an explicit supported Algorithm subset, never source-language resolution/typing rules. It needs independently defined Algorithm semantics (#21), refinement and conformance evidence, concrete data operations and explicit unsupported outcomes. An interpreter in another language is an additional trusted runtime until justified; it is not permission to implement Tracer semantics there. Defer this larger route unless MVM/extraction remain blocked and the owner authorizes it. |

For any route, record source/spec/tool/dependency/codec revisions, actual command, input, output and limits. First gate: finite data and invalid-input round trips, normal-return/failure distinctions, exact integers, collection operations/equality and host isolation. Next: parser-free SRC-01 examples and all negative boundary cases. Source integration in #18 additionally needs the adapter sufficiency checks below. Syntax, dependency checking, execution and proof are separate observations. Timeout, crash, explicit Algorithm `fail`, unexecutable operation and exhausted resources establish neither a postcondition nor abstract non-return ([§20.2.6/§20.9.3/§20.13.1 E5][algorithm]). Expected invalid/unsupported requests should return typed results normally; they are not implemented using `fail`.

## Source route and trust assumptions

1. Host retains exact original bytes and the explicitly supplied syntax snapshot/dependencies. Source ID, edition and all lexical inputs are fixed before invocation. It invokes a pinned external launcher, stopping at pre-elaboration `ParseOutput`.
2. The [candidate parser seam](../docs/parser-boundary.md#available-pre-elaboration-surfaces) needs active lexicon, positional fixities and string context. The external syntax producer records their provenance, preprocessing and original-coordinate maps. Host/adapter never derive semantic visibility or overload choices. S0 uses fixed core syntax; future environment-sensitive forms require explicit summaries, not a fixed-punctuation approximation.
3. A separately revisioned adapter maps public syntax views to SRC-01, retaining grouping, spelling, omitted forms, order, token/trivia bytes, original spans, diagnostics, recovery, generic notation and required alternatives. Upstream node numbers are export-local only. `canonical_bytes` is an internal source-free storage format, not independent AST interchange or original source bytes.
4. Missing AST or lost required alternatives gives a parser/adapter refusal, no fabricated `SrcInput`. Diagnosed/recovered ASTs may be transported for inspection but cannot reach semantic translation. Unsupported syntax is preserved/refused, never replaced with elaborated output. Unrepresentable metadata is an export capability blocker, not a guessed default.
5. Tracer independently validates the carrier/subset/environment, then performs semantic stages. A hand-authored request starts directly here and never invokes a parser or demands parser installation/metadata.

The snapshot encoding for real external inputs must carry edition, full pin, complete spelling/kind/provider lexical entries and activation positions, fixities/associativities where applicable, string-context inputs, exact parser/launcher/adapter content revisions, input dependencies and coordinate/preprocessing maps. All positions refer back to original bytes. SRC-01's existing fixture-only snapshot remains usable as an explicitly synthetic mathematical input. It must not be relabeled as authenticated external metadata. #18 must freeze the concrete export/snapshot schema against the chosen public seam and demonstrate its sufficiency; missing required fields refuse the source route. No real exporter or schema acceptance is claimed here.

Trust remains split: classical foundations/core interpretation; tools checking authored definitions/proofs; truthful immutable identities and authenticated complete dependency inputs; parser/adapter source correspondence; wire/data-decoder and execution-runtime fidelity; and any independently checked evidence calculus. ATP search is outside the trusted reasoning boundary. `Generated` only describes an output artifact. A source-text guarantee additionally needs SRC-01's unproved `Faithful` relation (#15); byte equality, AST validation, upstream acceptance, differential agreement and ATP success do not prove it. Current formal dependencies remain drafted/syntax-blocked as recorded in their reviews. All translation, refinement, determinism, termination, soundness and source-correspondence proofs remain open.

[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[lexical]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[variables]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[statements]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[mvm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-vc/en/mvm_readiness.md
[extraction]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-doc/en/extract_select.md
