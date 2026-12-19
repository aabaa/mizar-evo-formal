# Mizar Evolution Formal

An independent formal specification and reference translation of Mizar-evo, written in Mizar-evo itself. The primary route is translation validation: the independent Tracer constructs reference FOL obligations, and a separate Translation Checker checks that actual production obligations suffice for them under a justified common background/signature/context alignment. See [proofs and evidence](#proofs-and-evidence) for source-to-FOL correspondence, verification-condition soundness and Tracer/Checker refinement.

The upstream language specification is the starting authority; the production Rust implementation is a comparison target, not a semantic oracle. Tracer and Checker semantic algorithms are to be written in Mizar-evo Algorithm; reference generation consumes independent unresolved ASTs. Initially, a pinned external lexer/parser and a separate syntax-only adapter supply ASTs; the Host Wrapper handles I/O, execution transport and parser invocation, never semantic analysis. Source-to-AST correctness remains a trust assumption until #15’s correspondence and refinement obligations are proved.

## Shared library boundary

The approved [Phase 4 Batch 19A design](https://github.com/aabaa/mizar-evo/blob/34ce7334ca03d3fa4f9d90aced431e5952d76b77/doc/design/spec_phase4_19a_decisions.md#q6--delivery-and-quality) places the shared mathematical Foundation and executable Stdlib in [mizar-evo-base](https://github.com/aabaa/mizar-evo-base), independently obtainable from the large MML repository. Formal may consume the necessary Base packages at reviewed compatible revision pins. Base must not depend on Formal or MML. Existing LIB-01 drafts, conditional obligations, foundation-model and representation correspondence, and independent source/AST/FOL/evidence assurance remain explicit. Reconcile shared mathematical definition ownership against Base before changing imports; independent reference semantics must not use the production implementation as an oracle. G3 continues to cover the applicable imported prerequisites and entire G2 release corpus; no new release gate is introduced.

## Layout

- [formal/](formal/README.md): mathematical definitions and proofs
- [tracer/](tracer/README.md): independent reference algorithms
- [host/](host/README.md): byte I/O and runtime adapter
- [tests/](tests/README.md): conformance and differential fixtures
- [checker/](checker/README.md): independent evidence checking
- [Architecture](docs/architecture.md): research boundaries and status vocabulary
- [Roadmap](docs/roadmap.md): dependency-aware execution guide
- [Upstream specification pin](docs/upstream-spec.md), [fragment inventory](docs/supported-fragments.md) and [parser boundary](docs/parser-boundary.md)

Use [GitHub Issues](https://github.com/aabaa/mizar-evo-formal/issues) and PRs for task management. See [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md).

## Current status

Update project progress here. Keep design decisions in the [architecture](docs/architecture.md),
dependency order in the [roadmap](docs/roadmap.md) and past observations in
the linked reviews at their recorded revisions. GitHub Issues and PRs govern
completion. [Drafting, mechanical checking, execution and proof](docs/architecture.md#status-vocabulary)
are independent. Each observation below applies to the revision in its
linked report. The reports establish no semantic Tracer or Checker execution,
mechanically checked soundness proof or language verification. Counts in
fixture maps and baseline inventories apply to the listed inputs. Use the entries
below for outstanding work and subsequent checks. Status comments in the
[frozen TEST-01 fixtures](tests/corpus/manifest.json) refer to the versions
recorded in the manifest. Use this section for their current status.

[Foundations](#foundations-and-logic) · [Source](#source-judgments) ·
[Tracer and Checker](#reference-generation-and-comparison) ·
[Host and parsing](#transport-parsing-and-tests) · [Algorithms](#algorithm-obligations) ·
[Assurance](#proofs-and-evidence) · [Migration](#migration)

### Foundations and logic

[INIT-02/v1](docs/supported-fragments.md) (#2) selects the initial scope.
No row has demonstrated independent executable semantic support. The
spec-derived check designs carry no recorded parser or checker verdict in #2.
The [specification and parser source](docs/upstream-spec.md) share revision
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. Owner directions below leave
that pin unchanged. The [capability probes](tests/capabilities/README.md)
record bounded syntax, checker and VC observations. A clean temporary prefix
copy only localizes a syntax failure. Its imports remain unchecked.

[LIB-01/v1](formal/foundation/README.md) (#3) drafts foundation values,
operations and four pure Algorithm constructors. PR #30 round 1 aligns
integer values and division with pinned MML sources. The owner approved
predicate parentheses in principle. Grammar and compatibility review remain
pending. The [pinned parser rejected four revised files](formal/foundation/review.md).
The constructor file passed syntax only, with unchecked imports. Core and
library bindings, dependency and type checking, executable refinements,
execution and MML correspondence remain open. Of 52 expectations, nine
have [both local and linked source proofs](#migration) and 43 remain open.

The FOL examples below have no recorded semantic evaluation or proof.

| Draft | Scope | Open work and recorded checks |
| --- | --- | --- |
| [FOL-01/v1](formal/fol/README.md) (#4) | Finite signatures, locally nameless syntax and scoped formation by finite witnesses | The [original review](formal/fol/review.md) recorded no mechanical Mizar-evo acceptance. See [Migration](#migration) for the later local proofs. All 57 expectations, including malformed cases, are open. |
| [FOL-02/v1](formal/fol/binding.md) (#5) | Binding identity, free variables, freshness, renaming, lifting, opening/closing and capture-avoiding simultaneous substitution | [Parser rejected three files](formal/fol/binding-review.md). The 47 examples and 19 lemmas remain open. |
| [FOL-03/v1](formal/fol/semantics.md) (#6) | Set-coded interpretations, evaluation, satisfaction, consequence and substitution targets | [Parser rejected three files](formal/fol/semantics-review.md). The 54 examples and 12 lemmas remain open. Source guards and foundation-model existence remain conditional. |

### Source judgments

For SRC-01 through SRC-06 the original reviews record rejection of the
authored files at the pin and syntax-clean temporary prefix copies with
unchecked imports. See [Migration](#migration) for subsequent local and linked proofs.
No semantic execution, source acceptance, authenticated declaration or
source typing result follows.

| Draft | Scope and limits | Open work and review records |
| --- | --- | --- |
| [SRC-01/v1.1](formal/source/README.md) (#8) | Exact bytes, tokens, spans, unresolved S0 AST and [parser-free fixtures](formal/source/fixtures.md) | 70 structural expectations, including four added by #16. See the [original review](formal/source/review.md) and [slice-bound changes](tracer/resolution-typing-review.md). |
| [SRC-02/v2](formal/source/environments.md) (#9) | Explicit environments, scope, shadowing, dependency order, public re-exports and unique resolution | Two authored files and 50 open expectations, including [missing and ambiguous references](formal/source/environment-fixtures.md). See the [original review](formal/source/environment-review.md) and [E1 update](tracer/resolution-typing-review.md). |
| [SRC-03/v1](formal/source/types-registration.md) (#11) | Object/set guards, signed unary attributes and finite registration closure | [Four files, 55 examples and 19 targets](formal/source/type-registration-review.md). Correctness, termination and core/evidence integration remain open. |
| [SRC-04/v1](formal/source/definitions.md) (#12) | Fresh unary predicates and functors and unparameterized modes | [Three files, 49 examples and 15 targets](formal/source/definition-review.md). Declaration integration, static typing, definedness and receipt authentication remain open. |
| [SRC-05/v1](formal/source/elaboration.md) (#13) | Four resolved families outside S0. [45 hand cases](formal/source/elaboration-fixtures.md) include equivalent-root ambiguity and capture controls. | [Six files, 44 expectations and 18 targets](formal/source/elaboration-review.md). Source and receipt authentication remain separate. No Tracer or Checker support was added. |
| [SRC-06/v1](formal/source/translation.md) (#14) | S0 translation, independent meaning, proof skeletons and complete conditional bundles. See the [parser-free traces](formal/source/translation-fixtures.md). | The [original #14 review](formal/source/translation-review.md) recorded seven files, 47 examples and 18 targets, including staged-origin sufficiency and declaration/introduction/use ordering. The [19 open targets](formal/source/translation_lemmas.miz) include the additional helper `TrDefinitionTypeSupportBeforeDeclaration` from [#23](formal/soundness.md). [Owner decision D2](formal/source/translation.md#owner-findings-and-extension-handoff) requires explicit fallback. The #14 handoff at `44e4483` recorded upstream implementation as pending. Conditional definitions remain unsupported. |

### Reference generation and comparison

[TR-01/v1](tracer/architecture.md) (#10, PR #35 round 1) drafts the
AST-first reference and separate comparison contracts. Its [paired examples](tests/tracer-boundary.md)
are design expectations. The [round 1 review](tracer/review.md) records
independent review of the revision as pending. The [host contract](host/boundary.md)
separates transport from semantic work.

[TR-03/v1](tracer/resolution-typing.md) (#16) drafts structural preflight,
resolution, finite type/attribute closure, conditional support and frozen
declaration checks. It fixes empty-slice bounds and applies the owner’s
E1 overlay (PR #34, `f3cf0b613403c4643128dae491b25c4313d18b40`).
In [#16 round 1](tracer/resolution-typing-review.md) the pinned parser rejected
the five implementation files and the regression file. The [five test
Algorithms and 31 comparisons](tests/tracer/README.md) remain unexecuted.
The E1 and prerequisite traces specify expected outcomes by hand. No independent
resolver run is recorded for the [SRC-02 source designs](tests/source/resolution.miz).
Executable predicate/library bindings, authentication, runtime and proofs
remain open, including order independence and conflict-complete conditional
typing. No accepted environment or upstream acceptance is claimed.

[TR-04/v1](tracer/reference-translation.md) (#17) drafts S0 FOL generation,
staged registration/definition goals and exact-input typing snapshots.
The [#17 review](tracer/reference-translation-review.md) recorded rejection
of all seven authored files. Their temporary prefix copies passed syntax
with unchecked imports at that revision. [Later checks in #24](#proofs-and-evidence)
found failures on revised prefix copies. The [seven test Algorithms with
43 checks](tests/tracer/translation.md) use hand-authored ASTs and remain
unexecuted. Public request and diagnostic integration, authentication,
executable bindings, runtime/codec and sufficiency/refinement proofs remain open.

[TR-05/v1](tracer/validation.md) (#19) drafts the separate pure Translation
Checker. [Six test Algorithms and 54 comparisons](tests/tracer/validation.md)
across three layers remain unexecuted. The [nine original soundness, embedding
and closure targets](formal/validation_lemmas.miz) remain open alongside two
helpers added by #24. [The #19 review](tracer/validation-review.md)
records rejection of five authored files and missing runtime, library,
codec, authentication and genuine complete production export. It reports no
Checker invocation or comparison result. No measurements of semantic
comparison cost are recorded. Production validity remains separate.

### Transport, parsing and tests

[HOST-01/v1](host/README.md) (#18) implements byte I/O, bounded process
transport, failure observations and a separate syntax-only adapter for
import-free S0 using the pinned external parser. Broader environment-sensitive
export remains deferred. Seven of the [25 recorded tests](host/review.md)
cover byte/process transport. The other 18 require the launcher.
Cases include invalid inputs, complete code-token
consumption and independent SRC-01 tables. Runtime/codec and actual complete
production export remain unavailable (H1 and H2 respectively). Syntax
observations confer no acceptance.

[TR-02/P0](formal/source/parsing.md) (#15) selects [certificate checking](docs/parsing-route.md)
for bounded closed formulas. Three draft checking Algorithms and
[19 comparisons](tests/parsing/README.md) (five positive, fourteen negative)
remain unexecuted. The [review](formal/source/parsing-review.md) records four
parser/representation tests including token-preserving wrong grouping.
Four authored Mizar files failed syntax. The fixture passed with unchecked
imports. The checker prefix copy still failed at quantified headers.
Six lexical/structural controls, five auxiliary targets and the P1–P9
obligations remain open, including specification adequacy, refinement,
soundness, certificate and producer completeness and
[HOST-01 correspondence](formal/source/parsing.md#host-01-source-correspondence-b1n1).
The #15 draft at `91e046a` reported no installed certificate exporter
or automatic P0 profile conversion. The route decision records independent
review as pending.
The initial parser, export, adapter and build remain trust assumptions.

[TEST-01/v1](tests/corpus/README.md) (#20) provides a corpus runner,
version-bound source and hand ASTs, 35 paired-bundle designs and resolved
release/model-expansion regressions. Of 103 cases, [recorded runs](tests/corpus/review.md)
passed 37 with the parser and seven without it. The remaining cases were
deferred, including all 66 semantic groups. In the parser run all twelve
source dispositions matched expectations. Semantic comparisons and actual production export
remain blocked or deferred. Agreement supplies no proof.

### Algorithm obligations

[SRC-07/v1](formal/source/algorithms.md) (#21) drafts initialized scalar-block
transitions, reference VCs and prerequisite packages. [37 hand case groups](formal/source/algorithm-fixtures.md),
17 expectations and 11 theorem targets retain source, stage and model
assumptions. The [parser rejected all six files](formal/source/algorithm-review.md)
at the predicate-parentheses boundary. Temporary prefix copies pass syntax
with unchecked imports. Source-to-block authentication, prerequisite
composition, execution and proofs remain open, including partial and total
soundness and checkpoint erasure.

[TR-06/v1](tracer/algorithm-obligations.md) (#22) drafts VC generation and
conservative comparison via #19. [Five test Algorithms and 34 groups](tests/tracer/algorithm-obligations.md)
remain unexecuted and preserve #21's fixtures and expectations.
At [#22](tracer/algorithm-obligations-review.md) the parser rejected five
files. The fixture passed syntax with unchecked imports and all six temporary
prefix copies passed at that revision. Source/static/direct bindings, executable
library, runtime/codec, complete export, refinement and sufficiency remain open.

### Proofs and evidence

[ASSURE-01/v1](formal/soundness.md) (#23) connects S0 correspondence, staged
reference sufficiency and Algorithm VC soundness with [concrete STG1 targets](formal/soundness-stg1.md)
and stage-local P-to-R composition. Four authored derivation bodies, helpers
and all main targets remain open. [Blockers](formal/soundness-review.md)
include predicate syntax, foundation/FOL/source proofs, model expansion,
authentication and transfer/refinement.

[ASSURE-02/v1](tracer/refinement.md) (#24) drafts normal-return contracts
for all 55 TR-03–06 Algorithms, closure and coverage invariants, helpers and
two stage-transfer derivations. [The #24 review](tracer/refinement-review.md)
records predicate-parentheses and quantified-header blockers. All 18 authored
files in that check failed syntax. Five temporary prefix copies also failed,
including `conditional_types.miz` from TR-04 and `algorithm_data.miz` from
TR-06. [Round 2](tracer/refinement-review.md#round-2-owner-contract-correction-and-self-review)
reports the same five prefix failures. The [14 representation controls](tests/tracer/README.md)
and [ten round 2 cases](tests/tracer/refinement.md) remain unexecuted.

The owner closed the #24 draft milestone after PR #55. [Issue #56](https://github.com/aabaa/mizar-evo-formal/issues/56)
retains all proof criteria, including Tracer refinement, Checker soundness
and stage transfer. This includes obligations labeled #24 in prior reviews
and the [validation](formal/validation_lemmas.miz) and [composition](formal/soundness_lemmas.miz)
source comments.
Its [continuation check](tracer/proof-continuation-review.md)
records rejection at the pin and at upstream `72436f8a808a9f03924b5f41506a5bba4ae4156f`.
No ASSURE-02 contract or proof has mechanical acceptance. Library and proof dependencies
remain open independently of runtime, codec, authentication and export.

[FOL-04/v1](formal/fol/evidence.md) (#7) drafts FOL replay and ordered-hint
RUP with [explicit SAT composition](formal/fol/sat-evidence.md).
[52 hand groups](formal/fol/evidence-examples.md), including malformed
and wrong-context inputs, and [nine soundness targets](formal/fol/evidence-review.md)
remain open. The #7 review recorded rejection of all three authored files
and syntax-clean prefix copies with unchecked imports. [PERF-D07](formal/fol/evidence.md#authority-and-limits)
is a separately pinned owner direction.

[ASSURE-03/v1](checker/README.md) (#25) drafts independent RUP/FOL replay,
exact FullTruthTableTseitin/v1 reconstruction and FOL-to-SAT composition.
All evidence Algorithms, including the [five regression entries](tests/evidence/README.md),
remain unexecuted.
The [parser rejected seven implementation/specification files](checker/review.md).
The five fixture/test files pass syntax with unchecked imports. Six additional
targets and the FOL-04 targets remain open. No soundness or refinement
target is proved. Runtime/codec, executable bindings, invocation
authentication, normal-return refinement (including [recursive encoding](checker/contracts.md))
and production correspondence remain blocked or open. No evidence acceptance or production
Kernel verification is claimed. Structural #19 validation has no evidence
replay dependency or integrated ATP bridge.

[ASSURE-05/v1](formal/proof-plan.md) (#37) inventories [146 correctness
targets and 542 open examples](formal/proof-plan-inventory.md) at its
baseline, with sketches and 28 open helpers. The [plan review](formal/proof-plan-review.md)
records the stronger old-formula preservation target with new-signature
formation and the staged, Algorithm and evidence follow-ups. The plan
supplies no proof bodies. The [owner closed #37](https://github.com/aabaa/mizar-evo-formal/issues/37#issuecomment-7285376672)
for planning and statements only. The first proof slice uses #39 foundation
lemmas for #40 registration closure. See the [roadmap](docs/roadmap.md#assurance-and-composition)
for the soundness, refinement and evidence work.

[ASSURE-06/v1](formal/assure06.md) (#39) records a pin-only proof capability
slice against the unchanged #38 representations. The original pair proof
parses in isolation but stops at the bounded theorem-candidate profile;
five full foundation/FOL/source inputs fail syntax. One set reflexivity
control reaches native Kernel acceptance under release policy. No project
target gains proof credit. Full #37 coverage is retained and #39 stays open.

[LIB-02/v1](formal/representation-refactoring.md) (#38) stages a read-only
row view and exact old/new correspondence obligations, including the owner
examples for event/stage domains, Result payloads and signature arities.
The [pin-only probes](tests/capabilities/lib02/README.md) parse the record
but stop at Algorithm typing; Template/schema headers fail syntax.
No semantic definitions or external contracts migrated. Review and a
supported checked implementation slice remain open; #38 is not complete.

[ASSURE-04/v1](docs/end-to-end-assurance.md) (#26) connects the existing
stage-transfer, reference sufficiency and source-meaning targets, with exact
whole-request and actual production evidence association. The TEST-01 runner
can emit a separate three-component blocked-assurance report. Strict source-level
verification and the conditional actual P/R demonstration remain blocked by
source fidelity, proofs, authentication, H1/H2 and production validity. Syntax
observations confer no semantic validation. See the unit's
[author verification](docs/end-to-end-assurance.md#author-verification-and-handoff)
for commands, results and bootstrap trust limits.

### Migration

The [#60 design](docs/migration-assurance.md) records the frozen baseline,
processor #32 correction and approved processor #33 design. Integration and
admission remain pending. The proposed [membership](docs/migration-assurance.md#membership-identity-and-checking-stages)
and [chain](docs/migration-assurance.md#ordered-predicate-chains) controls have no recorded execution.
Cross-edition equivalence and the [pilot observations](docs/migration-assurance.md#readiness-and-acceptance-observations)
are unverified. Compiler checks of the record-to-set uses are pending.
The [recorded Base revision](docs/migration-assurance.md#authority-and-evidence)
contains bootstrap documentation only. No dependency, proof status or release
gate changes follow. The [M1c scheduling proposal](docs/migration-assurance.md#m1c-scheduling-proposal)
awaits separate owner and Muse review.

At migration target S, the [FOL-01 syntax draft tested in #65](docs/semantic-checking.md)
(`formal/fol/syntax.miz`) passed parsing and declaration collection.
The type runner stopped at input extraction.
[Independent reproduction in #66](docs/semantic-checking-reproduction.md)
confirmed these observations and the rejection of a duplicate declaration.
That run gave no verdict on type correctness or cycle detection.

At processor #121 the [direct local check](tests/parsing/subsettrans/finite-data.md#sequence-proofs-and-base-correspondence)
under release policy accepts the complete [FOL-01 source](formal/fol/syntax.miz).
After 57 definitions, three theorems are proved locally against those
definitions and the processor's built-in TG basis. `FolSequenceDomain`
recovers the natural length, graph and set members of the domain.
`FolPrefixAtLength` supplies the original graph as the prefix when lengths
agree. For any retained key and old value, `FolPrefixRow` supplies the
pair and its set coordinates. The check rejects the graph as its own
domain, an arbitrary length and a row without the retained-key guard.
The pin still rejects the file's syntax. At #121 the
public interface loader stops at `declaration.unsupported-interface`.

For [#60's strict importing SubsetTrans pair](tests/parsing/subsettrans/README.md#whole-pair),
17 fixture tests passed using [#71's captures](https://github.com/aabaa/mizar-evo-formal/pull/71).
The hand coordinates matched both syntax views. Direct child checks rejected
misplaced wrappers and a citation moved inside the formula.
The nine strict import tests in #71 include a separate production receipt
check.

[Algorithm probes](tests/parsing/subsettrans/algorithm-checks.md) parse
the seven local files individually at the pin and processor #88. At the pin
six dependencies fail syntax and local collection misidentifies the two
`SrcInput` selectors. At #88 all 13 pass local declaration collection.
Explicit aliases remove the import collision. Loading at #88 stops at the
public functor interface. At [processor #113](tests/parsing/subsettrans/finite-data.md#processor-comparison-and-handoff)
the zero functor module loads, but a public Structure blocks loading.
None of these checks reaches linked pilot typing.
The [finite-data proposal](tests/parsing/subsettrans/finite-data.md)
maps the required operations to Base source and remaining Stdlib work.
At processor #116 a separate [one-slot Boolean example](tests/parsing/subsettrans/finite-data.md#one-slot-execution)
passed bounded postcondition and total-return checks. The processor runtime
returned present at index 0 and absent at 1 after appending zero. Six
altered bodies were rejected. Importing a computation stopped at
`e5.profile`. The [original singleton](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/singleton.miz) and
[nine-case gate file](tests/parsing/subsettrans/gates.miz), including
`[0,1]` with Space before Code, parse individually at the pin and #116.
The gate type probe stops at `algorithms.unsupported_source_types` on
both. Those runs did not reach linked typing or execution. At #116 all six
derivations were open.

For #60, the original [seven foundation proof drafts](formal/foundation/collection_lemmas.miz)
and [15 example arguments](formal/foundation/examples.miz) cover graphs,
lookup, sequence prefixes, append and replacement. Both files failed syntax
at the pin and passed local declaration collection at #140. In the original
checks on #121, linked loading stopped at `declaration.unsupported-interface`.

The [#121 proof probes](tests/parsing/subsettrans/finite-data.md#sequence-proofs-and-base-correspondence)
record 38 successful modules and 104 expected refusals. With local copies of
the required definitions, the checker accepted the absent lookup witness
and uniqueness, the pair equations, and Base's empty graph, restriction
and read laws. In `PlanLookupExistsUnique`, the case `k in A` remains open.
The [comparison file](tests/parsing/subsettrans/comparison/witnesses.miz)
parses at the pin and #140. Importing [Base's edition 2025 package](tests/parsing/subsettrans/finite-data.md#base-package-control)
at #121 stops at `incompatible source edition`. Loading the same relations
source as a local 2026 module stops at `declaration.unsupported-notation`.
The [#79 results](https://github.com/aabaa/mizar-evo-formal/pull/79)
record the earlier development-policy checks.

For [strict nonempty prefixes](tests/parsing/subsettrans/finite-data.md#strict-nonempty-prefixes),
processor #121 checked five additional comparison laws in separate local modules.
`SingleRowRange` gives the range of a singleton subgraph. `RangeAtKey`
characterizes the range after cutting to one key and a carrier V.
`FirstOfTwo` proves the exact singleton result and its range with both
old values supplied explicitly, including when they coincide.
`PrefixShape` recovers set witnesses given the old row shape.
`PrefixRow` proves retention assuming agreement of the pair codes on
product membership and coverage of the old value. For arbitrary R,
direct introduction into range(R) reached `kernel.theorem.unproved`.
The explicit `take i` block parsed but stopped before the kernel at
`subset.source.unsupported_or_inconsistent`. The direct retry of
`PlanSequencePrefix` with all three local FOL lemmas was unproved.

**Eighteen original statements have local and linked source proofs.**
All eighteen now have proofs in their original files. The [last four](tests/parsing/subsettrans/offsets.md)
use the closed collection prefix and the full mathematical singleton
module on comparison processor #158. Their [Base #5 comparison](#field-projections-and-original-statements)
proofs remain historical evidence. Each statement counts once. Of the eleven through processor #149, seven passed on
[processor #143](https://github.com/aabaa/mizar-evo/commit/ed81b37db0f9940f39bac594e9447489661e2da9).
Three map examples and the sequence prefix pass on [processor #149](https://github.com/aabaa/mizar-evo/pull/149).
Five of the first seven had already passed on
[processor #140](https://github.com/aabaa/mizar-evo/commit/829b6604f4c747c5a181864d03923f2c3645eada).
The [public import checks](tests/parsing/subsettrans/finite-data.md#linked-source-proofs)
for those eleven use the original module paths, complete dependency files
and the entry prefix before its first open theorem. The Kernel checks the named rows
and the release policy accepts the sequences. Local and linked counts
overlap. The full example and collection lemma files
stopped at intake in those checks. The probes neither consume nor issue reusable
theorem artifacts.

| Existing targets | Local | Linked | Open |
| --- | ---: | ---: | ---: |
| Foundation (68) | 13 | 13 | 55 |
| SRC-01 (70) | 4 | 4 | 66 |
| Pilot (6) | 1 | 1 | 5 |
| SAT encoding helpers (5) | 0 | 0 | 5 |
| Comparison targets left open in #85 (2) | 2 | 1 | 0 |

[SrcReversedSliceInvalid and SrcExtraDetailInvalid](formal/source/examples.miz#L33-L79)
each use the singleton {0} to distinguish 1 from 0. The first projects the
endpoint order from `SrcSliceDef` and the second projects the zero detail
requirement from `SrcCoreShapeDef`. The checks include the earlier
[SrcNonnaturalEmptySliceInvalid](formal/source/examples.miz#L5-L10) and
all three fixture definitions. The [past-end slice](formal/source/examples.miz#L127-L136)
remains open. Its direct proof attempt on #121 and #130 was unproved,
including the separate goal 2 ∉ 1.

[SrcMissingTokenInvalid](formal/source/examples.miz#L90-L109) rules out
an empty token table for one zero byte. It closes one existing target
in both the local and linked 198-item prefixes at #140. The new
[SrcEmptyTokenTable](formal/source/examples.miz#L81-L89) characterizes
the general case. Length must be zero, the source must be a byte
sequence of that length and the identity must be valid. Dropping any
one condition or [restoring the matching token](tests/parsing/subsettrans/finite-data.md#empty-token-table)
in the negative claim reaches `kernel.theorem.unproved`. The positive
[empty and single-token partitions](formal/source/examples.miz#L150-L157)
remain open.

The complete [SRC-01 syntax](formal/source/syntax.miz), [FOL binding](formal/fol/binding.miz)
and [RUP](formal/fol/rup.miz) entries pass linked source checking on #140
with 190, 98 and 78 items respectively. Syntax includes four source laws.
Binding adds 25 definitions to FOL syntax and integers. RUP adds 18 to
FOL syntax. The binding and RUP soundness obligations remain separate.

For [the initial empty read](tests/parsing/subsettrans/finite-data.md#empty-read),
#140 checks a local equivalence between the entire `EmptySequence` goal
and naturalness of zero. Direct citations for the unconditional goal
and for A ⊆ ∅ implying A = ∅ failed there. The [later proof](#field-projections-and-original-statements)
introduces the empty subset explicitly.

The [local probes](tests/parsing/subsettrans/finite-data.md#absent-reads-and-slice-bounds)
combine the required modules. The [six collection laws](formal/foundation/collection_lemmas.miz#L9-L59)
and [four slice and token laws](formal/source/syntax.miz#L595-L624) check
at #121 and #131. The three new collection proofs count separately from
the existing goals. `LibOutsideSequence` distinguishes the guards on two
absent reads and rules out replacement. `LibReadSameValue` characterizes
writing back to the original graph after a non-None read. `LibReplaceAtKey`
proves that repeating a write is valid and tests a candidate value against
the proposed output graph.

At both revisions the [version and diagnostic arguments](formal/source/examples.miz#L359-L371)
reach `kernel.theorem.unproved` with only `open` removed in the local
probe. Both remain open. Including the fixtures at #121 stopped at
`checker.definition.result_type` in #82. The pin rejects the authored syntax.

The [public import probes](tests/parsing/subsettrans/finite-data.md#public-import-controls)
load the original client and its short prefix. Both stop at
`checker.definition.context` on [#130](https://github.com/aabaa/mizar-evo/commit/4d4e483c3df3d13a1830545103b4cd5686995f00)
and at `checker.definition.unknown` on [#131](https://github.com/aabaa/mizar-evo/commit/61f80a30e885199a9f50d280357ab89986067b95).
The three-module functor example passes the registration view
check on #131. On both revisions citing a single imported predicate
definition still stops at `checker.definition.citation`. A diagnostic
split importing 36 functors passes with zero registration views.
The slice predicate and its citation remain local to the scratch client.
Putting all 190 preceding items in the producer instead stops at
`checker.definition.citation` on both revisions. Even the first definition
of [integers](formal/foundation/integers.miz#L4-L15) stops at
`checker.definition.unknown` with its FOL import. An unused `FolSignature`
beside `fol_zero` blocks collection of a client proving x = x at
`subset.source.unsupported_or_inconsistent` on those revisions.

[ReplaceOutOfRangeInvalid](formal/foundation/examples.miz#L24-L26)
cites the imported `LibReplaceDef` and `FolZeroDef`. The block moved
intact ahead of the open examples for #140. It first checked locally on [processor #135](https://github.com/aabaa/mizar-evo/commit/7ab6fa40d09472b44a0d5cef45a61da711a5683a).
Replacing at key 0 in a sequence of length 0 would require 0 ∈ ∅.
The [#135 release probe](tests/parsing/subsettrans/finite-data.md#replacement-at-length-zero)
returns the exact theorem after 105 local definitions. Reversing the claim
or omitting either citation reaches `kernel.theorem.unproved`.

[OptionAndResult and NaturalIntegerInclusion](formal/foundation/examples.miz#L28-L117)
pass locally and through public imports at #143. The first checks None,
Some(0), Ok(0) and Err(1) against their carriers. The second proves
integer membership for both representations of each natural, including
the zero case. [Witness and carrier controls](tests/parsing/subsettrans/finite-data.md#option-result-and-natural-integers)
cover both proofs. [Minimal upstream examples](tests/parsing/subsettrans/finite-data.md#minimal-upstream-cases-for-quantified-premises)
isolate uses of quantified premises that were unproved there. Option tag separation,
the singleton read, integer arithmetic and MML correspondence remain open.

At #149 the [three map examples](formal/foundation/examples.miz#L119-L169)
pass locally and through imports (116 items). The unused import of
collection lemmas contributes no row. The empty domain rules out
both a junk element and an extra pair. Totality rules out an empty graph
on a singleton domain. The [controls](tests/parsing/subsettrans/comparison/imports.sh)
remove the offending element or missing key, admit the extra pair's key
or swap coordinates of the proof witness. Each fails in the Kernel.
The complete file still stops at source intake.

In a [separate search](tests/parsing/subsettrans/finite-data.md#direct-attempts-on-the-foundation-statements)
all 68 foundation statements reached `kernel.theorem.unproved` at #121
with definition citations alone, at #130 with three collection theorem
labels and at #131 with all six. At #135 the definition-only search
accepts just the replacement theorem. The same processor now checks
the Base range projection from a row and the stronger RangeCut without
an explicit range condition.

At #140 [PairAgreement and BaseRestrict](tests/parsing/subsettrans/finite-data.md#restriction-and-pair-membership)
check locally. Only PairAgreement closes an existing comparison target.
The new Base law restricts arbitrary R to keys in m with object coordinates.
Replacing the Base pair in the membership test by the equal Formal pair
reaches `kernel.theorem.unproved` there. The [paired replay](tests/parsing/subsettrans/finite-data.md#restriction-and-pair-membership)
across [processor #146](https://github.com/aabaa/mizar-evo/pull/146) changes
from unproved to checked on identical input. The same witness proves [Restrict](tests/parsing/subsettrans/comparison/witnesses.miz#L147-L158)
locally at #148, including in the combined 65-item comparison.
The one linked comparison result in the table uses a scratch 2026
manifest for the unchanged X-DATA sources. Restrict alone and the
retained-row equivalence each pass with 84 items through public imports.
The original 2025 dependency fails to load. Even with the 2026 manifest,
the complete witness file stops at intake. No proof artifact is reused.
At #148 the graph and combined prefix goal remain unproved. At #149
both pass under the same comparison manifest, with the full 84-item
sequence also checked locally for the combined goal. This is a comparison
proof of the original `PlanSequencePrefix` statement using X-DATA.
[Base #4](https://github.com/aabaa/mizar-evo-base/tree/e8b18b28620e8864d9b3e2708c38e61d24ae0771/foundation/src)
publishes no `base.relations` module. The real-package control stops
at `path.UnknownModule`. [LibPrefixAtZero](formal/foundation/collection_lemmas.miz#L61-L72)
checks locally and through public imports. It uses the original
naturalness guard and handles the empty prefix even when R is nonempty.

**The original [PlanSequencePrefix](formal/foundation/collection_lemmas.miz#L74-L113)
also checks independently of Base at #149.** The Formal proof separates
rows of R at keys in m. It uses the input graph for totality and
functionality and supplies both set coordinates for each retained pair.
The [local and linked prefixes](tests/parsing/subsettrans/finite-data.md#formal-prefix-witness)
each check 100 items, including the original theorem at index 99.
Only this Formal proof adds one to the existing targets. The whole file
still fails source intake and O still rejects its syntax.
General addition, concatenation and admission of `pc_concat` remain open.

The [instance and countermodel drafts](formal/fol/sat_evidence_lemmas.miz#L12-L62)
keep one model and assignment across every row of F. They depend on
open replay soundness and model extension for the exact initial CNF.
The complete file passes syntax and local declaration collection on
#140 and stops at intake in the linked check. At the pin the SRC-01
example and SAT evidence lemma files fail syntax.

The [addition, append and child order drafts](formal/fol/encoding_lemmas.miz#L7-L91)
keep their original statements and remain open. On #121 and #131,
[local checks](tests/parsing/subsettrans/finite-data.md#addition-and-append-in-the-sat-encoding)
accept both addition clauses at fixed witnesses and three individual
steps for copying a row back, locating the appended value and checking
the final bit. All five mutations reach `kernel.theorem.unproved`.
The full addition equivalence reaches that same diagnostic, as does
equivalence of two separately quantified nonemptiness predicates,
even with identical binder spelling. A direct alias passes.
The append and child proof blocks stop at
`subset.source.unsupported_or_inconsistent` and the direct citation
attempts reach `kernel.theorem.unproved`. They still need exact graph
lookup and the transfer of quantified facts.

At #140 the two nonemptiness predicates with renamed binders check,
but the full SAT addition equivalence remains unproved. The new
[exclusion argument](formal/fol/encoding_lemmas.miz#L93-L137) relates
a true literal to a mismatching coordinate. Its [proof block](tests/parsing/subsettrans/finite-data.md#truth-of-an-exclusion-clause)
stops at intake and direct definition citations reach
`kernel.theorem.unproved`. The [truth valuation draft](formal/fol/encoding_lemmas.miz#L139-L206)
uses a single model and assignment. Bounded separation, pair injectivity
and graph lookup remain obligations. The file passes syntax and local
declaration collection on #140. Linked checks of the complete semantics,
encoding and encoding lemma files each stop at source intake. At the pin,
the SRC-01 example and SAT lemma files both fail syntax. All five SAT
helpers remain open.

**Importing Algorithm pilot (#60).** At [processor #142](https://github.com/aabaa/mizar-evo/commit/b2822ce17258d2315341b6d0eb8f153459c94768)
the [full new laws file](tests/parsing/subsettrans/laws.miz) checks
with complete public dependencies under the release policy. The same
three proofs check locally. They establish the zero row given an append
witness, the precise outside-domain option test and pointwise guard
regrouping. No proof artifact was reused. Neither append correspondence
nor option tag separation follows. All six original pilot statements
were still open at #142. [The probes](tests/parsing/subsettrans/comparison/imports.sh)
also isolate a definition existence failure at the first P0 operation
`PcAddDef`.

The [caller](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/calls.miz), [reference](tests/parsing/subsettrans/reference.miz)
and [identity check](tests/parsing/subsettrans/check.miz) pass individual
syntax at O and #142. Both local type checks stop at
`algorithms.unsupported_source_types`. At #142 the package CLI requires
one Mizar source. Separately the complete singleton fails public interface
loading. Its Algorithm prefix retains all imports and the contract, but
the reference probe cannot resolve `src_seq1`. For the whole pair and terms
it stops at `pilot_start` and `pilot_child` respectively. No linked
Algorithm typing, Core lowering, executable, run or contract verification.

At [processor #148](https://github.com/aabaa/mizar-evo/commit/940592fbecdf64e32d0da1e902ffbf3db85f0ddf)
the singleton Algorithm prefix and caller pass public reference checks
(20 and 33 references). The [upstream cases](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7787433638)
separate the full file's lemma loading failure, the CLI source limit,
local set identity typing and Structure argument signatures.

For [#88 N2](tests/parsing/subsettrans/README.md#normal-return-across-the-two-calls),
the two postconditions now share match equivalence and equality to
every valid pair of tables on a match. Six new [row laws](tests/parsing/subsettrans/rows.miz)
pass local and complete linked source checks at #148 (198 items).
They cover conditional binding uniqueness, three pointwise implications
or equivalences, the nonempty singleton and a stored row. The actual
Algorithms pass individual syntax at O and #148. Table existence,
tag separation, full uniqueness, linked Algorithm typing, contract
verification and executable refinement remain open.

At #149 [five more pilot helpers](tests/parsing/subsettrans/tables.miz)
pass both locally and through imports (203 items). They give total and
functional lookup in a proposed sequence, a witness for each recognized
tag, agreement of the constructed row with every binding at a fixed
candidate, separation from zero and a conditional normal-return step.

Six [further helpers](tests/parsing/subsettrans/tables.miz#L118-L270)
check locally and linked at #149 (214 items). They give row witnesses and
uniqueness at a common candidate, the first-hit test and the occupied
append step. For fixed sets of valid tables the last two prove the
quantified transfer through both calls, including the early returns.
This gave 20 pilot helpers (3 + 6 + 5 + 6), separate from the eleven
existing targets and one linked comparison target.
[Single-position coverage and the loop invariants](tests/parsing/subsettrans/README.md#from-a-scan-to-a-table)
in the Algorithm remain drafts. Instantiating the following laws with
the matched inputs, establishing the scan and arithmetic premises,
proving extensionality and checking the full contracts were still open at #149.

At [#149](https://github.com/aabaa/mizar-evo/commit/89d537e82c50c182686f9863d20bdd937382aa26)
[eight more helpers](tests/parsing/subsettrans/README.md#checked-steps-for-the-three-loops)
check locally and through full imports. The [scan](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/scan.miz)
tracks one matching position across each anchor step, group advance
and exit. The [table construction](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/occurrences.miz)
uses local row availability and a common choice at each key. It derives
functionality and builds a sequence. All tables fitting that relation
agree row by row. The step to family equality assumes sequence
extensionality. Prefix initialization requires naturalness of zero and
preservation requires the specified append facts. This brings the
pilot helper count to **28**, separate from 11 existing linked targets
and one linked comparison target. No additional original goal closed.

The [five-definition comparison](tests/parsing/subsettrans/finite-data.md#five-base-declarations-for-the-prefix)
uses a scratch copy of Base #4 with the preserved X-REL definitions.
The prefix client passes with 66 items. The unmodified official package
still lacks the module. No dependency or processor pin changed.

With [processor #150](https://github.com/aabaa/mizar-evo/commit/14fcd9f1ddd8d9832c33ca3fcf0e16eb9764b6d2),
the [public Boolean caller](tests/parsing/subsettrans/comparison/caller.miz)
and the original one-slot comparison both execute after ordinary
`cargo mizar check` and `build` using Base #4. Both return true at 0
and false at 1. The [replay](tests/parsing/subsettrans/comparison/public.sh)
observes the presence bit. It supplies no set-valued option or proof
of the representation. The set-valued singleton and caller stop at
interface loading, and their prefix run stops at the `fol.syntax`
signature check.

At [processor #151](https://github.com/aabaa/mizar-evo/commit/438a5a1b990d46d474b07ac157242bff017098b5)
the Boolean regression still executes. Both set packages now reach
`fol.syntax: name.unsupported-signature` in ordinary check and build.
The [selected set Algorithm comparison](tests/parsing/subsettrans/finite-data.md#selected-set-algorithm)
types and lowers `pilot_read_after_append` from both the complete file
and its 23-line prefix. Whole-file references still stop at A1.
Bare Rust compilation lacks eight operations. With the processor team's
experimental providers the two emitted bodies run. Both raw reads give
zero. Index 0 returns Some(0), 1 returns None and 2 fails the precondition.
Using the raw value as the key fails the missing-row check.
This establishes no admitted execution, representation proof or
postcondition verification. The [caller](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7791225896)
resolves 33 references but fails selected typing. Neither the caller
nor `pilot_pair` has executed. The [strict package check](tests/parsing/subsettrans/finite-data.md#what-the-external-providers-supply)
loads the four entries through `pilot_check` on #151. All four selected
checks refuse the source types before execution.

At [#153](https://github.com/aabaa/mizar-evo/commit/ba58aed1ff44629aced6eb8417f38b56e65bb909)
[eleven further helpers](tests/parsing/subsettrans/README.md#from-the-two-spelling-inventories-to-tables)
bring the pilot total to **39**. From projected spelling reads and
binder data they cover both Var inventories, give a unique three-visit
history, establish every cursor state under explicit ordinal facts and
place the result in a constructed relation. That relation supplies the
pool and common-choice premises. Sequence extensionality and uniqueness
for families fitting a functional relation now check without assuming
`pilot_ext`. The [prefix proof](formal/foundation/base_prefix.miz)
also checks against the unmodified [Base #5 candidate](https://github.com/aabaa/mizar-evo-base/pull/5).
This repeats `PlanSequencePrefix`, one of the **11 existing linked targets**.
The **one linked comparison** is [Restrict](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/comparison/imports.sh#L105-L116).
The evidence for PairAgreement is local only. No additional original goal closed.

At #153 the strict package still stops at `fol.syntax: name.unsupported-signature` in
ordinary check and build. No independent R has run.

#### In-place proofs and addition witnesses

[Comparison #158](tests/parsing/subsettrans/offsets.md) checks
PlanPairInjective, PlanGraphLookup and PlanBoundaryDomain in
[collection_lemmas](formal/foundation/collection_lemmas.miz#L115-L214).
The first open item is now PlanGraphExtensional.
[PilotZeroGraph](tests/parsing/subsettrans/singleton.miz#L190-L195)
and the addition proofs check through the end of that module.
The [Algorithm and its remaining obligations](tests/parsing/subsettrans/read.miz)
have a separate import prelude. Imported theorem citations still fail
in the mathematical client.

The cumulative pilot count reaches **116** with four new helpers.
For natural a the proofs construct traces for a + 0, a + 1 and a + 2.
The exact result condition for [the first call, 2 + 2](formal/source/parsing.miz#L7-L16)
has a witness. Arbitrary right operands, unique results and admission
of pc_add remain open. The offsets replay keeps the strict #100 input.
The [first matching row replay](tests/parsing/subsettrans/hit.md#ordinary-and-strict-staging)
also tests #101's changes to terms.miz. Both cite 62 distinct helpers.
No strict execution or independent R has occurred.

#### Field projections and original statements

At [processor #154](https://github.com/aabaa/mizar-evo/commit/b67a00b92663999a15f65fb713aa96cdb300ab8e)
six more original statements pass the [local and linked proof checks](tests/parsing/subsettrans/fields.md).
[EmptySequence and AbsentIsNone](formal/foundation/examples.miz#L171-L219)
use the original Foundation examples prefix. The other four have the same
statements as the open drafts and use the public [Base #5 source](https://github.com/aabaa/mizar-evo-base/commit/20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab)
in separate modules. [PlanPairInjective, PlanGraphLookup and PlanBoundaryDomain](formal/foundation/base_graph.miz)
recover both coordinates, put lookup keys in the domain and identify
the possible keys after a successor step.
[PilotZeroGraph](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/zero.miz) gives the empty
sequence and the exact singleton storing zero. Neither the entire collection
lemma file nor the singleton Algorithm is certified by these proofs.
The separate linked comparison count remains one.

[Sixteen new helpers](tests/parsing/subsettrans/fields.md#proof-dependencies)
brought the pilot helper count to **55** at #154. They construct the spelling graph
under explicit reading hypotheses, project a candidate from the original
fields, bound the scan, characterize the entire table for a partition,
and transfer a witnessed append and a private return. The existing
initialization and family proofs no longer assume naturalness of zero or
sequence extensionality. Derivation from the two match predicates,
arithmetic, executable reads and concatenation, and verification of
the actual loops and contracts remain open. The strict references for
`whole` pass. Those for `terms`, `reference` and `check` stop at
`checker.unsupported-application`. Ordinary package check and build stop
on the local proof label `Rows` in `rows.miz`. See the [strict probes](tests/parsing/subsettrans/fields.md#strict-package).

#### Proof steps in the Algorithms

At [processor #155](https://github.com/aabaa/mizar-evo/commit/b724ff5ff1be454122e6193d00296d4bbe84a3ac)
[RepeatedEnumerationInvalid](formal/foundation/examples.miz#L221-L279) passes
local and linked checks in its original file prefix. Injectivity would
identify the two keys 0 and 1 storing the same payload. The four separate
proofs still had [open declarations at #155](tests/parsing/subsettrans/loops.md#moving-the-four-proofs).

[Ten more helpers](tests/parsing/subsettrans/loops.md) bring the cumulative
pilot count to **65**. [The Algorithms at #98](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz)
cite 14 earlier and eight new helpers in assertions and invariants. The
source proofs include a scan step from the actual spelling test under
position and stride hypotheses, preservation and last lookup for a
successful singleton concatenation, and equality at a complete table.
Reference checks pass for all four entries against their loaded imports.
Typing still stops at `algorithms.unsupported_source_types`. The three
loop proofs and normal returns remain open. A [minimal projection](tests/parsing/subsettrans/loops.md#isolated-execution)
executes on the original nine-field declaration with synthetic field values.
The full match, scan and table construction have yet to run.

#### Match premises and loop boundaries

[Twenty-six additional helpers](tests/parsing/subsettrans/matches.md) pass
local and linked checks on comparison processor #157. They connect actual
read results to matched rows, constrain the possible anchor indices and
relate measured lengths to the mathematical concatenation. Original
closures remain **18** (14 in place, four separate). The pilot then had
**91** checked helpers cumulatively. The [#99 Algorithms](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/terms.miz)
directly cite **45** of them. All four entries pass reference checks
against their loaded imports. Selected typing stops at
`algorithms.unsupported_source_types`. No helper application in the
Algorithms, loop proof, return contract or strict execution is certified.

#### Projection and coverage at #100

[Twenty-one more helpers](tests/parsing/subsettrans/projections.md) pass
local and linked checks on comparison processor #157. **PilotTreeBounds
now proves the missing set empty** given root inclusion, parent existence,
strict order and closure under children. The new proofs project node and
token fields, separate ordered one-byte names, bound child and operand
indices and classify every row after a prefix extension. Two general
inversion proofs use the separate Base #5 comparison. The strict graph
retains the corresponding obligations.

Original closures remain **18** (14 in place and four separate). Of **112**
pilot helpers, the [#100 Algorithms](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/terms.miz) cite
**62** directly. All four entry modules pass reference checks against their
loaded import graphs. This probe does not independently check every
transitive dependency body. Selected typing stops at
`algorithms.unsupported_source_types`. No proof application, loop or
normal-return contract is verified there. Derivation from the actual
matches, arithmetic, complete scan and prefix preservation remain open.

#### First matching row

On [comparison processor #158](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
the [actual scan](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L427-L448) cites
PilotOpenRowNonzero on the selected group, binder, child and serial.
[Two standalone proofs](tests/parsing/subsettrans/hit.md) check the concrete
provider row and the normal branch transition. The Algorithm still stops
before proof application. Even an isolated `assert x = x;` stops selected
typing. The four entries pass reference checks as above. Counts remain
**0/62** applications, **0/3** loops and **0/2** return contracts.

At #158 the [two citation sites](tests/parsing/subsettrans/hit.md#the-two-citations-in-pilot_terms)
resolve to the same declaration. Replacing one justification in the
producer preserves both source ranges and all 1038 references, but the
Kernel rejects the changed proof. A separate unary object example
reaches an open VC.

**First application in an Algorithm, 1/62 on [comparison PR #160](https://github.com/aabaa/mizar-evo/pull/160).**
The [release check](tests/parsing/subsettrans/hit.md#first-accepted-application)
accepts the complete assertion at [the write site](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L440)
by PilotOpenRowNonzero for every valuation of the four current set
bindings. Reversing the goal, citing PilotSlotTotal or corrupting the
producer proof fails in the Kernel. The [argument controls](tests/parsing/subsettrans/hit.md#argument-controls-after-102)
also distinguish a repeated binding from a fresh one in a scratch
specialization. Selected typing of the whole entry
still stops. The post-assignment assertion remains open, as do the three
loops and both normal-return contracts. The processor pin is unchanged.

Ordinary package staging stops at the first open collection theorem.
Strict staging stops at the existence obligation for pc_add. An isolated
four-argument Algorithm and its caller build and return the binder on
three hand inputs. Strict executions and independent R remain at **0**.

#### Applying conditional results in pilot_terms

On comparison #160, [four new assertions](tests/parsing/subsettrans/transfer.md)
bring proof applications to **5/66**. The pre-write assertion still passes.
The new equalities preserve candidate values under the scale, token split,
write and serial-choice hypotheses. Three separate proofs use those
equalities to recover the conclusions given the premises. Local and linked
checks bring the cumulative count to **123 helpers** and **18 originals**
in place. The Algorithms cite 66 helpers in 119 occurrences. All four
entries pass reference checks.

The [program controls](tests/parsing/subsettrans/comparison/transfer-160.txt#L260-L272)
still pass the isolated equalities after a reset or exchanged serials.
The processor has yet to prove the actual memberships, original quantified
projection, limits, post-write nonzero and binding assertions. Loops remain
**0/3**, normal-return contracts **0/2**, strict execution and independent
R **0** each, and integrated P ⇒ R **0**. M1c and G3 remain open.

#### Across the assignment in pilot_terms

The [comparison proof](tests/parsing/subsettrans/assignment.md) closes
**one of the four original assertions**, `assert row <> fol_zero;`,
at the [#105 write](https://github.com/aabaa/mizar-evo-formal/blob/82844ae99f36e9546b9def73f66afcd759033818/tests/parsing/subsettrans/terms.miz#L447-L462).
The processor checks the prior theorem instance and the value assigned
to row. Resetting row to zero fails. Two independent checks establish
the selected serial on both branch exits and the written row's
membership. Swapping serials breaks the selection proof while preserving
nonzero. The tag classification, final binding, projection and limits
remain open.

[PilotSelectionBinding](tests/parsing/subsettrans/tables.miz#L385-L408)
checks locally and through imports given an allowed tag and the two
memberships. This brings cumulative helpers to **124**. The Algorithms
still cite **66** helpers in **119** occurrences, with **5/66** accepted
applications. The new uncited conclusion and the two definition uses
count separately. [Extracted comparisons on #161](tests/parsing/subsettrans/state.md)
check one cursor step under explicit hypotheses. Ordinary strict verification
stops at a definition existence obligation. Loops remain **0/3**, contracts
**0/2**, strict execution, independent R and integrated P ⇒ R **0** each.
The pin is unchanged. M1c and G3 stay open.

#### Binding at the first hit

[Four new conditional proofs](tests/parsing/subsettrans/binding.md) check
locally and through imports on comparison processor `09c54809`. Given
the matched child list, reads and field projections, they recover the
allowed tag and combine the two memberships using one serial and the
immutable tag equality. With distinct recognized tags, exchanging the
serials preserves nonzero and binds exactly when the constructed rows
coincide. This brings the cumulative helper count to **128**.

In [the #106 pilot_terms](https://github.com/aabaa/mizar-evo-formal/blob/58de8b751b66fa52e276261871373667543d0661/tests/parsing/subsettrans/terms.miz#L443-L486) the first
new goal, recovering the group match at g, stops at collection. The tag
equality and original binding predicate also stop there. The same five
applications pass among **68** cited helpers. Both memberships still pass
separately. Only post-write nonzero closes among the **four** original
assertions. Projection and limits remain open. Loops **0/3**, normal
returns **0/2**, strict execution, independent R and integrated P ⇒ R
**0** each. No repin or processor adoption. M1c and G3 remain unmet.

#### From the group list to the type read

On the same local comparison, [three further proofs](tests/parsing/subsettrans/groups.md)
identify the guarded lookup for the client and both provider positions,
recover a stored node and classify the type read given its field projection.
The strict graph also proves the two earlier Base comparison statements
about pair coordinates and exact domains using Formal definitions.
The cumulative count is **131 helpers** and **18 originals** in place.

The [actual prefix and hit](tests/parsing/subsettrans/terms.miz#L398-L521)
still stop at collection. **5/74** helper applications, two individual
memberships and **1/4** original assertions pass. After reassigning p
both individual memberships still pass at their respective sites.
[Rechecking the selection](tests/parsing/subsettrans/comparison/groups.txt#L350-L361)
after that write fails in the Kernel. Binding awaits processor collection
support. Projection, limits, the three loops and both contracts remain open.

#### From a selected group to a classified type

On [the same comparison processor](tests/parsing/subsettrans/groups.md#reproduction),
[PilotGroupRead](tests/parsing/subsettrans/singleton.miz#L1110-L1228)
now rules out a failed length under the guard. Given the prefix rows,
it carries the group and type data together to the selected child at
client site 2 or provider site 0 or 1. The new predicate
`pilot_group_data` keeps the shared type witness in this step.
[PilotGroupChild and PilotTypeLookup](tests/parsing/subsettrans/binding.miz#L204)
use the [individual selector results](tests/parsing/subsettrans/singleton.miz#L1285)
to recover the child and classify its tag. The latter proof also derives
binding given the tag equality and both memberships at one value of p.
Three new helpers bring the total to **134**. The two revised proofs
count once. The historical count stays at **18** originals in place.

In [pilot_terms](tests/parsing/subsettrans/terms.miz#L390-L530), extracting
the actual prefixes, establishing the read and selector results and
combining the facts at the hit still stop at collection. The
[focused replay](tests/parsing/subsettrans/comparison/classification.sh)
uses `bash tests/parsing/subsettrans/proof-checks.sh --pilot-classification`
with [the #107 environment](tests/parsing/subsettrans/groups.md#reproduction).
Five helper applications pass in `pilot_terms`, which cites 72 distinct
helpers 120 times. Across all of [terms.miz](tests/parsing/subsettrans/terms.miz),
73 distinct helpers are cited 124 times. [The caller](tests/parsing/subsettrans/terms.miz#L631-L640)
cites PilotStored and PilotSlotTotal twice each. Two memberships pass
separately. Only post-write nonzero closes among the four original
assertions. Flat, nested and original binding await processor support.
Rechecking selection after overwriting
p with either serial fails in the Kernel. Loops **0/3**, normal returns
**0/2**, strict execution, independent R and integrated P ⇒ R **0** each.

On the [merged processor #163](https://github.com/aabaa/mizar-evo/commit/555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4)
the [#60 comparison](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7826522651)
reaches the binding goal with a flat tag. The goal remains unproved.
Nested and original binding stop at `PcAddDef` before the goal.
The [declaration cuts](tests/parsing/subsettrans/comparison/stages.sh)
and [two-module citation tests](tests/parsing/subsettrans/comparison/citations.sh)
use scratch inputs. The [endpoint proof](tests/parsing/subsettrans/comparison/endpoint.miz)
compares two values in one sequence. Existence and agreement across
arbitrary addition traces remain open. Original assertions stay at **1/4**.

The [pending sequent and comparison](tests/parsing/subsettrans/README.md#one-pending-sequent)
are drafts. The [#88 receipt replay](tests/parsing/subsettrans/comparison/receipt.sh)
checked production inputs separately. Independent source and environment
authentication, finite decisions, admitted representations, lossless
codec, complete P adaptation, actual R generation, P ⇒ R and the
same-input join remain open. The pin is unchanged. M1c and G3 remain open.

#### Natural addition before PcAddDef

On [comparison processor 555ad256](https://github.com/aabaa/mizar-evo/commit/555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4),
the [D4 proof](tests/parsing/subsettrans/addition.md) constructs a trace
for every natural pair and proves equal endpoints for independently
supplied traces. It proves existence and uniqueness for the complete
two-branch formula of PcAddDef, including the zero fallback. The 77-item
local and 254-item linked inputs both check. The proofs are in a separate
pre-declaration fragment. The open collection file remains unchanged.

The original definition still stops at `kernel.definition.existence`.
Citing the two proofs in explicit correctness clauses stops at intake.
Admission awaits [D3](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7827560770).
Original assertions remain **1/4**. There is no increase in pilot helper,
original, loop, return, execution, R or P ⇒ R counts. The pin is unchanged.

#### Projection and lookup after #125

On comparison processor [#183](https://github.com/aabaa/mizar-evo/commit/53d49bb51143d03f3f692177904b2c00d81f3b2e),
[16 uses of the original Left, Right and Get definitions](docs/original-connection-design.md#uses-of-left-right-and-get-after-125)
check locally and through imports. They prove the three full laws, seven
guarded branches, three value equalities and three conditional nonzero
results. The original 388 items, 13 helpers and 16 results check together
at 417. All 16 one-step definition citations remain unproved. These
source proofs leave the pilot execution and translation checks open.

## License

[MIT](LICENSE) for original project material; third-party material retains its own license and attribution.
