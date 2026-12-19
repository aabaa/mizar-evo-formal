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

[LIB-02 pin-only checks](capabilities/lib02/README.md) (#38) reuse the
LIB-01/#60 launchers for row, Template and schema capability observations,
with syntax and declaration negatives. They establish no representation
equivalence or migrated semantic implementation.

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

## Reproducing audit inputs

**FOL-01/v1 on S.** The [original investigation](../docs/semantic-checking.md)
used the frozen comparison target S. The independent reproduction records
[source and input identities](../docs/semantic-checking-reproduction.md#source-and-input-identity),
[build and input construction](../docs/semantic-checking-reproduction.md#rebuild-and-replay),
[expectations from S](../docs/semantic-checking-reproduction.md#expectations-derived-from-s)
and [raw results](../docs/semantic-checking-reproduction.txt). S rejected
duplicate declarations. The common extraction failure for the ordinary and
self-referential bodies gives no type judgment or evidence of cycle detection.

**Authored contract syntax on [the Formal pin O](../docs/upstream-spec.md).**
Use the Formal commit in each row for the [launcher](capabilities/parse.rs),
imports and file selection. Follow the [launcher build recipe](capabilities/README.md#reproduce-the-checks)
with fresh paths, including a private Cargo target. Use the indicated name
for both package and binary. Seed from O's `Cargo.lock`, build offline to add
the launcher, check dependency identities against O and repeat with
`--offline --locked`. Copy `formal/`, `tracer/`, `checker/` and `tests/` verbatim
under the input root's `src/`. Take the file lists and modes from the linked
commands. Use fresh binary, input and log paths and capture stdout and stderr
separately for new observations.

| Formal input tree | Probe and authored inputs |
| --- | --- |
| [ASSURE-03/v1 · `3923f8ad`](https://github.com/aabaa/mizar-evo-formal/tree/3923f8adcf26bfdb7fc7b98e13ec04bba4c1cb80) | `assure03-syntax-probe` with the [12-file observe command and three controls](../checker/review.md#actual-commands-and-results). Use the [corrected head's observations](../checker/review.md#owner-contract-correction-round-2026-12-01) for comparison. |
| [ASSURE-02/v1 · `f1d311b0`](https://github.com/aabaa/mizar-evo-formal/tree/f1d311b03fbdb05f5bc97fa0d4a67ea8f6d4b7e9) | `assure02-syntax-probe` with [#56's pin profile](../tracer/proof-continuation-review.md#actual-checks). Expand `tracer/*.miz` in this tree (15 files) before adding the nine named files and four controls. Later trees include `tracer/parsing.miz`. |

O's [A.9](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md#L354-L363)
supports the prefix control and lacks the ordinary two-argument call form.
[§20.2.6](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L506-L512)
requires the semicolon omitted in `invalid_return.miz`.
[§20.1.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L77-L87)
allows an `ensures` formula and [A.14](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md#L569-L579)
allows quantification. The `reject` setting for [that control](capabilities/quantified_contract.miz)
tracks a frontend limitation. Inspect the AST presence, diagnostics and
recovery counts directly. Exit zero can include expected rejections and
`observe` makes no assertion. Neither establishes typing or proof.

These instructions require no earlier temporary scripts, logs or transformed
copies. They do not recover those artifacts or the [missing orchestration
tools](../docs/migration-assurance.md#authority-and-evidence). Follow the
[independent audit guidance](../CONTRIBUTING.md#independent-audits) for new runs.
