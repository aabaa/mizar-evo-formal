# Issue #24 self-review and audit handoff

Implementer self-review, 2026-12-01, **ASSURE-02/v1**, branch
`issue-24-tracer-verification`, base
`3acc2c5348dce47afe742d61682dc1a2a3c82fbb` (merged #25 and prior chain).
This is a draft implementation/refinement development handoff. **Issue #24
remains open: no machine-checked refinement or soundness proof is delivered.**
Independent audit is next. Commit/push are authorized; no PR creation, PR
comment, GitHub task change, merge, delegated agent or upstream edit is used.

## Governing protocol and specification review

Read the complete Issue #24 body and all three comments, including
7283178720, before changes. Initial sandbox `gh issue view 24 --comments`
failed to connect; scoped network access succeeded. `--comments` alone
printed only comments, so a separate `--json title,body,state,comments` read
also obtained the entire body. Read dependencies #17/#19/#22 (closed drafts)
and #23 (open), plus #37/#39/#40 (open mathematics/proof dependencies).
No drafted dependency is treated as proved or waived.

Read AGENTS.md, README.md, architecture, roadmap, CONTRIBUTING.md,
specification pin/parser boundary, TR-03–06 bodies and reviews, independent
SRC-01/02/03/04/06/07 interfaces and FOL binding/semantics, and #23's staged
proof development. The repository protocol in AGENTS.md/CONTRIBUTING.md is
independent-specification self-review with actual revisions/results,
negative controls and separated assurance dimensions; no additional local
checklist was found. Review used the pinned English Chapter 4 scope/guard
rules, Chapters 15/16 contexts/citations, Chapter 17 registration activation
and finite selected fragment, and Chapter 20 contract/iteration/partial/total
correctness rules. Production behavior is not a semantic oracle.

Specification and tool source pin remain
`22d63fd0673b9b00e589ef4c363f67ca350277ec`; the retained archive matches the
Issue #2 tree metadata. E1's owner overlay, D2 exclusion and all existing
fragment/unsupported boundaries remain. No new parser/host semantic route,
codec, runtime, evidence route or computability claim is introduced.

## Changes and acceptance review

The [development](refinement.md) contains the call-site matrix and inductive
proof slices. All 55 existing Tracer/Checker Algorithms now have authored
postconditions. Bodies retain their operations, guards and return values;
only contracts/invariants/direct imports are added. No Algorithm becomes
`terminating` or a first-class `func`. Existing independent source/FOL/VC and
`formal/validation.miz` meanings are unchanged.

New mathematical definitions are limited to normal-result shapes,
support-choice/type-answer relations, independent S0 row/context domains and
reference payloads, Algorithm tree/work/closed-VC/reference payload relations,
and reference-shape/Algorithm-basis interfaces. These are predicates over
existing representations, not runtime data structures or proof receipts.
Seven new open helpers in `formal/refinement_lemmas.miz` cover representation,
conditional support/completeness and Algorithm stage composition. Two new
Checker helpers supplement the original nine targets; two open derivation
bodies develop old-stage row transfer and whole-basis transfer. Eight new
open representation/support controls and a small syntax reproducer are added.
No theorem is proved.

| Requirement / registered follow-up | Self-review result |
| --- | --- |
| Every successful payload | Success implies canonical whole constructor, payload shape and caller relation. Fixed the single-expected-success antecedents in validation and declaration candidate. TV canonical representation is mandatory because zero is also malformed projection fallback. Scope maps exclude malformed surplus rows, not only missing valid descriptors. |
| Scope/environment determinacy | Reachability/ancestry/scopes/environment/resolution expose exact independent relations. Raw helper preconditions state finite formed data and exact ancestry. Reuse EnvResolutionDeterministic; prefix/path induction is planned, not proved. |
| Cluster/refined TR-03 | Exact requirements/instances/round/conflict contracts and trace invariants. Ordinary mathematical soundness/termination/leastness reuse #40. Annotated alternatives, finite support universe, conflict-free completion, initial binding and full inhabitation/support remain explicit. |
| Completed closure reuse | Preparation exposes exact `(X,facts)` eligibility. Query preserves X=Y and complete support alternatives with checked transitive rows; no re-saturation or success flag. External authenticated initial facts/site contexts remain assumptions. |
| Binding/FOL | Semantic wrappers expose independent close/open/substitution/whole-sequent/binder relations. Raw rewrite has shape only; every semantic caller independently gates its result. Capture avoidance and termination still need structural proofs/library bindings. |
| TR-04 context domain | Exact active lexical assumptions/guards stated for actual obligation rows. Non-obligation placeholders do not certify lexical contexts; current S0 typing and Checker row loops do not consume them semantically. The separate resolved/type-query route requires independently justified contexts and cannot infer them from placeholders. |
| S0/resolved coverage | Public success binds complete input, row domain, exact theorem projections and staged/closed bundle. Registration/definition goals preserve their own IDs, frozen declaration snapshot and whole supports; generation produces no acceptance. |
| TR-06 carry-forward / SRC-07 | Independent tree inventory, typed work/VC payloads, continuation/derivation/subtree preservation, fresh least-unused IDs and root/loop rule domains are exposed. Retained all 34 T groups and all 37 A groups/17 expectations/11 targets including A37. Full fresh/snapshot/child/source/state correspondence proofs and executable outcomes are still open. |
| Three Checker layers | Logical rule soundness, complete admission/correspondence and public refinement remain separate. Public success requires admitted complete basis; rule-only tests are no integrated validation. No extra assumptions/free-ID aliases/split/merge/evidence route added. |
| Stage transfer | Draft row transfer uses S_i/B_i and complete sequents; basis body uses identical schedule/background and old-stage closure. Initial B0 and e<i extensions are retained; terminal validity is never pulled backward. Consequence modus ponens is explicitly open rather than misattributed to cut/weakening alone. |
| Whole-request association | Complete C/P/R/input/output/B/maps/assignments/expected/runtime/codec/returned bytes remain the external consumer premise, separate from public pure contracts. Same binding alone authorizes no reuse or source/export authentication. |
| Conservative correspondence / finite gates | Keep exact reference work-node profile and refusal of alternative partitions. Existential mathematical gates still need finite witness checking/decidable bindings; no unrestricted search assumed executable. |
| Future SRC-05 and measurement | No SRC-05 activation; registered candidate/substitution/reduction/type-fact obligations remain future scope. Existing measurement/reuse candidates remain non-gates, conditional on H1/H2 and proved identity/invalidation/refinement. No cache/optimization/process machinery. |
| Conditional theorem boundaries | Faithful AST, exact transport, actual runtime/helper refinement, authentic contexts/static/core and complete export remain separate assumptions. #23 sufficiency and separately justified P stage validity are still required. No #15 parsing proof, #25 primary-route dependency, production Kernel proof or source-text/whole-system guarantee is claimed. |

Self-review corrected local clause ordering, a reserved identifier in a new
quantifier, an extra parenthesis, missing direct imports, and a too-weak
ancestry/descriptor shape precondition. The initial prefix probe exposed the
quantified-header limitation below. These corrections were made before final
checks; no failed initial check is represented as a pass.

## Actual checks and reproducibility

Temporary checkers, byte copies, isolated manifests and logs live under `/tmp`;
they are review aids, not project infrastructure. Source `tests/capabilities/parse.rs`
is unchanged and uses the pinned external frontend/session/lexer, edition
2026 input, and direct-import lexical summaries only. It performs **no import,
core, type, proof, Algorithm or runtime acceptance**.

- `gh issue view 24 --repo aabaa/mizar-evo-formal --comments` and
  `--json title,body,state,comments`: succeeded with scoped network access;
  dependency bodies #17/#19/#22/#23/#37/#39/#40 read separately with `--json`.
- `git status --short`, `git branch --show-current`, `git rev-parse HEAD`:
  confirmed clean requested branch/base before changes.
- `python3 /tmp/issue24_checks.py`: 765 retained upstream crate/spec/manifest/
  lock blobs match the pinned Git tree. Eighteen changed/new Mizar files pass
  known-name/direct-import, balanced-delimiter and 2,500 call-arity checks.
  Authored copies under `/tmp/issue-24-input/src` equal repository bytes;
  separate prefix copies change only predicate-call spelling, preserving
  declaration heads. These are text checks, not typing/proof acceptance.
- `CARGO_TARGET_DIR=/tmp/issue-24-target cargo build --offline --locked
  --manifest-path /tmp/issue-24-probe/Cargo.toml`: exit 0. Manifest package/bin
  is `assure02-syntax-probe 0.0.0`, edition 2024, bin path this worktree's
  `tests/capabilities/parse.rs`, and three path dependencies under
  `/tmp/issue-3-upstream-pin/crates/{mizar-frontend,mizar-session,mizar-lexer}`.
  Its lock identities/checksums match the upstream lock except the new
  launcher package. No upstream file or lock was edited.
- `python3 /tmp/issue24_run_syntax.py`: both authored/prefix probe commands
  exit 0 for the exact expected observations below. Initial prefix run had
  seven expectation mismatches; two were corrected local clause-order
  mistakes, while the other five remain explicitly rejected by lexical
  header handling. Logs: `/tmp/issue-24-input-syntax.log` and
  `/tmp/issue-24-prefix-syntax.log`.

Reproduce authored observations by copying `formal/`, `tracer/`, `tests/`
verbatim under a temporary ROOT/src and passing the following expectation/file
pairs to the compiled probe (the unchanged launcher takes ROOT then pairs):

```sh
probe=/tmp/issue-24-target/debug/assure02-syntax-probe
args=()
for file in tracer/*.miz formal/refinement_lemmas.miz formal/validation_lemmas.miz tests/tracer/refinement.miz; do
  args+=(reject "$file")
done
"$probe" /tmp/issue-24-input "${args[@]}" \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  reject tests/capabilities/invalid_return.miz \
  reject tests/capabilities/quantified_contract.miz
```

| File (tracer/ unless stated) | Authored diagnostics / recovered | Separate prefix diagnostics / recovered |
| --- | --- | --- |
| algorithm_data.miz | 22 / 16 | 2 / 0 |
| algorithm_validation.miz | 20 / 14 | 0 / 0 |
| algorithm_vcs.miz | 12 / 8 | 0 / 0 |
| algorithms.miz | 26 / 18 | 0 / 0 |
| conditional_types.miz | 22 / 16 | 1 / 0 |
| definitions.miz | 18 / 12 | 0 / 0 |
| fol.miz | 60 / 40 | 0 / 0 |
| goals.miz | 54 / 36 | 0 / 0 |
| obligations.miz | 39 / 26 | 0 / 0 |
| prerequisites.miz | 62 / 44 | 3 / 0 |
| resolution.miz | 54 / 34 | 3 / 0 |
| translation.miz | 57 / 41 | 0 / 0 |
| typing.miz | 56 / 36 | 2 / 0 |
| validation.miz | 37 / 25 | 0 / 0 |
| values.miz | 22 / 17 | 0 / 0 |
| formal/refinement_lemmas.miz | 27 / 23 | 0 / 0 |
| formal/validation_lemmas.miz | 58 / 56 | 0 / 0 |
| tests/tracer/refinement.miz | 15 / 16 | 0 / 0 |

Both runs: prefix syntax control 0/0; intentionally invalid predicate call
2/2; invalid return missing semicolon 1/0; specified quantified-contract
reproducer 1/0. Prefix variants localize syntax blockers and do not establish
acceptance of authored bytes or imported dependencies.

`HOST01_LAUNCHER=/tmp/issue-3-upstream-pin/target/debug/host01-syntax
HOST01_LAUNCHER_SHA256=<actual binary SHA-256> PYTHONDONTWRITEBYTECODE=1
python3 -m unittest discover -s tests/host -v`: **25 tests passed, no skips**,
including invalid/damaged/recovered AST, unsupported syntax, exact independent
source fixture tables, incomplete/failed/timeout transport and codec refusal.
The environment hash was computed from that existing binary with Python
hashlib (not guessed); log `/tmp/issue-24-host-tests.log`. These are retained
host/adapter regressions, **not semantic Tracer/Checker/VC executions**.

`python3 /tmp/issue24_docs_checks.py`: nine documents / 235 local/reference
links, pinned upstream paths, fences and whitespace pass. All nine original
Checker statements remain exact, with two new targets/two draft bodies;
seven new refinement helpers and eight new controls are counted. Existing
34 TR-06 groups, 37 SRC-07 groups/17 expectations/11 targets, source/corpus,
Checker rules and existing regression Algorithms remain unchanged. All 55
Algorithm bodies equal the base after removing verification-only invariants;
all 55 have postconditions. The 103-module direct import graph is acyclic
(text only, not import/type checking). Missing-outcome and weak-success
textual mutants reject; these are integrity controls, not semantic tests.
`git diff --check` and `git diff --cached --check` pass at final staging.
No semantic corpus, actual production exporter, MVM, ATP or proof checker is
invoked.

## Blockers and proof status

- **L2, unchanged:** parenthesized predicate calls reject at the pin. Existing
  minimal controls are `invalid_predicate_call.miz` and `predicate_prefix.miz`.
  Owner-approved grammar direction remains pending; no upstream change here.
- **Quantified-header capability gap:** new minimal
  [quantified_contract.miz](../tests/capabilities/quantified_contract.miz)
  uses no parenthesized predicate call. Chapter 20.1 permits an `ensures`
  formula; the quantified formula before `do` should not require an extra
  block end. The pinned frontend instead reports one lexical
  `ScopeSkeleton(MissingEnd)`, zero recovery. Read-only inspection finds
  `scope_skeleton.rs` treating a `for` binder followed later by `do` as a
  pending loop binding even across `holds`. Five separate prefix files show
  this family; algorithm_data also emits DuplicateBindingName after scope
  displacement. This is syntax-only capability evidence and a minimal
  upstream handoff, not authorization to patch upstream or invent syntax.
- Actual dependency/core/library/type/proof checking remains unavailable for
  this authored closure. Exact finite enumeration/cardinality, equality,
  map/set/ordinal/byte operations and decision bindings require proof and
  executable implementations, not merely existential definitions.
- #37/#39/#40 foundational/FOL/source/ordinary closure proofs are open.
  Annotated support bounds/completeness, every normal-return contract,
  structural fresh/capture/coverage proofs and all Checker mathematical
  targets remain open. Two authored derivation bodies discharge none of
  their named dependencies. Completion of #24 is blocked/incomplete.
- H1 runtime/lossless payload codec, H2 genuine complete P export/semantic
  adaptation and authentic source/static/core/assignment/invocation producers
  remain separate unavailable gates. Exact byte transport does not prove
  faithful AST parsing, runtime correctness, P validity or Kernel soundness.

**Drafted:** contracts/invariants, payload interfaces, seven refinement and
two Checker helpers, two open mathematical bodies and eight open controls.
**Mechanically checked:** recorded text/blob/link/retention/whitespace checks,
probe build and syntax observations only; all eighteen authored semantic/
control files reject at syntax, plus the minimal quantified-header reproducer.
**Executed:** read-only inspection, integrity/build/parser probes and 25 existing
host tests. **Proved:** nothing. No semantic result, issue closure, source
fidelity, production Kernel soundness or whole-system assurance is claimed.
