# TR-01 boundary examples and future checks

Issue [#10](https://github.com/aabaa/mizar-evo-formal/issues/10) defines
hand-reviewed expectations for the [architecture](../tracer/architecture.md)
and [host contract](../host/boundary.md). See [#16 regression calls](tracer/README.md)
for structural, resolution and typing controls. #16/#17/#19 own semantic
activation, #18 transport and export integration, and #20 the direction and
coverage corpus. The [Tracer and Checker](../README.md#reference-generation-and-comparison)
and [transport and test](../README.md#transport-parsing-and-tests) entries
track implementation, execution and proof status. No parser is needed to
construct the hand inputs below.

## Parser-free input path

Take the complete [25-byte SRC-01 unit](../formal/source/fixtures.md#minimal-complete-unit): seven tokens, five nodes, `Hand,0`, exact fixture snapshot, zero diagnostics/recovery. Supply the request contract revisions listed in TR-01. Define `E_empty` with `syntax_environment = I.environment` and **all other SRC-02 fields empty** (`modules`, `namespaces`, `dependencies`, `roots`, `order`, `reexports`, `symbols`, `owners`, `public_symbols`, `roles`); `dependencies` in the request is the empty exact-domain table. This is a complete synthetic mathematical request, without parser/launcher/adapter fields or installation. It has no references to resolve. It tests the structural/resolution boundary only: it does not authenticate a semantic core, erase guard obligations, or prove `contradiction`. See [translation execution status](../README.md#reference-generation-and-comparison). Generation requires #11/#14's interfaces, authenticated core inputs and the #16/#17 Algorithms. Missing prerequisites give `Blocked`. An empty obligation set or accepted theorem is never an expected substitute.

For binding/provenance, use the complete [136-byte, 84-token, 38-node hand fixture](../formal/source/fixtures.md#complete-bindingproof-fixture) unchanged with [SRC-02's explicit parameterized core environment and 20-row resolution graph](../formal/source/environment-fixtures.md#complete-src-01-proof-trace). Bind `C` to explicitly supplied artifact bytes/interface in the request dependency table; `O = External(C,0)` and `Q = External(C,1)` remain synthetic parameters, requiring authentication and [O2 core meanings](../README.md#foundations-and-logic) for actual use. This is a parser-free *family* of mathematical inputs, not an instantiated authentic runtime request. References 25/31 retain label A's identity and reference 32 retains B's identity. Their order and source occurrences survive into later provenance; B's assertion obligation is not discharged by resolving its label. Use [#14's rules](../formal/source/translation.md) to derive concrete FOL sequents.

Every mutation below uses a new immutable bundle identity and updates all source IDs/spans consistently; do not deliberately reuse an old identity for changed bytes/environment except in the identity-violation case itself.

## Required dispositions

| Case | Intended gate / outcome |
| --- | --- |
| Minimal complete hand request above, no parser installed | Constructible without parsing. Apply structural gates independently and block generation on missing prerequisites as above |
| 38-node hand proof request with supplied core parameters | Proposed 20-row binding trace only; typing/core authentication and all proof obligations remain pending |
| Unknown/mixed contract or SRC version, missing/extra field or unknown node kind | `InvalidInput`, no bundle |
| Byte partition gap/overlap, changed slice, foreign/out-of-range/reversed span, empty slice past EOF | `InvalidInput`, no resolution or bundle |
| Forward/self child, shared/orphan node, wrong sort/anchor/trivia reference | `InvalidInput` before semantic work |
| Same source identity reused with different bytes/environment/dependency binding | Contract violation; refuse when observed; no claim that one request detects all global identity reuse |
| Snapshot mismatch, dependency table key missing/extra, different interface bytes for same frozen module | `InvalidInput`; host cannot repair the environment |
| Missing endpoint/cycle/bad dependency order, unrelated module outside exact closure | `InvalidInput` under SRC-02; no implicit dependency widening |
| Error diagnostic with AST and zero recovered nodes | `InvalidInput`; an AST alone is insufficient (existing `invalid_iff.miz` is the diagnostic-only source control) |
| Recovered tree or opaque token | Recovery is `InvalidInput`; otherwise structurally valid opaque chunk is `Unsupported`; neither enters resolution |
| `Unsupported`, generic `Notation` or two syntax `Alternatives` | `Unsupported`; retain feature/raw span/candidates, never first-child selection |
| Supported carrier with duplicate local declaration/visible label shadowing | `ResolutionError` for conflict, even if no use exists |
| `by Later`, self label, out-of-proof local, missing core role | `ResolutionError` for missing candidate; no import/spelling fallback |
| Two distinct visible providers of `Object`/`Eq` | `ResolutionError` for ambiguity; swapping valid dependency order cannot choose one |
| Same provider reached by two public re-export paths | One identity under SRC-02, not two candidates; private dependency edges grant no visibility |
| Known earlier module theorem cited in local-only S0 | `Unsupported`; fragment extension required |
| E1: variable and proposition label share spelling | SRC-02/v2 permits it under the explicit owner overlay at `f3cf0b613403c4643128dae491b25c4313d18b40`. Distinct variable/citation identities resolve independently; missing roles never fall back. No normative repin or upstream acceptance claim |
| Syntactically valid restricted `for ... st`, source imports or nonlocal citations | `Unsupported` S0, never silently dropped or described as malformed upstream syntax |
| No external AST; required alternative or original-coordinate map unavailable | Parser/adapter refusal before constructing a semantic input; no fabricated root or elaborated fallback |
| Externally clean AST with incorrect bytes-to-tree grammar grouping | May pass structural validation; source fidelity remains a trust obligation, not inferred |
| Resolved label naming an unproved assertion; repeated `by A, A` | No acceptance; preserve prerequisite obligations and both written references in provenance |
| Blocked typing/core/generation stage or internal generation error after some obligations | `Blocked` for unavailable stage; failed runtime/protocol observation for unexpected failure. No partial `Generated` result |
| Forged/mismatched result request binding, duplicate JSON key, odd hex, extra/truncated document | Host `protocol-error`; no usable TranslationResult |
| Normal typed error return versus Algorithm `fail`, crash, timeout or resource exhaustion | First is semantic result; others are failed/incomplete observations without a result or non-return theorem |
| ATP success without independently checked evidence or a proved checker rule | Retain search transcript; no validation/theorem status, premise rewrite or obligation removal |

## Paired translation-validation designs

These are independent mathematical FOL examples, **not Mizar-evo source syntax, actual production exports or translations assigned to the S0 source fixtures above**. They can be constructed without a parser, production processor or runtime. Use fresh request-bound IDs, explicit signatures and empty prerequisite DAGs unless stated otherwise. All rows assume exact source/request/revision binding and justified identity/context alignment unless the row mutates it. Every bundle includes the full premise/guard/provenance ledger required by the architecture. #19/#20 must encode these under the real interface before execution. See [Checker results](../README.md#reference-generation-and-comparison).

For the propositional rows take distinct nullary predicate identities p, q, h, a nonempty domain, B empty, and empty variable contexts. `[f1, f2]` lists obligations with no premises and goals f1, f2; `h ⊢ p` abbreviates a sequent whose closed formula is `h -> p`. Assume logical conjunction/implication rules only where the row explicitly requires their later checked implementation. Countervaluations below are hand arguments for expected failure, not checked countermodels.

| ID / pair or mutation | Intended disposition / reason |
| --- | --- |
| V1: P = [p], R = [p], exact signature/context/prerequisites | Structural fast path can validate after implementation/rule justification, without any ATP or production certificate replay; p need not itself be proved |
| V2: P = [p & q], R = [p] | P suffices for R via a checked conjunction rule; equality is unnecessary. Converse fails at p=true, q=false; identity-only first stage may return `Unsupported` |
| V3: P = [p], R = [p & q] | Must not validate; same valuation as V2 makes P true and R false. Checking R -> P would wrongly pass |
| V4: P = [p], R = [p, q], with q missing from coverage | Reject incomplete reference coverage, even if all matched rows are identical; no empty/missing-obligation success |
| V5: P = [h ⊢ p], R = [p], h unvalidated | Must not validate or add h to B; h=false, p=false makes the production implication true and reference false. Production acceptance under h is insufficient |
| V6: Same V5, h explicitly admissible and justified in common B | Can validate with a checked rule under B; provenance/admissibility is part of the claim, never inferred from export |
| V7: P = [q, p], R = [p, q], distinct output IDs and reversed order | Safe complete matching can validate without positional pairing; preserve actual source/provenance and prerequisite edges |
| V8: P = [p & q], R = [p, q], or P = [p, q], R = [p & q] | Split/merge requires checked group implication and complete coverage; unsupported until those rules exist. IDs/row counts alone never suffice |
| V9: P claims p using q and q using p, no external assumptions | Reject cyclic prerequisite laundering, even when all IDs exist; never promote the cycle to B or omit its obligations |
| V10: An earlier unproved claim q is cited to establish p; its q obligation is absent | Reject missing prerequisite; resolving q's label or seeing production acceptance cannot discharge it |
| V11: Same spelling p but distinct declaration/predicate identities, or changed arity | Reject unjustified identification/wrong signature; arity-preserving spelling equality is insufficient too |
| V12: Production-only axiom, Skolem symbol or definitional extension with no model/interpretation justification | `Unsupported` or `Blocked`; do not assume soundness, equisatisfiability-to-implication, or admit it to B |
| V13: Partial export, wrong verification stage, changed source/dependency/request/revision, or forged bundle binding | `NotValidated` for detected mismatch; missing required real export gives `Blocked`. Synthetic paired designs do not establish actual export fidelity |
| V14: All formulas match but context/premise/provenance or prerequisite metadata is absent | Refuse; formula equality cannot supply complete correspondence |
| V15: Optional bridge ATP says unsat/unknown, times out or emits an unchecked certificate | No validation credit; check evidence independently or use a proved checker rule. Unknown/timeout is inconclusive, not a counterexample |
| V16: Normal `NotValidated` versus checker crash/resource exhaustion/truncated output | First is a semantic failed check; others are failed/incomplete/protocol observations with no CheckResult. None is a proved counterexample |
| V17: P or R replaced with empty bundle because translation/export is unavailable | `Blocked`/reject; only an independently established complete empty bundle denotes true. Never hide uncovered R behind empty conjunction |
| V18: V1 accompanied by a production Kernel acceptance bit or proof certificate | Validation path unchanged; production validity/Kernel assurance is reported separately via #7/#25, and source fidelity via #15 |

For variable/context controls use distinct unary predicates g, p, q, explicit free identities x,y and ordered binder contexts. The following also remain mathematical designs; they do not assert new source support.

| ID / pair or mutation | Intended disposition / reason |
| --- | --- |
| V19: Same `g(x) ⊢ p(x)` sequent with consistent capture-avoiding bound-variable alpha renaming | Can validate by alpha/context matching; keep the same assignment in premises and goal and preserve free identities |
| V20: P formula `(forall x p(x)) -> (forall x q(x))`, R closure `forall x (p(x) -> q(x))` | Must not validate by distributing closure over the implication. Two-element domain with p true at only one element and q false everywhere makes P true and R false |
| V21: P = [forall x forall y (p(x) -> p(x))], R = [forall x forall y (p(x) -> p(y))] | Reject wrong scope/identity matching; two elements with different p truth values separate them. Never rename x and y independently per occurrence |
| V22: R = [g(x), g(x) ⊢ p(x)] under the specified common local closure, P retains only the second obligation | Reject lost guard side condition/coverage. A one-element domain with g false makes P true and R false; do not erase guard prerequisites |
| V23: Wrong binder depth/order, capture, local assignment alignment, or incompatible shared locals across grouped obligations | Reject/refuse mapping even if printed formulas look alike; preserve bundle-level context relationships |
| V24: Different signatures mapped only on a subset of reference models, without reference-model coverage | Refuse; a relation that excludes inconvenient reference models cannot transfer P validity. Require the architecture's model/assignment correspondence |

V1 and V18 deliberately separate the sufficient-condition check from truth of P or R: exact equality can validate a translation relation even when neither obligation is valid. Conversely V3/V5/V20 expose false sufficiency, but a future `NotValidated` output alone would not prove their supplied hand counterarguments.

## Activation gates

#18 must add actual positive and malformed round-trip fixtures after the codec/runtime ABI is selected; no executable wire fixture can be honest before then. Test exact arbitrary-size integers, all byte values including NUL/BOM/CRLF, non-ASCII comment bytes, tag/pair identities, empty/duplicate/conflicting maps, sequence order and repeated references. Validate unknown-version/tag and overflow/depth/size failures. Keep codec checks separate from structural validation and source fidelity.

Apply those checks to both translation and comparison envelopes/results, including wrong response kinds, changed P/R/B/alignment bindings and dropped production premises/guards/prerequisite metadata. #19/#20 activate semantic direction/alignment/coverage controls independently of #18 transport tests. A real paired run additionally requires a genuine revision-bound production export; its absence must remain a capability blocker. Optional bridge serializer/evidence tests are required only if that route is implemented.

The source adapter additionally needs positive/invalid/unsupported sources under pinned lexical inputs, original-byte/preprocessing mapping controls, diagnosed-but-unrecovered and recovered/missing-AST controls, and export-sufficiency cases for generic notation/alternatives. Use existing [source controls](source/README.md) where applicable. General environment-dependent notation remains outside S0; tests must report that limit rather than silently choose semantics. Spec-derived outcomes must be compared with the independent contract, not generated from production verdicts.
