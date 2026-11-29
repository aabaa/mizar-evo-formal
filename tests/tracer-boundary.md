# TR-01 boundary examples and future checks

Issue [#10](https://github.com/aabaa/mizar-evo-formal/issues/10): **hand-reviewed design expectations only**, not executed Tracer tests. No runtime, wire codec, structural Algorithm or translator is available. These cases exercise the [architecture](../tracer/architecture.md) and [host contract](../host/boundary.md); all semantic outcomes remain unevaluated and unproved. #16/#17/#18 own activation as their actual producers become available. No parser is needed to construct the hand inputs below.

## Parser-free input path

Take the complete [25-byte SRC-01 unit](../formal/source/fixtures.md#minimal-complete-unit): seven tokens, five nodes, `Hand,0`, exact fixture snapshot, zero diagnostics/recovery. Supply the request contract revisions listed in TR-01. Define `E_empty` with `syntax_environment = I.environment` and **all other SRC-02 fields empty** (`modules`, `namespaces`, `dependencies`, `roots`, `order`, `reexports`, `symbols`, `owners`, `public_symbols`, `roles`); `dependencies` in the request is the empty exact-domain table. This is a complete synthetic mathematical request, without parser/launcher/adapter fields or installation. It has no references to resolve. It tests the structural/resolution boundary only: it does not authenticate a semantic core, erase guard obligations, prove `contradiction` or claim real translation execution. Generation is currently `Blocked` by the missing #11/#14 interfaces/core and #16/#17 implementation. An empty obligation set or accepted theorem is never an expected substitute.

For binding/provenance, use the complete [136-byte, 84-token, 38-node hand fixture](../formal/source/fixtures.md#complete-bindingproof-fixture) unchanged with [SRC-02's explicit parameterized core environment and 20-row resolution graph](../formal/source/environment-fixtures.md#complete-src-01-proof-trace). Bind `C` to explicitly supplied artifact bytes/interface in the request dependency table; `O = External(C,0)` and `Q = External(C,1)` remain synthetic parameters, with authentication/core meaning blocked (O2). This is a parser-free *family* of mathematical inputs, not an instantiated authentic runtime request. References 25/31 retain label A's identity and reference 32 retains B's identity. Their order and source occurrences survive into later provenance; B's assertion obligation is not discharged by resolving its label. No concrete FOL sequent is invented before #14's rules.

Every mutation below uses a new immutable bundle identity and updates all source IDs/spans consistently; do not deliberately reuse an old identity for changed bytes/environment except in the identity-violation case itself.

## Required dispositions

| Case | Intended gate / outcome |
| --- | --- |
| Minimal complete hand request above, no parser installed | Constructible without source parsing; structural gates can proceed in a future Algorithm; actual execution and generation blocked as stated above |
| 38-node hand proof request with supplied core parameters | Proposed 20-row binding trace only; typing/core authentication and all proof obligations remain pending |
| Unknown/mixed contract or SRC version, missing/extra field or unknown node kind | `InvalidInput`, no bundle |
| Byte partition gap/overlap, changed slice, foreign/out-of-range/reversed span | `InvalidInput`, no resolution or bundle |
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
| Known earlier module theorem cited in local-only S0, or E1 cross-role collision | `Unsupported`; owner clarification/fragment extension required |
| Syntactically valid restricted `for ... st`, source imports or nonlocal citations | `Unsupported` S0, never silently dropped or described as malformed upstream syntax |
| No external AST; required alternative or original-coordinate map unavailable | Parser/adapter refusal before constructing a semantic input; no fabricated root or elaborated fallback |
| Externally clean AST with incorrect bytes-to-tree grammar grouping | May pass structural validation; source fidelity remains a trust obligation, not inferred |
| Resolved label naming an unproved assertion; repeated `by A, A` | No acceptance; preserve prerequisite obligations and both written references in provenance |
| Blocked typing/core/generation stage or internal generation error after some obligations | `Blocked` for unavailable stage; failed runtime/protocol observation for unexpected failure. No partial `Generated` result |
| Forged/mismatched result request binding, duplicate JSON key, odd hex, extra/truncated document | Host `protocol-error`; no usable TranslationResult |
| Normal typed error return versus Algorithm `fail`, crash, timeout or resource exhaustion | First is semantic result; others are failed/incomplete observations without a result or non-return theorem |
| ATP success without independently checked evidence | Retain search transcript; no theorem status, premise rewrite or obligation removal |

## Activation gates

#18 must add actual positive and malformed round-trip fixtures after the codec/runtime ABI is selected; no executable wire fixture can be honest before then. Test exact arbitrary-size integers, all byte values including NUL/BOM/CRLF, non-ASCII comment bytes, tag/pair identities, empty/duplicate/conflicting maps, sequence order and repeated references. Validate unknown-version/tag and overflow/depth/size failures. Keep codec checks separate from structural validation and source fidelity.

The source adapter additionally needs positive/invalid/unsupported sources under pinned lexical inputs, original-byte/preprocessing mapping controls, diagnosed-but-unrecovered and recovered/missing-AST controls, and export-sufficiency cases for generic notation/alternatives. Use existing [source controls](source/README.md) where applicable. General environment-dependent notation remains outside S0; tests must report that limit rather than silently choose semantics. Spec-derived outcomes must be compared with the independent contract, not generated from production verdicts.
