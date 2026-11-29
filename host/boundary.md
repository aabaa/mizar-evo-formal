# Pure host boundary: TR-01/v1

This is the Issue [#10](https://github.com/aabaa/mizar-evo-formal/issues/10) **design**, paired with the [Tracer contract](../tracer/architecture.md). No wrapper, decoder, parser adapter or runtime is implemented. Mizar-evo syntax/semantics remain governed by the [specification pin](../docs/upstream-spec.md); the protocol labels below are our tool interface, not language extensions or upstream status names. Implementation belongs to #18.

## Allowed operations

The host reads explicitly requested source/dependency/configuration bytes, preserves them, invokes pinned tools, transports inputs/outputs and records process observations. It can enforce framing/byte/resource limits, compare exact bytes/content digests, and write output files. It never resolves imports/names, checks types, elaborates, selects alternatives/overloads, computes declaration visibility, changes logical formulas/premises, generates obligations or accepts proofs. Loading files is different from discovering semantic dependency closure: the latter remains Tracer work over explicit inputs. No hidden default core or filesystem search repairs a missing input.

A separately revisioned syntax adapter may decode upstream public pre-elaboration syntax and perform representation conversion only, as constrained by the [parser boundary](../docs/parser-boundary.md) and [source route](../tracer/architecture.md#source-route-and-trust-assumptions). Adapter code is not a semantic extension of the host. An upstream lexical-summary producer is an explicit external dependency; do not silently make the wrapper compute semantic summaries.

The wrapper may invoke an ATP **only for a specified generated obligation/context**. It transports the exact problem, revision/options, return code and stdout/stderr. Any FOL-to-ATP rendering and inverse identity map is an independently specified semantic serializer, not improvised host rewriting. `unsat`, a successful exit or a returned certificate is untrusted evidence-search output. It cannot alter `Generated`, remove prerequisites or set theorem status. Evidence checking/import remains #7/#25. No ATP is required by a pure translation call.

## Small wire envelope

Choose a single UTF-8 JSON document per request/response file, without streaming, callbacks or sessions. A process may use standard byte streams or temporary files; there is no I/O/FFI operation inside Algorithm. The envelope has exactly four fields:

| Field | Value |
| --- | --- |
| `wire` | Exactly `tr01/v1` |
| `kind` | Exactly `translate` for a request or `translation-result` for a normal response |
| `codec` | Exact runtime data-codec ID/revision selected by the #18 gate below |
| `payload_hex` | Even-length lowercase hexadecimal bytes encoding the complete pure request or result |

Reject duplicate/extra/missing keys, unknown wire/kind/codec, invalid UTF-8/JSON, non-string fields, malformed hex, trailing documents or truncation before invoking/using a result. No numeric JSON values are needed, avoiding floating-point truncation of ordinals/integers. Never normalize source bytes through JSON text. The host unwraps hex mechanically and passes payload bytes unchanged; it does not interpret the AST or semantic record. Full source/environment/dependency bytes are inside the payload; no host-side object references or implicit lookups.

**Deferred explicitly:** there is no runnable payload codec/ABI at this pin. #18 must select/version a concrete lossless codec together with the runtime, covering every SRC-01/SRC-02/LIB/FOL field and future typing/obligation records. The envelope is the selected small transport design; payload layout, record/tag allocation and external snapshot/export schema are blocked implementation decisions. No valid `codec` value or successful wire fixture is claimed today. Do not advertise a working endpoint or use a made-up codec/status to pass a check.

Before adoption, demonstrate `decode(encode(x)) = x` for representable finite input/output values, with exact bytes, arbitrary-size ordinals/integers, pair/tag identity, finite sets and ordered sequence graphs preserved. Reject unknown record versions/tags, extra/duplicate/missing fields, duplicate finite-map keys, conflicting graph entries and ill-typed records. Data decoding/representation checks may be a separately trusted runtime codec; semantic structural/subset/resolution validation still belongs to the Mizar-evo Tracer. Record the codec's trust assumption until a checked refinement exists. No host implementations of semantic validators are authorized by this gate. Large/deep payload refusal is incomplete transport, never a logical counterexample.

Wire request/result binding is recorded externally using the exact request bytes and selected Tracer/codec/runtime content identities, and echoed in the decoded result contract. Reusing output for a different request or revision is forbidden. A digest match does not authenticate the tool, dependency summaries or source-to-AST relation. Cache design is unnecessary here; if caching is added later, it must bind all those bytes/revisions and cannot strengthen assurance.

## Process outcomes versus semantic results

| Observation | Required host report |
| --- | --- |
| Runtime not configured/available, missing pinned binary/artifact/codec | `unavailable`, with the missing capability; no TranslationResult |
| Input/output byte or resource limit, timeout/cancellation | `incomplete`, stage/limit and captured bytes; no TranslationResult or normal-return claim |
| I/O/process failure, signal/crash, nonzero exit, explicit runtime failure or unexecutable operation | `failed`, actual exit/signal/runtime transcript; no TranslationResult |
| Successful process exit but missing/malformed/truncated/mismatched response | `protocol-error`; no TranslationResult |
| Successful exit and one well-formed matching result from a normally returning runtime invocation | `returned`, with the opaque result bytes and runtime observation; independent validation/semantic use still belongs to the Tracer/result consumer |

These are wrapper observation labels, not Algorithm normal-return evidence, MVM acceptance statuses or mathematical conclusions. A runtime must identify whether it returned normally or failed; exit zero alone does not establish that. A correctly typed `InvalidInput`, `Unsupported`, `ResolutionError`, `TypingError` or `Blocked` is a normal semantic return, not process failure. The host never turns an empty stdout, successful ATP run, failed Algorithm call or unavailable decoder into `Generated`. The trusted decoder/consumer checks the result variant and its consistency; merely transporting bytes does not mechanically check it.

Only publish a complete matching response atomically; retain partial output/logs as incomplete observations without passing them to evidence checking. Record tool commands/options, exact revisions, stdout/stderr, resource limits and observed return/failure separately from drafted/mechanically checked/executed/proved status. Raw logs may contain arbitrary bytes and never determine premise admissibility. No timeout proves divergence, and no normal execution proves Tracer refinement or source-to-FOL soundness.
