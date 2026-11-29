# Tests

Version-pinned positive, negative and unsupported fixtures and independent expected outcomes. Differential comparisons are evidence of agreement only. [LIB-01 capability probes](capabilities/README.md) (#3) record actual syntax and bounded upstream checker/VC observations, with invalid source controls and explicit runtime blockers. They do not constitute a Tracer conformance corpus. Start that corpus with #20 using hand-authored AST fixtures; add external parser adapter/source fixtures as #18 becomes available. Record actual runtime and checker results, distinguishing AST validity from faithful source parsing.

[SRC-01 source controls](source/README.md) (#8) cover S0 syntax, invalid formulas and valid upstream syntax excluded by S0, using the pinned syntax launcher only. [Hand-authored independent AST fixtures](../formal/source/fixtures.md) bypass parsing; their structural expectations remain drafted, not evaluated by an independent validator.

## TR-01 architecture cases

[Tracer boundary examples](tracer-boundary.md) (#10) specify parser-free requests, invalid/unsupported/error cases, paired production-to-reference direction/coverage controls, process failures and future codec/adapter/export activation gates. #20 owns the corpus; #19 owns semantic checking and #18 byte transport. They are hand-reviewed design expectations, not executed Tracer/Checker tests or checked proofs.

[TR-03 draft Algorithm regression calls and complete E1/prerequisite traces](tracer/README.md) (#16) refine the independent judgments. They remain unexecuted; syntax observations and explicit operational blockers are recorded separately.

[TR-04 concrete hand-authored ASTs and draft translation calls](tracer/translation.md) (#17) cover pending false claims, complete proof rows, missing obligations, malformed/unsupported ASTs, unjustified premises, staged goals and closure reuse/mismatch. They remain unexecuted and unproved; no parser, production FOL or ATP supplies their expectations.

[HOST-01 transport and syntax controls](host/test_wrapper.py) and [real parser adapter controls](host/test_syntax_adapter.py) are executable Python tests; see [host instructions](../host/README.md#tests) for the optional pinned launcher. They test byte/process/syntax boundaries only. Runtime codec, semantic Tracer/Checker execution, genuine production export and proof remain unavailable.
