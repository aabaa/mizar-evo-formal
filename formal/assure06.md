# ASSURE-06/v1: foundational proof capability and blocked handoff

Issue [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), dependency
[#37](https://github.com/aabaa/mizar-evo-formal/issues/37), coordination
[#38 / PR #141](https://github.com/aabaa/mizar-evo-formal/pull/141), and
existing [audit evidence #63](https://github.com/aabaa/mizar-evo-formal/issues/63).
Unsigned author verification on branch `issue-39-assure-06`, based on Formal
`60a15ea81521826669b75544597aa5f318b89e24`. **The requested project proof
slice is blocked at the authorized tool pin. Keep #39 open.** Independent
audit and owner disposition remain pending; this is no audit receipt.

## Selected profile and stable statements

Specification and processor are both
[`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../docs/upstream-spec.md),
tree `66a834ce653e86ebf4b8a3555feba0e67c6519fb`, source edition 2026.
Builds use only the clean identity-pinned checkout
`/home/nakasho/orchestration/mizar-formal/upstream-pinned`. The native
original-source theorem route and release policy are selected for checking;
no comparison processor, new clone or dependency pin is selected.
The mathematical interfaces remain LIB-01/v1 and FOL-01–03/v1 at the Formal
base above. No formal definition, statement, proof body, import, TCB, axiom,
inference rule or acceptance criterion changes in this slice.

The [merged #38 plan](representation-refactoring.md) explicitly withholds
representation migration at this pin. Live Issue #38 was still open when
read on 2026-12-20 JST; a merged plan is not a completed migration. The
set-coded pair, graph and sequence interfaces therefore remain the stable
proof inputs. This slice uses them without introducing the proposed record
codec. The full #37 dependency and coverage inventories remain authoritative.

The [MML reuse review](foundation/README.md#authority-and-reuse) pins
`047822c4d814630b28eec8ca6b455e9eb912d5ff`: TARSKI/XBOOLE_0 for sets and
pairs, FUNCT_1 for graphs, AFINSQ_1 for zero-based sequences and ORDINAL1
for induction are mathematical reuse candidates. They are not importable
Mizar-evo proof artifacts established by this profile. No compatible Base
package is adopted. Later comparison proofs in the README retain their own
processor/library revisions and cannot be transferred to this pin.

## Statement, argument, authored proof and actual check

The initial research target is the existing `PlanPairInjective`, followed
by exact graph lookup/extensionality and finite containers for #40.
Its statement is unchanged: equality of the two `fol_pair` codes implies
equality of both set coordinates, including the diagonal case. The informal
argument recovers the first coordinate from the singleton member of the
Kuratowski code and then the second coordinate; the existing authored proof
uses `lib_members` and `lib_code` to transport that membership. This unit
adds no new body or proof assumption.

The [check recipe](../tests/capabilities/assure06/check.sh) extracts the
original `FolPairDef`, the two private helper definitions and the **entire
original theorem and proof**, without rewriting them or importing open
facts. Exact extracted bytes and their hash are retained in
[results.json](../tests/capabilities/assure06/results.json). The input parses
cleanly. The pin's original-source theorem candidate route then returns
unavailable, before theorem typing, VC generation or Kernel checking.
This is a local capability refusal, not a refutation or a new proof result.
The complete collection file separately fails syntax, so no linked source
proof of it was reached here.

The expected boundaries follow the pinned
[Chapter 16 §§16.1–5][proofs] (a statement and a checked proof differ),
[A.9][grammar] (the pinned predicate grammar), and
[Chapter 18 §§18.8–9][templates] (schema/library bindings).
The owner-approved predicate-parentheses direction recorded in LIB-01 is
still separate from this pin. No prefix conversion is made in this unit.

| Input | Observed syntax: diagnostics / recovered | Native theorem route and proof status |
| --- | --- | --- |
| Exact isolated `PlanPairInjective` | 0 / 0 | Original-source inputs collected; theorem candidates unavailable. No new proof credit. |
| [FOL syntax](fol/syntax.miz) | 56 / 51 | Not reached: unclean syntax. |
| [Collection lemmas](foundation/collection_lemmas.miz) | 242 / 207 | Not reached: unclean syntax. |
| [Binding targets](fol/binding_lemmas.miz) | 71 / 66 | Not reached: unclean syntax. |
| [Semantic targets](fol/semantics_lemmas.miz) | 40 / 39 | Not reached: unclean syntax. |
| [Source/closure helpers](source/proof_plan_lemmas.miz) | 23 / 21 | Not reached: unclean syntax. |

All five rejected inputs still have ASTs. Counts include recovery; AST
presence confers no source acceptance. Their first diagnostic byte intervals
are respectively [4379,4394) `fol_set_members`, [699,700) `(`,
[329,340) `fol_wf_node`, [220,229) `fol_tuple`, and [354,363) `src_input`.
The raw output retains every diagnostic and exact source identity.

Seven native theorem invocations further establish the boundary:

| Control / exact file in tests/capabilities/assure06 | Actual check |
| --- | --- |
| `reflexive.miz`, `false.miz`: reserved object and proofless statement | Both parse and collect; native theorem candidates unavailable, exit 1. |
| `reflexive_proof.miz`: universally quantified object reflexivity, explicit let/thus proof | Types and generates one VC; formula payload refuses before Kernel, exit 1. |
| `false_proof.miz`: same object proof shape with self-inequality | Theorem candidates unavailable, exit 1. |
| `set_proof.miz`: universally quantified set reflexivity, explicit let/thus proof | One VC, actual Kernel `Accepted`, release policy `DischargedBuiltin`, exit 0. This proves this control only, outside the project target inventory. |
| `set_false.miz`: set-guarded self-inequality with the same proof shape | Theorem candidates unavailable, exit 1; no semantic countermodel search or Kernel rejection claimed. |

The seventh invocation is the original pair proof described above. These
observations show a supported native proof control alongside blocked project
inputs. They do not assert that the pin lacks every theorem-checking facility.
The native launcher delegates to the original processor APIs used in its
`frontend_adapter/vc.rs`; it implements no theorem prover, set semantics,
new evidence format or substitute proof in Rust.

## Full coverage retained and registration handoff

The [#37 inventory](proof-plan-inventory.md) retains all 146 original
correctness targets, 28 helpers, 542 baseline examples, Algorithm A01–A37,
STG1 controls and prose obligations. These are **baseline** counts, not
current open counts or results of this run. Subsequent local/linked results
remain in the [README](../README.md#migration) at their recorded revisions.
No target is dropped, cloned, weakened or promoted here. In particular:

| Foundational helpers from #37 | Inherited status / result at this pin |
| --- | --- |
| `PlanPairInjective`, `PlanGraphLookup`, `PlanBoundaryDomain`, `PlanSequencePrefix` | Original-file proofs already recorded on later comparison processors. No additional closure or pin-level proof here. Pair isolation reaches the refusal above; full-file loading remains blocked. |
| `PlanGraphExtensional`, `PlanAppendExistsUnique`, `PlanLookupExistsUnique` | Existing open draft bodies remain open. The append body contains unproved set-construction steps; none becomes an assumption. |
| `PlanNaturalAddition`, `PlanConcatExistsUnique` | Original declarations remain open. Separate #60 addition results do not establish admission or close these declarations at this pin. |
| `PlanPutExistsUnique`, `PlanRemoveExistsUnique`, `PlanFiniteSetOperations` | Open; require actual set construction, exact domain and extensionality proofs. |
| `PlanEnumerationExists`, `PlanEnumerationLengthUnique`, `PlanFiniteInjectionBound`, `PlanFiniteProduct` | Open; require checked finite induction/enumeration/product and pigeonhole results. No induction binding or importable library theorem is established in this run. Reuse #38's saved schema observations; do not retest them. |

The 19 FOL binding and 12 FOL semantic correctness targets retain their exact
statements, dependencies and sketches in the inventory. Formation/witness
independence, free variables, capture-avoiding substitution, model/table
existence and uniqueness and semantic substitution remain unresolved.
`PlanSourceChildEarlier`, `PlanResolutionUnique` and
`PlanSelectionExcludesErrors` likewise remain open. Their containing inputs
fail syntax in this profile. All formation, model validity, common
assignment, exact-domain, freshness and visibility premises remain required.

For #40 the outstanding order remains finite graph/set construction,
duplicate-free enumeration, finite product and injection bound, then
`PlanStateInUniverse`, `TypUniverseExists`, `PlanStepExistsUnique`,
`TypStepInflationaryMonotone`, `PlanTraceUniverse`, strict growth,
termination-or-conflict, leastness and uniqueness. The semantic soundness
branch additionally needs the unresolved FOL/guard/instance results.
Runtime/MVM is not a prerequisite of these mathematical checks. The actual
blockers here are grammar, the bounded source theorem profile and missing
checked library/induction connections, not runtime or assumed consistency.

## Reproduction, exceptions and success contract

From this worktree's root, a fresh reproduction is:

```sh
bash tests/parsing/subsettrans/proof-checks.sh --assure06-pin
python3 -B -m unittest discover -s tests/capabilities/assure06 -p test_evidence.py -v
```

The new mode extends the previous check entry point and reuses unchanged
`tests/capabilities/parse.rs` and `tests/parsing/subsettrans/types.rs`.
Both byte-compare equal to the standing `formal-pr96` copies at
`941fbeda6b3543421f6a40690ac9d48d160d0e5e`. Those historical processor
comparison modes require different upstream revisions and were not run.
Their evidence stands. The prebuilt all-file inventory probe was not used
as a proof checker or a self-audit.

Actual run: `assure06.n0WgtCAe`, host `dev-linux1`, Rust/Cargo 1.99.1,
jobs=2, incremental=0, dev debug=0. Cargo.lock is seeded from the pin;
the successful offline and locked builds add only `assure06-probe 0.0.0`
to dependency identities. All builds and processor inputs stay in `/tmp`.
Upstream was clean at the beginning and after the last processor invocation.
Inputs, both raw streams (including empty ones), statuses, commands and
offset-bearing timestamps are committed in results.json.

The first preparation command tried the later scripts' `cargo-mizar`
binary target: exit 101, no such binary at the pin. Native library APIs
were used instead. The first launcher build then failed on an author error:
`SourceVariableScopeError` has Debug, not Display. The only correction is
the scope-error mapping from `e.to_string()` to `format!("{e:?}")` in
theorem.rs. The initial source is reconstructible by reversing that line;
its original hash and build streams are retained. Only that build was
continued, using the same private target directory. No processor cases
had been measured yet.

The first proofless true-control expectation was too broad: it collected
but could not enter the native theorem profile. Added explicit object and
then set proof controls measured only new conditions. Object reflexivity
stopped at payload formation; the set control reached acceptance. All
earlier observations stand. The initial entry-point attempt and intermediate
continuations exited 1 at these expectation boundaries; the final two
continuations exited 0. **No uninterrupted run of the final recipe is
claimed.** Its complete case contract is checked against the retained
individual observations without rerunning a measured processor input.

MF8 author verification covers twelve explicit syntax cases, two local
collection cases and seven native theorem cases. The syntax launcher's
exit 0 means all stated clean/reject expectations matched, including five
refusals; it is not proof acceptance. Both true and false proofless inputs
produce `collected Algorithms: []` with exit 0. Treating that empty list as
a proof would be vacuous success. The native launcher requires a nonempty
VC set and an actual accepted Kernel result for every VC. Its sole accepted
control has one recorded VC. No project target or unsupported case can earn
credit from that control.

The new evidence tests require every measured case, exact input hashes,
raw stage/status distinctions and the nonempty accepted control; removed
or duplicate cases, a zero-VC success and false acceptance fail the contract.
A differently named hardlink at an output path must be refused without
overwriting its original observation. Capture uses a private fresh directory,
fixed distinct filenames and exclusive stream creation. This is the unit's
success-contract verification, not the orchestrator's independent audit.

Actual unit verification (all exit 0):

```sh
python3 -B -m unittest discover -s /home/nakasho/orchestration/mizar-formal/checks/formal-pr96/tests/parsing/subsettrans -p test_observation.py -v
# 17 inherited observation tests passed; no processor invocation.
python3 -B -m unittest discover -s tests/capabilities/lib02 -p test_diagnostic_positions.py -v
# 4 inherited diagnostic/input-identity tests passed; saved evidence reused.
python3 -B -m unittest discover -s tests/capabilities/assure06 -p test_evidence.py -v
# 5 new evidence-contract tests passed; no processor invocation.
bash -n tests/capabilities/assure06/check.sh
bash -n tests/parsing/subsettrans/proof-checks.sh
git diff --check
```

The two launcher `cmp` commands against the `formal-pr96` paths also exited
0. These checks ran once each. No full processor suite was rerun to fix
the build or control-expectation defects. Unit-test start/end clocks are
未計測 because these immediate tool invocations captured result output
without a separate process clock; the 26 passing unit tests are observed
tool results, not inferred proof coverage.

## Passive parallel-evidence/v1 notes and completion boundary

Project/proof-target IDs and statement revision are reused above and in the
inventory. Scope and acceptance boundary are fixed to this pin-only slice;
Formal base, processor pin/tree, input hashes, host, run and attempt are in
results.json. The completion commit containing this report supplies the
artifact head; no self-referential commit hash is fabricated.

| Step | Actor/session, source and timing status |
| --- | --- |
| Shared preparation/build | Codex `/root`, author session `I39-Codex-20261220`. Preparation is unallocated across targets. The initial failed binary-target command has an observed start, raw error and exit; end is 未計測 because no end clock was captured. Build steps have exact offset-bearing start/end in results.json; initial long build used tool session 90758. |
| Fix | Same actor/session. Exact edit time is 未計測: no edit timer. An **inferred bounding interval**, not measured effort, is `2026-12-20T01:50:13.518479861+09:00` through `2026-12-20T01:50:36.596140134+09:00`, from failed-build end to build-fix start. Source is the retained compiler error, one-line edit and process clocks. |
| Proof/check | Same actor/session. Every native invocation has observed offset-bearing start/end, streams and status in results.json. Project proof completion remains blocked; authored project proof effort is 未計測 because no new supported project proof was written or checked. The control proof is separately identified above. |
| Verify | Same actor/session. Syntax/collection and native-case timings are observed in results.json. Unit validation commands/results are recorded below. These are author checks only. |
| Independent review | Orchestrator pending; session, start and end are 未計測 because no audit has occurred in this run. No audit subagent or self-audit was used. |

The [research agenda](https://github.com/aabaa/mizar-evo-research/blob/main/research-agenda.md)
was read via the connected repository tool on 2026-12-20 JST. This adds the
missing E1/A1 stage and reproduction details only. CPU profiling, peak
memory, proof productivity and parallel speedup are 未計測: no profiler,
effort study or comparable parallel baseline was collected. Process clocks
are not proof-effort or performance measurements. No missing value is
inferred to be zero.

**Drafted:** capability fixtures/launcher, evidence contract and this blocked
handoff. **Mechanically checked:** the precise syntax/collection observations
and one native control proof above. **Executed:** build and verification
software only; no Tracer/Checker semantic Algorithm, pilot, independent R
generation or P ⇒ R validation. **Proved:** set reflexivity control only;
no additional #37/#39 project target. Foundation consistency, production
correctness and source-to-AST faithfulness remain unasserted. Acceptance of
#39 is not met by this blocked slice. Push, PR creation, audit and merge are
left to the orchestrator/owner as dispatched.

[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[templates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md
