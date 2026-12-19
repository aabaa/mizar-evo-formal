# End-to-end assurance and bootstrap trust: ASSURE-04/v1

Issue [#26](https://github.com/aabaa/mizar-evo-formal/issues/26).
**Strict source-level verification is blocked.** The conditional production-to-reference
demonstration is also blocked: this checkout has no executable independent R,
complete admitted actual P, or consumed Translation Checker result. The runnable
demonstration below reaches byte transport and syntax observations on genuine
small articles, including invalid and unsupported inputs. It does not establish
translation validation or production validity.

The specification remains [INIT-02/v1 at `22d63fd0673b9b00e589ef4c363f67ca350277ec`](upstream-spec.md).
The composition uses the existing S0 and TR-05/v1 identity profile, with resolved
SRC-03/04 staged declarations as conditional mathematical inputs. It changes no
formal definition, theorem statement, Algorithm, axiom, inference rule, pin or
acceptance criterion. The design choice is to reuse the existing composition
targets and TEST-01 runner rather than introduce another semantic checker or
host acceptance function; [the architecture](architecture.md#assurance) and
Issue #26 require precisely that separation.

## Three separately required components

| Component | Required statement and boundary | Current result |
| --- | --- | --- |
| 1. Independent inputs and reference meaning | Faithful original bytes to unresolved AST, exact dependencies/core/static meanings, complete independent reference generation and its refinement/sufficiency | Blocked: #15 fidelity, authentication and #56 refinement remain undischarged; #23 and foundational proof obligations remain open |
| 2. Production-to-reference sufficiency | Checked complete P ⇒ R under justified background, interpretation, shared context/assignment and exact source/event/stage correspondence | Blocked: H1 runtime/codec and H2 actual complete export; no `tv_check` execution, checked basis or authenticated invocation |
| 3. Actual production validity | Every actual production row valid at its own S_i and admissible B_i, established by independently checked corresponding evidence or a separately proved production Kernel guarantee | Blocked: no consumed production evidence, #25 soundness/refinement remains open, no separate Kernel guarantee established here |

The live dependency records read on 2026-12-19 have #18/#19/#20 closed,
but [#15](https://github.com/aabaa/mizar-evo-formal/issues/15),
[#25](https://github.com/aabaa/mizar-evo-formal/issues/25) and
[#56](https://github.com/aabaa/mizar-evo-formal/issues/56) open. Closure of a draft
milestone does not supply a proof. #24's draft-contract closure does not discharge
#56. Existing later-processor source proofs in the [migration record](../README.md#migration)
are bounded results on their recorded inputs, not these missing whole-system results.

Component 2 can establish conditional translation assurance before components
1's source-fidelity proof and 3, provided all its own hypotheses and checked
execution are available and stated. That would still not prove the source theorem.
Here component 2 itself has not executed. An ATP verdict, generated R, parser
agreement or independent checker implementation alone cannot advance these statuses.

## Composition through actual stages

This is a conditional application of existing targets, **not a new checked proof**.
Use the [stage-local composition](../formal/soundness.md#conditional-comparison-and-source-composition),
[TR-05 hand argument](../tracer/validation.md#stage-local-hand-argument-b1-not-a-proof)
and [STG1 instantiation](../formal/soundness-stg1.md).

Let U be the complete actual row domain. At each row i use its actual signature
S_i and B_i consisting of initial B plus only the licensed extension axioms at
events e < i. Initial B must be closed and well formed at S_0 even for an empty
row domain. Introduction goals remain in the old signature. Declaration typing,
inhabitation, static support and exact prerequisite order precede the licensed
extension; a pending defining formula cannot prove its own introduction.

For each P row close its entire implication from selected premises to goal under
one allocated G and assignment. Retain lexical contexts, guards, prerequisite
and origin witnesses separately. Independently establish consequence of this
closed row under S_i/B_i. Evidence of a terminal-signature theorem is insufficient
for this premise. A Kernel route must separately justify the actual checked
rows, transformation boundary, allowed assumptions and old-stage validity.

With complete admitted bundles, alignment and a sound checked basis,
`TvBasisStageValidityTransfer` in [validation_lemmas.miz](../formal/validation_lemmas.miz)
transfers `tr_stage_validity(P.origins,P.rows)` to
`tr_stage_validity(R.origins,R.rows)`. `AssureStageComposition` in
[soundness_lemmas.miz](../formal/soundness_lemmas.miz) applies that result to
`TrStagedObligationsSuffice`. The latter constructs the reduct-preserving model
path from a supplied initial model and establishes claims along that path,
retaining core, independently authenticated request/static data and staged
reference hypotheses. `TrStagedSourceClaimSuffices` in
[translation_lemmas.miz](../formal/source/translation_lemmas.miz) adds the independent
translation/source-meaning relation at the claim's actual signature. Closed
claims require their stated empty lexical context and formation conditions;
claims in a context remain conditional on that context.

To conclude an original-text claim, additionally discharge [#15's source-to-export
and export-to-AST correspondence](../formal/source/parsing.md#host-01-source-correspondence-b1n1),
including exact original bytes, lexical partition, original coordinates, grammar
grouping/ambiguity, every written child/alternative and justified bookkeeping
or sharing. Structural AST validity and complete token consumption cannot replace
this relation. The existing [wrong-grouping control](../tests/parsing/test_candidates.py)
preserves tokens and adaptation while changing the AST. An import-free fixture
does not authenticate core meanings or general dependency validation.

The terminal common-signature result `B |= All(P) -> All(R)` remains a separate
conditional entailment. Inferring old-stage validity from it would require every
relevant old model to extend to an admissible terminal model with the necessary
truth preserved. That reduct/model-coverage theorem is not supplied by terminal
entailment, and cannot be assumed to justify its own introduction conditions.
Neither `Validated` nor a shape-valid acyclic ledger establishes P validity.
All targets cited here retain their existing proof obligations and ownership.

## Exact validation and evidence association

Before consuming any result, preserve the existing immutable external
[whole-request association](../tracer/validation.md#exact-consumer-association-owner-n2).
The required identity includes all of the following, not merely a hash or basis:

| Association | Complete retained subject |
| --- | --- |
| Comparison request | Complete P/R, independent input and actual reference output, original B, stages/extensions, symbol/binder identities, lexical contexts, selected premises/guards/origins, allocation/assignment, coverage and prerequisites |
| Revisions and transport | Exact source/dependency/core/request bytes, specification/fragment and implementation revisions, processor/exporter and pre/post-transformation boundary, runtime/codec, faithfully encoded request and decoded result, exact normal invocation and returned bytes |
| Expected result | Independently frozen expected binding, actual result for that entire C and its complete checked basis under #56 normal-return refinement |
| Production evidence | Every actual P row at its own S_i/B_i, exact expected evidence request, complete payload/witness, production export/evidence correspondence, actual checker invocation/revision/runtime/codec and returned bytes |

For the independent evidence route, [EcRequest](../checker/README.md#requests-payloads-and-result-consumption)
must request the exact stage-local consequence being used. For example, checking
the closed P sequent as goal under B_i must retain precisely that signature,
background and origin. If checking an open sequent instead, justify the common
assignment and whole-sequent closure correspondence. A successful logical check
still does not authenticate the allowed background, premise origins, source
stage or complete production coverage. Refuse unsupported encodings or unproved
production-to-evidence conversions. RUP on a replacement reference CNF supplies
no validity for the actual production problem.

Changing any part of C forbids reuse even when TvBinding, formula bytes and every
returned row pair remain equal. Changes only to independent input/output,
background, assignment/context, revisions, result bytes or invoking identity also
forbid reuse. Evidence from another row/request/stage cannot be substituted.
A caller-supplied authenticated set, echoed request, accepted bit, stamp or digest
cannot establish the external association. No report file emitted by TEST-01 is
a validation result or an authentication receipt.

## Demonstration and refusal coverage

The [existing corpus runner](../tests/corpus/run.py) now optionally emits a
three-component blocked-assurance sidecar alongside its unchanged observation
report. It does not parse FOL, interpret fixture strings, adapt P or consume
semantic success. The sidecar identifies the exact observation bytes by digest,
retains offset-bearing syntax times and source identities, and records missing
semantic measurements as `未計測` with reasons. The digest locates observations;
it authenticates neither their contents nor a semantic invocation. Exit zero
still means that executed corpus expectations passed with explicit deferrals.

The genuine S0 article [s0.miz](../tests/source/s0.miz), selected as S03, contains
equality, guarded quantification, nested binders and a local proof. S01/S02 are
minimal pending-falsum articles; successful adaptation must leave their claims
pending. S04/S05 and S07 cover syntax errors; S06 and other excluded constructs
cover unsupported syntax. None has an actual validated P/R pair in this run.
The [TEST-01 paired designs](../tests/corpus/layers.md) remain synthetic and deferred.

| Required control | Existing design/reference and expected boundary | Execution here |
| --- | --- | --- |
| Correct implication direction, missing goals/guards/prerequisites, unlicensed premises | V03–V05, V11–V13, V18–V19, V30/V35; refuse integrated validation | Deferred with TEST-01 semantic cases |
| Context/free-ID/stage/alignment changes | V14–V17, V20, V23–V25, V32–V33; rule truth does not repair admission | Deferred |
| Same binding or basis, different whole request/result/invoker | [TR-05 association controls](../tests/tracer/validation.md); refuse cross-request reuse | Drafted, unexecuted |
| Later axiom in initial B or an earlier introduction | [TR-05 stage controls](../tests/tracer/validation.md#stage-local-transfer-expectations); refuse | Drafted, unexecuted |
| Evidence malformed, wrong context, stale/truncated/unsupported encoding | [ASSURE-03 regressions](../tests/evidence/README.md); no production validity credit | Drafted, unexecuted |
| Process crash/timeout, unknown codec, unavailable export | Existing HOST-01 controls and V26/V28; no semantic result | Transport controls executed; semantic designs deferred |
| Adaptation/consumption with wrong grouping | Existing TR-02 injected-export control; no Faithful credit | Executed separately as recorded below |

There is no optional full reference proof run or mandatory ATP invocation.
The [Issue #26 TR-06 carry-forward](https://github.com/aabaa/mizar-evo-formal/issues/26#issuecomment-7276439954)
also remains blocked: real Algorithm P/R comparisons must retain assignment/old
state, assertions/returns, every Pick choice, branches, partial/total loops,
nested exits, dead annotations and equal-formula occurrence coverage. Missing
VC/prerequisite and extra-premise negatives stay required. Different production
partitions require justified correspondence/group rules; v1 does not guess them.

## Bootstrap trust and third-party paths

| Layer | Trust still present and feasible comparison |
| --- | --- |
| Logic/foundation/specification | Independent FOL/source semantics, core/model assumptions and the adequacy of the pinned specification; self-hosting proves none of their consistency or intended interpretation |
| Formal proof checker and compiler | Mechanical proof checking is relative to the actual toolchain and accepted premises; a checker checking its own source does not remove the initial executable/compiler/Kernel trust |
| Tracer/Translation Checker/evidence Algorithms | Normal-return refinement and soundness remain separate from contracts, parsing, declaration collection and production agreement |
| Execution and representations | MVM is the first route specified for re-evaluation; no reviewed H1 path runs these Algorithms here. Extraction and an independent interpreter also have no integrated producer/codec here. No three-way execution comparison occurred |
| Host/parser/exporter | Exact transport and observed binary/source digests are testable; authenticated builds, faithful syntax, dependency/core identity, complete export and lossless semantic codecs remain distinct requirements |
| External proof search | Remains untrusted; actual evidence must be checked for the exact problem and stage through a justified calculus/encoding |

Reuse #15, #18, #19, #23, #25 and #56 for their existing missing relations and
runtime/export interfaces. With those available, independently replay actual P
evidence outside the production Kernel, bind the whole comparison, apply checked
stage transfer and reference sufficiency, then discharge source fidelity for a
strict claim. This is the existing roadmap, not an added gate or task queue.
An external checker path must itself have justified input/evidence conversion,
soundness and invocation identity; another ATP acceptance is insufficient.
Separately proving the official parser/exporter/compiler/Kernel refinements
against the independent specification could reduce those implementation trusts.
Differential execution on MVM, extracted and independent implementations can
expose discrepancies but cannot replace a refinement or soundness proof.

## Cost and scaling boundary

Parser/transport and test wall times are observation costs only. Record reference
generation/replay, admission/alignment, local row rules, repeated final basis
checking, production proof/ATP search, evidence replay and total composition
separately when each executes. Include actual P/R rows, formula/occurrence and
dependency counts, proof bytes and coverage; cold/warm/incremental conditions,
allocation and peak memory need their own measurements. Do not report synthetic
design counts as real semantic coverage or infer zero cost from missing execution.

The current sidecar records these semantic values as `未計測` with explicit
blockers. [#56's measurement/reuse work](../tracer/validation.md#repeated-check-measurement-follow-up-owner-n1)
owns refinement-preserving reuse and invalidation. No cache, optimization,
performance threshold or extra assurance gate is introduced.

## Author verification and handoff

Author checks used Formal base `233f2bdfced861a5134212ccee84f9a8c5ff3eac`
plus the changed runner and reporting-test bytes. Their exact SHA-256 values,
raw reports, command arrays, stdout/stderr, exit statuses and build logs are in
[assure04-observations.json.gz](../tests/corpus/assure04-observations.json.gz).
This is retrievable author evidence under [#63](https://github.com/aabaa/mizar-evo-formal/issues/63),
not a signed audit receipt. Decode the gzip JSON, then each artifact's `bytes_hex`
to recover its original bytes; `sha256` is over those bytes. The sidecar's
`test01_sha256` binds the exact retained `test01.json` bytes. Final documentation
and evidence packaging followed execution; the artifact's base is not a claim
that the dirty input tree was that clean commit.

| Command/check | Actual result |
| --- | --- |
| `cargo build --offline --manifest-path /tmp/assure04-build/Cargo.toml`, then `cargo build --offline --locked --manifest-path /tmp/assure04-build/Cargo.toml` | Both exit 0; HOST-01 launcher built against the identity-pinned source only, with all outputs under `/tmp` |
| Previous unit: `python3 tests/corpus/run.py --require-parser --report /tmp/assure04-build/previous-test01.json` from `~/orchestration/mizar-formal/checks/formal-pr96` | Exit 0; 103 considered, 37 executed, 66 deferred; suite wall time 7.767 s |
| Current: `python3 tests/corpus/run.py --require-parser --report /tmp/assure04-build/test01.json --assurance-report /tmp/assure04-build/assure04.json` | Exit 0; 103 considered, 37 executed, 66 deferred; suite wall time 7.641 s; both assurance claims blocked |
| `python3 -m unittest discover -s tests/parsing -p 'test_candidates.py' -v` | Exit 0; four tests, including invalid/unsupported syntax and token-preserving injected wrong grouping; 1.028 s |
| `python3 -m unittest discover -s tests/corpus -p 'test_assurance.py' -v` | Exit 0; three reporting controls; 0.043 s. An earlier two-test run also passed before the output-path control was added |
| `python3 -m host.wrapper production-export tests/source/s0.miz --output /tmp/assure04-build/production-export.json` | Expected exit 2; `unavailable`, exact source bytes retained; no production FOL/result |
| `git diff --check` | Passed; document/code whitespace only |

Both corpus runs used `PYTHONDONTWRITEBYTECODE=1` and the same explicit
`HOST01_LAUNCHER=/tmp/assure04-build/target/debug/host01-syntax` and
`HOST01_LAUNCHER_SHA256=2e85e2c8254ef8829c3938a5b0e2e9f8584a8535301b59ee01c76b2abea83b04`.
The previous check tree was `941fbeda6b3543421f6a40690ac9d48d160d0e5e`.
These are two runner inputs, not independent semantic implementations; overlapping
test counts supply no independent proof credit. All twelve source dispositions
matched: **six adapted, three syntax errors, three unsupported**.
Empty/trivia cases are included in those six; they supply no
theorem coverage. The raw S01–S12 records are authoritative for these observations.

For reconstruction use the [HOST-01 build recipe](../host/README.md#external-launcher-build)
with upstream `/home/nakasho/orchestration/mizar-formal/upstream-pinned` and build
directory `/tmp/assure04-build`. The retained Cargo manifest and lock provide
exact build inputs; the first offline build prunes unrelated packages and adjusts
feature-dependent dependency edges. Compare retained package identities by
name/version/source/checksum against the upstream lock: only `host01-syntax`
is newly introduced. The second build uses `--offline --locked`. Compute the
rebuilt launcher digest locally before setting the HOST-01 variables; compiler
or path changes need not reproduce this binary digest. The observed local source
digest alone is not authenticated build provenance.

Observed toolchain: `rustc 1.99.1 (58cf8f9c3 2026-10-13)`,
`cargo 1.99.1 (5f94df478 2026-08-27)`. The launcher source SHA-256 is
`7a1cb39c34d0d290d7705eda86147f9f06d7c3a49d7714c0009e33dae6c349dd`,
adapter SHA-256 `b6c1ea47990099baea5e36c5630c3365ffcc43ae7c63acd46b24b4e335a94f4a`,
and resulting build lock SHA-256
`b03293c532291d66e302dac17a8f4a6be303abd61e325c293584ff116af124e2`.
No upstream source or Formal pin was modified. Previous migration proof scripts
select later processor revisions; they were not run under this pinned-only
authorization. Existing evidence stands. The whole-repository evidence probe
was not run as an independent audit.

One record exception occurred: the first lock check compared entire package
records, including feature-dependent dependency edges, and failed after both
builds had already succeeded. Correcting that recording predicate to the
documented package identity fields passed; it required no rebuild or full
retest. One patch application also refused a stale documentation context before
applying changes; the corrected patch applied normally. Neither event supplies
or removes semantic proof evidence.

**Drafted:** this composition/trust study and the existing target application.
**Mechanically checked:** Python author tests and build/lock checks only, with
the scopes above. **Executed:** syntax/transport/reporting checks and an unavailable
export call. **Proved:** no new mathematical result. No independent R generation,
P ⇒ R validation, production evidence replay or strict theorem verification ran.
The genuine validated-pair demonstration, #15 fidelity, #56 checked refinement,
#23 sufficiency, #25 evidence soundness/refinement, authentication and runtime/codec
obligations remain blockers rather than accepted milestones.

### Passive parallel-evidence/v1 notes

Project ID is the repository URL; task/proof-target IDs are Issue #26,
`TvBasisStageValidityTransfer`, `AssureStageComposition`,
`TrStagedObligationsSuffice` and `TrStagedSourceClaimSuffices`. Statement revision
is the Formal base above; those statements were not edited. Scope and acceptance
boundary are the three components above, with strict verification blocked.
Specification and upstream execution pins are both `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
Checked runner/test revisions are content-bound in the artifact, with the final
commit supplied by Git history. Host is `dev-linux1`; actor is `Codex /root`;
session is `issue-26-assure-04` (local task label, not an authenticated session ID),
run `I26-20261219-01`, attempt 1. No subagents participated.

| Step | Start / end (offset-bearing when captured) | Source and status |
| --- | --- | --- |
| Shared preparation | Start `2026-12-19T21:20:35.909905+09:00`; end 未計測, completion timestamp not captured | Build-start capture and Cargo logs, observed; shared preparation remains unallocated |
| Verify previous unit | `2026-12-19T21:22:13.314336+09:00` / `2026-12-19T21:22:21.166295+09:00` | Author subprocess capture, observed, exit 0 |
| Verify extended corpus | `2026-12-19T21:24:16.187295+09:00` / `2026-12-19T21:24:23.907309+09:00` | Author subprocess capture, observed, exit 0 |
| Verify parsing boundary | `2026-12-19T21:24:23.907593+09:00` / `2026-12-19T21:24:24.983298+09:00` | Author subprocess capture, observed, exit 0 |
| Verify report controls | `2026-12-19T21:24:24.983538+09:00` / `2026-12-19T21:24:25.073566+09:00` | Author subprocess capture, observed, exit 0 |
| Observe unavailable production export | `2026-12-19T21:24:35.920376+09:00` / `2026-12-19T21:24:35.951189+09:00` | Author subprocess capture, observed, expected exit 2 |
| Fix lock-record predicate / patch context | Start/end 未計測; separate step timers were not captured | Tool outputs observed; no inferred duration or zero allocation |
| Proof | Start/end 未計測; no mechanical composition proof attempted | Conditional derivation drafted from existing open targets; no proof completion inferred |
| Review | Start/end 未計測; orchestrator's independent audit has not occurred | No review/audit completion inferred; no self-audit or audit agent |

Individual source observations carry their own offset-bearing start/end and
monotonic elapsed seconds in `test01.json` and the sidecar. Those fields measure
syntax work only. No time allocation, semantic speedup or parallelism is inferred
from counts or from the absence of a run. Unmeasured proof/validation/fix/review
costs and memory remain `未計測` for the reasons given.

Independent audit and its signed receipt belong to the orchestrator under
[the existing audit process](../CONTRIBUTING.md#independent-audits). This branch
is handed back committed, without push, PR creation or merge.

## Y1 Major-01 correction (2026-12-19)

The [owner's Y1 finding on PR #140](https://github.com/aabaa/mizar-evo-formal/pull/140#issuecomment-7867322376)
applies to `e9cf69ec5e220ac5ae96d7b9277014d5349f1ff0`. Resolved path equality
did not detect differently named hardlinks, so writing the assurance sidecar
could overwrite the raw observations. The runner now also checks `Path.samefile()`
when both outputs exist, before loading or executing the corpus or writing either
output. The resolved-path check remains, including for dangling symlink aliases;
distinct new output paths remain usable.

The reporting controls now check both argument orders for the same path, an
existing symlink, a dangling symlink and a hardlink. Each must exit 2 before any
corpus case runs, retaining existing bytes through both names (or leaving the
dangling target absent). Four distinct-output arrangements cover both existing,
both new and each mixed case. They run the real serialization/write path with
one explicitly counted reporting probe, checking the raw format and the sidecar's
SHA-256 against independently hashed raw bytes. Only corpus construction and
discovery are isolated; these probes supply no syntax or semantic coverage.

Author verification with Python 3.12.3:

- `python3 -B -m unittest discover -s tests/corpus -p test_assurance.py -v`:
  exit 0, four tests; eight alias/order refusals and four distinct-output cases.
- From the previous unit at `941fbeda6b3543421f6a40690ac9d48d160d0e5e`,
  `python3 -B -m unittest discover -s tests/host -p test_wrapper.py -v`:
  exit 0, seven byte-transport tests, including invalid inputs and failures.

These are new author measurements. The original 24 stored artifacts, historical
observations and audit records remain intact. Under Issue #26's NO-RETEST rule,
the full corpus and upstream builds were not rerun for this recording defect.
The specification/execution pin remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`;
no formal definitions, statements, TCB, axioms, rules or acceptance criteria change.
Strict verification and conditional P ⇒ R remain blocked, `validated_pair=null`
and `proved=false`. Exact committed-head checks and passive parallel-evidence/v1
timing notes accompany the completion handoff. The orchestrator retains the
independent audit, baseline/Muse/second-stage disclosure records, retrievable
signed body and signature, push and owner-facing re-review request.
