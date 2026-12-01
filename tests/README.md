# Tests

Version-pinned positive, negative and unsupported fixtures and independent expected outcomes. Differential comparisons are evidence of agreement only. [TEST-01/v1 corpus and runner](corpus/README.md) (#20) combine the supported syntax/transport routes with literal hand ASTs, independently specified paired P/R designs and resolved mathematical expectations. The runner reports each unavailable semantic case as deferred; no host semantic checker or actual production FOL export is supplied. [LIB-01 capability probes](capabilities/README.md) (#3) separately record syntax and bounded upstream checker/VC observations. Record actual runtime and checker results, distinguishing AST validity from faithful source parsing.

[SRC-01 source controls](source/README.md) (#8) cover S0 syntax, invalid formulas and valid upstream syntax excluded by S0, using the pinned syntax launcher only. [Hand-authored independent AST fixtures](../formal/source/fixtures.md) bypass parsing; their structural expectations remain drafted, not evaluated by an independent validator.

## TR-01 architecture cases

[Tracer boundary examples](tracer-boundary.md) (#10) specify parser-free requests, invalid/unsupported/error cases, paired production-to-reference direction/coverage controls, process failures and future codec/adapter/export activation gates. #20 owns the corpus; #19 owns semantic checking and #18 byte transport. They are hand-reviewed design expectations, not executed Tracer/Checker tests or checked proofs.

[TR-03 draft Algorithm regression calls and complete E1/prerequisite traces](tracer/README.md) (#16) refine the independent judgments. They remain unexecuted; syntax observations and explicit operational blockers are recorded separately.

[TR-04 concrete hand-authored ASTs and draft translation calls](tracer/translation.md) (#17) cover pending false claims, complete proof rows, missing obligations, malformed/unsupported ASTs, unjustified premises, staged goals and closure reuse/mismatch. They remain unexecuted and unproved; no parser, production FOL or ATP supplies their expectations.

[HOST-01 transport and syntax controls](host/test_wrapper.py) and [real parser adapter controls](host/test_syntax_adapter.py) are executable Python tests; see [host instructions](../host/README.md#tests) for the optional pinned launcher. They test byte/process/syntax boundaries only. Runtime codec, semantic Tracer/Checker execution, genuine production export and proof remain unavailable.

[Independent evidence regressions](evidence/README.md) (#25) add five draft Algorithm entry points for FOL replay, exact encoding and RUP. They remain unexecuted and do not alter the frozen corpus or count as accepted evidence.

[TR-02/P0 parsing fixtures](parsing/README.md) (#15) add five positive and fourteen negative draft Algorithm comparisons, six open controls, and four executable hand-table/real-parser representation tests. Token-preserving injected grouping corruption demonstrates why adaptation/consumption alone does not establish source faithfulness. No Algorithm execution or source-fidelity proof is claimed.
