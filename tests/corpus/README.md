# TEST-01/v1 conformance and differential corpus

Issue [#20](https://github.com/aabaa/mizar-evo-formal/issues/20), based on
`3413c66f61fbee5e78f3950a65a262668824f615` (merged #18). This corpus contains
independent hand inputs and reasoned expectations, plus executable syntax and
transport controls. **Agreement is not correctness.** See [TEST-01 progress](../../README.md#transport-parsing-and-tests)
for recorded results, deferrals and blockers. The [#20 review](review.md)
preserves commands and observations for that revision.

## Reproduce

From the repository root, with Python 3.12 standard library:

```sh
PYTHONDONTWRITEBYTECODE=1 python3 tests/corpus/run.py --report /tmp/test01.json
PYTHONDONTWRITEBYTECODE=1 python3 tests/corpus/run.py \
  --launcher /absolute/path/to/host01-syntax \
  --launcher-sha256 EXACT_BINARY_SHA256 --require-parser \
  --report /tmp/test01-parser.json
```

Build the real launcher using the [#18 instructions](../../host/README.md#external-launcher-build).
No fake parser success or semantic interpreter is supplied. Without the binary
and digest the runner explicitly skips the real parser tests. Exit 0 means
available checks passed **with reported deferrals**; exit 1 means a test failed;
`--require-parser` exits 2 if the parser configuration is absent. Invalid corpus
identity/configuration also refuses execution. A report contains each test's
status/time and exact raw syntax observations (including source/binary/adapter
identities), independent expected dispositions and differences. It records
semantic execution as deferred, actual production comparison as blocked, and
comparison cost/coverage as null, never zero-cost/full coverage by default.
Durations are boundary observations, not checker performance measurements.

[manifest.json](manifest.json) freezes exact source and retained Algorithm
fixture bytes by SHA-256; changing one requires explicit review of the
independent expectation. Inline `source_hex` is the complete immutable source,
including EOF; it is not a lexer. The runner checks fixture integrity and
literal syntax-table correspondence only. It does not interpret the FOL
notation, evaluate `src_slice`, resolve an AST or decide semantic sufficiency.
All mathematical cases get separate deferred entries; none is counted as an
executed semantic success. The report records current manifest, pairs, runner,
resolved-fixture and [layer-contract](layers.md) digests. V07/V15's
documented counterparts and V27's three route subcases belong to their
respective V-ID groups. Do not count them as additional executions.
The unchanged #18 suite is included once, retaining
its real-export omission/duplication/unused-delimiter mutations, three comment
classes, BOM/CRLF/Unicode, repeated citations, empty/trivia units, nested-proof
refusal and binary/local-source identity interpretation control.

## Authority

Specification and parser source pin remain
[`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md).
English main chapters govern semantics; Appendix A governs normalized grammar.
Source expectations use pinned [Chapter 2](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md),
[Chapter 14 §§14.1, 14.6–14.7](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md),
[Chapter 15](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md),
[Chapter 16 §§16.2–16.5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
and [Appendix A, A.14–A.16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md).
The bounded profile is INIT-02/v1 S0 and SRC-01/v1.1; valid upstream forms
outside that profile are unsupported, not automatically malformed syntax.

Resolved mathematical cases use pinned
[Chapter 3 §3.7](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md),
[Chapter 7 §§7.8–7.9](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/07.modes.md),
[Chapter 9 §9.9](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md),
[Chapter 10 §§10.3, 10.6, 10.12](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [Chapter 17 §§17.3.4, 17.7](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md),
through the independent [SRC-03](../../formal/source/types-registration.md),
[SRC-04](../../formal/source/definitions.md) and
[SRC-06](../../formal/source/translation.md) contracts. See
[source judgments](../../README.md#source-judgments) for their draft and
proof status. The E1 owner overlay remains
`f3cf0b613403c4643128dae491b25c4313d18b40`; the D2 decision at
`589d2b234e858744c419ffa152bf45c3a57c0aa9` is not a normative repin or implemented
conditional-definition extension.

## Hand inputs

[hand-minimal.json](hand-minimal.json) literally transcribes the independent
[25-byte SRC-01 table](../../formal/source/fixtures.md#minimal-complete-unit).
Lists/numbers/pairs expand according to SRC-01 and the
[#18 field-view convention](../../host/README.md#syntax-export-snapshot-and-src-01-view).
`range` is the span's offsets with the shared full source identity; the root is
the last node. This is an inspectable mathematical hand record, **not a runtime
codec**. It has `Hand,0`, the fixture snapshot, no diagnostics/recovery, and no
parser prerequisite. S01 compares only exact bytes/tokens/nodes with the actual
external view: source/environment/origin identities intentionally differ.
A01 asks separately for direct structural validity. Syntax-table
agreement does not establish general source-to-AST fidelity (#15).

The complete 136-byte proof AST and binding expectations remain in
[translation_fixtures.miz](../tracer/translation_fixtures.miz),
[SRC-01](../../formal/source/fixtures.md#complete-bindingproof-fixture),
[SRC-02](../../formal/source/environment-fixtures.md#complete-src-01-proof-trace)
and [TR-04](../tracer/translation.md). The runner freezes and retains these,
the 31 TR-03 comparisons (including all original 24), and all 39 TR-04
comparisons plus four setup gates. No prefix/syntax/known-name observation is
promoted to dependency acceptance or Algorithm execution. SL0–SL7 separately
specify the direct `src_slice` relation and its `trc_slice` refinement: they
are not token-partition tests or Python slicing tests.

## End-to-end assurance report (#26)

Add `--assurance-report /tmp/assure04.json` to the existing runner command
to record the three separate assurance components, source identities/times and
unmeasured semantic costs/coverage alongside the raw TEST-01 report. Use different
output paths. The sidecar hashes those exact raw report bytes but supplies no
authentication, semantic result or accepted status. This reporting path always
states strict and conditional translation demonstrations as blocked: no reviewed
runtime/codec, actual complete P or generated independent R is available here.
Passing syntax tests cannot discharge #15 fidelity, #56 refinement, #23 sufficiency
or actual production stage validity. See the
[composition and author checks](../../docs/end-to-end-assurance.md).

The reporting controls run without a parser:

```sh
PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tests/corpus -p 'test_assurance.py' -v
```

## Paired bundles

[pairs.json](pairs.json) contains 35 independent **mathematical designs** with
explicit P/R rows and hand rationales. P is synthetic, never an actual export.
Strings are ordinary classical FOL notation, not Mizar syntax or an adopted
#19 schema. Nullary `p,q,h` and unary `G,U,V` have distinct opaque identities;
equality is identity, and domains are nonempty. Each case inherits exactly
the common signature/binding/empty background unless it explicitly overrides
them. `c0` has no lexical assumptions; a row's variables give its allocated
free identities under the single named assignment. Its closed obligation is
`forall variables. ((AND guards AND premises) -> goal)`. One assignment binds
both sides of that implication. All declared contexts, guards, supports and
origins are retained; a stipulated origin is an external **fixture hypothesis**,
not a manufactured source receipt. Case-local IDs never assert source fidelity.
The defaults do not supply missing premise/guard witnesses. The complete
[per-design layer mapping](layers.md) distinguishes **L** logical-rule tests,
**A** bundle admissibility and **I** integrated translation validation. I needs
both L and A plus complete coverage; logical implication never establishes A.
V07/V15's literal designs are rule-only; bounded integrated counterparts there
stipulate lexical/guard origins and justified free-ID/shared-assignment
alignment. V06/V31 have exact background/earlier-claim witness hypotheses.

Default coverage is the complete same-ID row correspondence; permutation and
split/merge cases give explicit complete group maps. A group map additionally
stipulates the source-origin correspondence for that synthetic example; it is
not justified in a real run by equal formulas alone. An omitted coverage key
is deliberately incomplete. `binding_mutations`, `row_mutations`,
`remove_fields` and metadata mutation lists mean **separate one-change inputs**
against the literal base case, never several contradictory simultaneous edits.
V14's processor/exporter changes compare against a frozen requested identity,
not a requirement that independent reference and production implementations
have the same revision. A candidate must match its own requested identity.

The target is `B |= All(P) -> All(R)`, plus full admissible correspondence.
`eligible-*` at L means only logical-rule eligibility; at I it additionally
requires the independently stipulated A hypotheses in the layer contract,
**after** rule implementation and justification. An identity-only checker may return
Unsupported on normalization/grouping/implication cases. `must-not-validate`
requires refusal and does not itself assert a checked counterexample. The
displayed countervaluations are informal arguments only. V27/V28 explicitly
separate optional bridge attempts, whole-checker outcomes and process failure
from semantic refusal. V27's inconclusive bridge or unchecked UNSAT gets no
bridge credit; independently completed structural identity on an admissible
complete bundle may validate. With no successful justified route, no Validated
result follows. The structural fast path stays available and ATP stays optional.

| Coverage | Cases |
| --- | --- |
| Identity, alpha, justified maps/normalization, separate Kernel assurance | V01, V15, V21–V22, V29 |
| Stronger goals/weaker premises; wrong direction/weaker goals/extra premises | V02–V03, V05–V07 |
| Complete matching and split/merge, missing coverage/rules | V04, V08–V11, V34–V35 |
| Cyclic/absent prerequisites and conditional laundering | V12–V13, V30–V31 |
| Shared closure, capture/identity, guards and side conditions | V16–V20 |
| Revision/request/stage/context/origin binding and unjustified extensions | V14, V23–V26 |
| Bridge-local unknown/unsupported/timeout/error/unchecked evidence, independent structural success, no successful route; process crash/incomplete | V27–V28; [route expectations](layers.md#v27-route-outcomes-and-v28-boundary) |
| Resolved input association and placeholder contexts | V32–V33; [concrete records](resolved.md#association) |

## Differences and activation

Keep independently reasoned expectations fixed when a run differs. The report
labels an unexpected syntax disposition `unclassified-difference` and fails
the check, retaining raw bytes. Review it against the cited pinned grammar and
contract; classify it as a production discrepancy, adapter discrepancy,
unsupported profile, specification ambiguity, or fixture error, with the
minimal bytes and exact identities. Fixing a fixture error requires its
independent argument. A changed production verdict alone cannot justify a
fixture change. Invalid and supported-exclusion cases are intentional controls. See the [recorded run](review.md) for finite agreement and differences.

Activation of the [resolved expectations](resolved.md) and paired cases
requires actual #18/#19 producers for H1 (Algorithm execution and codec) and
H2 (genuine complete P). Then encode these mathematical
records under the reviewed interface, bind complete independent inputs to the
output, and run against real P. Record matched/required obligation groups and
unsupported rules, input/row/formula sizes, limits and elapsed comparison cost
when measurable. No cheaper-than-production claim follows. These are activation
conditions of Issue #20. The [roadmap](../../docs/roadmap.md#assurance-and-composition)
separates #23/#56 and the #37 proof plan from Kernel and evidence assurance
under #7/#25. Full source assurance additionally needs #15.
