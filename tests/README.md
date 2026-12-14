# Tests

Use version-pinned positive, negative and unsupported fixtures with independent
expected outcomes. Record actual runtime and checker results. Differential
comparisons show agreement only. AST validity cannot establish faithful parsing.
See the [project progress record](../README.md#current-status) for counts,
observed results, deferred checks and blockers.

The [TEST-01 runner](corpus/README.md) (#20) combines syntax and
transport checks with literal hand ASTs, paired P/R designs and resolved
mathematical expectations. Report unavailable semantic cases as deferred.
[LIB-01 probes](capabilities/README.md) (#3) separately cover syntax and
bounded upstream checker/VC observations.

[SRC-01 source controls](source/README.md) (#8) cover S0 syntax, invalid formulas and valid upstream syntax excluded by S0, using the pinned syntax launcher only. [Hand-authored independent AST fixtures](../formal/source/fixtures.md) bypass parsing. See [source judgments](../README.md#source-judgments) for the status of their structural expectations.

## TR-01 architecture cases

[Tracer boundary examples](tracer-boundary.md) (#10) specify parser-free requests, invalid/unsupported/error cases, paired production-to-reference direction/coverage controls, process failures and future codec/adapter/export activation gates. #20 owns the corpus; #19 owns semantic checking and #18 byte transport. See [Tracer and Checker progress](../README.md#reference-generation-and-comparison) for the status of these design expectations.

- [TR-03 regression calls and traces](tracer/README.md) (#16) specify expected lookup under E1 and refusal of incomplete prerequisites.
- [TR-04 hand-authored ASTs and translation calls](tracer/translation.md) (#17) cover pending false claims, complete proof rows, missing obligations, malformed/unsupported ASTs, unjustified premises, staged goals and closure reuse/mismatch. No parser, production FOL or ATP supplies their expectations.
- [TR-05 validation](tracer/validation.md) (#19) and [TR-06 Algorithm obligations](tracer/algorithm-obligations.md) (#22) keep logical rules, admission, complete association and occurrence coverage distinct.
- [Evidence regressions](evidence/README.md) (#25) cover FOL replay, exact encoding and RUP. They neither alter the frozen corpus nor count as accepted evidence.

## Transport and parsing controls

[HOST-01 transport](host/test_wrapper.py) and [parser adapter](host/test_syntax_adapter.py)
tests cover byte, process and syntax boundaries only. See the [host instructions](../host/README.md#tests)
for the optional pinned launcher.

[TR-02/P0 fixtures](parsing/README.md) (#15) separate positive and negative
Algorithm comparisons from hand-table and real-parser representation tests.
Injected grouping corruption preserves tokens, so successful consumption and
adaptation alone cannot establish source faithfulness.
See [transport, parsing and tests](../README.md#transport-parsing-and-tests).
