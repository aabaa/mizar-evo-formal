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
