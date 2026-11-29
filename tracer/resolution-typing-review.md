# Issue #16 self-review and audit handoff

Scope: **TR-03/v1**, initial **INIT-02/v1 S0** plus the unchanged resolved SRC-03/SRC-04 mathematical fragments. Branch `issue-16-reference-resolution-typing`; base/remote main **`44e44836d982c21025acc755185f39754d1a663e`**, merged Issue #14/PR #42. Normative specification and syntax tool remain **`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. The explicit E1 owner overlay is separately selected at **`f3cf0b613403c4643128dae491b25c4313d18b40`**; that task contract is planned upstream, not a normative/tool repin. D2 remains the separate owner decision at **`589d2b234e858744c419ffa152bf45c3a57c0aa9`**, with conditional definitions unsupported.

## Protocol and review inputs

Read Issue #16 in full before implementation. The initial `gh issue view 16 --repo aabaa/mizar-evo-formal` failed on sandbox network access; its scoped escalated retry returned no text. Connected GitHub `fetch_issue` and `fetch_issue_comments` supplied the complete body and confirmed no comments. Read AGENTS.md, README.md, docs/architecture.md, docs/roadmap.md, CONTRIBUTING.md, pin/fragment records, and the relevant formal/Tracer interfaces and reviews. Connected reads confirmed #8/#9/#11/#12 closed with reviewed draft deliveries, and #14 closed after the corrected B1/B2 draft was reviewed/merged. Their checking/proof limitations are not waived. Also read #17/#20 for the type/prerequisite and fixture handoffs. No task was delegated.

The repository self-review protocol is [AGENTS.md](../AGENTS.md) and [CONTRIBUTING.md](../CONTRIBUTING.md): review against independent specification, report actual commands/revisions and separate draft/check/execution/proof status. There is no additional checklist. This is the implementer's review, **not independent audit or acceptance**. The user authorized commit/push only, with no PR creation, issue closure or merge.

Reviewed pinned Chapters 4 §4.6, 15 §15.10, 17 §§17.1/17.3.4/17.7 and 7 §7.8 against the scope/activation/inhabitation routines; Chapters 10 §10.3, 13 §13.4 and 20 §§20.1–20.4/20.9 against the helper functions, Algorithm bodies and computability limits. Source syntax, environment visibility, definitions and guarded translation use the existing clause tables. No production resolver, elaborated AST, compiler typing result or production FOL was an oracle.

## Round 1 correction of owner review 7263199102

Reviewed the owner's [B1/N1/N2 findings on PR #43](https://github.com/aabaa/mizar-evo-formal/pull/43#issuecomment-7263199102) against exact head **`919022dad3b927b0e8ff11da2bd009c9e494df93`**. The worktree was clean on the requested branch at that head. Re-read the governing repository documents, Issue #16 and the #2/#8/#9/#11/#12 dependency bodies/state through connected GitHub reads; all dependencies are closed. Read #17's explicit TR-03 follow-up and pinned Chapter 12 §§12.3–12.6 and Chapter 20's contracts/computability boundary. No sub-agent, production implementation, upstream edit, extra proof search or new runtime infrastructure was used. This is implementer self-review; **fresh independent audit of the revised pushed head remains pending**, followed by the owner's re-review/merge process. No new PR, review request, issue comment or merge is made in this round.

| Finding | Bounded correction and self-review |
| --- | --- |
| B1, owner option B | Added mathematical `trc_conditional_step`, `trc_conditional_clear` and `trc_completed` predicates. Completion requires exact finite propagation rounds from the actual initial annotated facts, conflict-free throughout and at the final fixed point. This excludes unsupported extra facts, preserves all antecedents and alternative supports, and uses reviewed `tr_propagation` rather than production behavior. Successful closure now promises that relation in an **unproved** `ensures`; queries require it and receive the actual seed, with no repeated closure. |
| B1, #17 binding | The [Eligible relation](resolution-typing.md#completed-closure-input-contract-b1-option-b) additionally requires independently authenticated seed origins and checked table/ledger under the exact same request/site/signature/vocabulary/allocation/full lexical context/shared assignment/frozen terms/inputs. These are explicit external mathematical call-site obligations, not a new authentication mechanism or a completion flag. Raw completion does not authenticate inputs. #17 must Block incomplete, conflicting or mismatched use without making an out-of-contract query; pending goals never become accepted evidence. |
| B1 regressions | Added unsaturated opposed-rule ineligibility, the exact annotated conflict result after closure, two successful queries reusing one completed closure, and fixed-point facts with a changed seed. Context/assignment/site mismatch expectations are also stated explicitly for Eligible; identical ground bytes cannot authorize reuse. All calls/expectations are drafted, **unexecuted and unproved**. The positive attributed comparison retains the mixed support `{0,1,2}` as well as `{0,2}` and `{1,2}`. |
| N1 | For every relevant row d and every k in its recorded support, the helper checks k's actual row, finite shape/existence/order/failure constraints and `L_k ⊆ L_d`. It still refuses `L_d ⊄ K`; it never repairs omitted support. Only K (direct IDs plus their recorded supports) and its edges are checked; full-ledger/origin admissibility remains `tr_staged_reference`. Added the exact masked `{0,2}` counterexample and its valid full-row control to support comparisons. |
| N2 | Audited all five Algorithm files and regression calls against defining modules under pinned Chapter 12; no implicit re-export is used. Added `formal.source.proof_obligations` for `tr_row` in prerequisites. Regression calls now directly import `formal.fol.syntax`, `formal.foundation.collections`, `formal.source.syntax`, `formal.source.types`, `formal.source.registrations`, `formal.source.proof_obligations` and `formal.source.conditional_obligations`. The other four Algorithm files already have their needed direct imports. This is static ownership review, not module-scope type acceptance. |

### Round 1 actual checks (2026-11-30)

- `python3 /tmp/check_tr03.py`: passed; **765** cached specification/crate/manifest/lock blobs match the original pin, **554** named definitions and **5,807** arity occurrences pass; **34** Algorithm declarations remain (no new Algorithm body). Delimiter, dependency-DAG and variable-token integrity checks and unknown-name/wrong-arity/cycle negative controls pass. This is text integrity, not scope/type/semantic checking. The 70 source and 50 environment expectations remain open.
- `python3 /tmp/check_tr03_round1_imports.py`: all six files pass direct defining-module coverage for named definitions/types. Removing the owning imports for `tr_row` or `lib_ok` is detected by the negative controls. This temporary text inspection supplies no type/dependency-checking result; global known names alone were not used to infer visibility.
- `python3 /tmp/probe_tr03.py`: exact authored copies and separate old-prefix localization variants prepared; dependency identities still match pinned Cargo.lock. `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-16-probe/Cargo.toml`: exit 0, unchanged syntax launcher/dependencies.
- The exact commands below returned exit 0 because rejection/clean expectations matched. Authored counts: definitions **15/10**, prerequisites **43/32**, resolution **45/30**, typing **33/22**, values **22/17**, regression calls **6/4** (diagnostics/recovered). All six authored files reject; the regression file now contains parenthesized predicate applications and is also L2-blocked. Prefix control is **0/0**; invalid-predicate and invalid-return controls reject at **2/2** and **1/0**. Prefix-localized variants of all six files are **0/0**. Logs: `/tmp/issue-16-round1-input-syntax.log`, `/tmp/issue-16-round1-prefix-syntax.log`. No authored-source, dependency or type acceptance follows.
- `python3 /tmp/check_tr03_round1_docs.py`: document paths/anchors/pinned upstream paths/references/fences and negative missing-file/floating-pin controls pass. The E1 fixture still has exactly 136 bytes with only offsets 87/109/126 changed; all five regression suites now total **31** drafted comparisons. This is byte/document integrity only.
- `git diff --check` and `git diff --cached --check`: passed. Initial staging could not write the linked-worktree index outside the writable root; scoped escalation succeeded for the five reviewed files. The connected PR read confirmed remote head at the reviewed SHA before edits. Final local/remote head equality is checked after push and reported at handoff; no force push or merge is authorized.

```sh
/tmp/issue-3-upstream-pin/target/debug/tr03-syntax-probe /tmp/issue-16-input \
  reject tracer/definitions.miz reject tracer/prerequisites.miz \
  reject tracer/resolution.miz reject tracer/typing.miz reject tracer/values.miz \
  reject tests/tracer/algorithms.miz clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz reject tests/capabilities/invalid_return.miz
/tmp/issue-3-upstream-pin/target/debug/tr03-syntax-probe /tmp/issue-16-prefix \
  clean tracer/definitions.miz clean tracer/prerequisites.miz \
  clean tracer/resolution.miz clean tracer/typing.miz clean tracer/values.miz \
  clean tests/tracer/algorithms.miz
```

**Round 1 status:** mathematical preconditions/refinement relations, Algorithm contract/support corrections, direct imports, calls and docs are **drafted**. Only the recorded text/ownership/document/whitespace integrity and bounded syntax observations are **mechanically checked**. Only review/build/syntax-probe software was **executed**; no semantic Algorithm, regression, Tracer, runtime, ATP or evidence checker ran. Nothing is **proved**. S0, the reviewed E1 overlay, D2 exclusion and the original specification/tool pin are retained. L2 parser syntax, executable predicates/library bindings, module/type checking, seed/core/import/static authentication, runtime/codec and all refinement/termination/soundness proofs remain blocked/open. Unavailable prerequisites cannot yield an accepted environment. The original submission evidence below is historical and does not constitute an audit of this correction.

## Original submission self-review (historical)

| Scope / acceptance requirement | Artifact, check and limitation |
| --- | --- |
| Structural preflight and direct slice follow-up | `src_slice` now has natural endpoints and its own `l <= h <= n` bounds. Four new open formal expectations cover EOF/past-EOF/reversal/nonnatural offsets. `trc_slice` compares exact bytes and final length, and preflight checks each slice independently of token-range guards. Eight draft calls include empty source, ordinary and nonempty-past-EOF controls. Source/AST correspondence remains unproved. |
| Explicit environments and scope/name resolution | Graph reachability computes separate dependency/public re-export closures; scope tables derive exact visible regions from child slots/order. Same-role collisions, variable shadowing, unsupported module citations, missing/ambiguous candidate sets and exact reference graphs retain SRC-02 rules. No implicit provider, import widening or order winner. Environment/row predicate gates still need executable refinements. |
| E1 owner alignment | SRC-02/v2 removes the old cross-role gate; the compatibility predicate is explicitly empty. Replaced its blocked expectation with permission, positive distinct-identity resolution and no-label-to-variable fallback; the reverse fallback control remains. The complete 38-node E1 mutation trace changes exactly three bytes and retains all 20 resolution entries. Source designs include visible module label/variable sharing and missing-role controls. TR-01/current overview docs are aligned; old review observations are explicitly historical. |
| S0 typing and attributes | Source term/parenthesis typing constructs separate term/required-guard graphs from independent resolution and retains binder identities. Resolved checks preserve full guards, exact inhabitation keys, both literal polarities, set-to-object widening, all rule antecedents and every consequent. Existentials never create facts about arbitrary subjects. Ordinary closure stops only at fixed point or conflict; the active evidence set is a separate external premise. |
| Earlier pending registration use | The separate conditional table checks each registration's own staged-origin obligation and full transitive support; antecedent support combinations retain alternatives. Exact guard and existence support are combined. Missing/failed/current/future/circular/nontransitive or unowned prerequisites block. Imported seed meanings and lexical contexts require external authentication; no well-shaped pair authenticates them. Opposed conditional facts conservatively block. No provisional promotion to J/background/exports. |
| Corrected #14 definition boundaries | Candidate/use validators consume independently constructed witnesses and check the full `tr_definition_introduction/use` gates: immutable declaration site, old signature, source origin, own goal slots/IDs, static stamp/direct support, declaration-time inhabitation and exact installed later extension. No semantic entailment oracle or `def_release` call. These gates are draft mathematical predicate validations, not implemented executable evidence producers or FOL goal constructors. |
| Unsupported semantics and acceptance | Conditional definitions (D2), enriched source types/registrations/definitions, overloads/templates/general matching remain unsupported. `lib_ok` is subroutine completion only. No function produces an accepted environment, authenticated receipt, TR-01 Generated bundle or proved theorem. Incomplete predicate/library/runtime support remains explicit rather than fabricated acceptance. |

Self-review corrected local draft errors: a reserved identifier (`existence`), missing direct lexical imports, contract-quantifier names colliding with body bindings in the pinned lexical scope scan, and an omitted finite-support guard before traversal. A named annotated-state predicate avoids the localized contract-scope diagnostic. These are draft/localization findings, not new upstream defect claims. Later review added the S0 term/guard path, finite support-table/state preconditions, and the nonlocal-citation prepass to preserve phase precedence. No false-premise row or later registration is substituted for declaration evidence.

## Original submission checks (2026-11-29, historical)

All checks ran on 2026-11-29. Temporary scripts, probe manifests/locks, exact copies and prefix variants are under `/tmp/issue-16-*` or `/tmp/*tr03*.py`; none is project runtime infrastructure. No semantic Algorithm, mathematical expectation or proof was executed.

- `git rev-parse HEAD origin/main`: both base SHA above on the clean requested branch before edits. `git ls-remote origin refs/heads/main refs/heads/issue-16-reference-resolution-typing`: initial sandbox DNS failure; scoped escalation succeeded, showing remote main at that base and no pre-existing remote topic branch.
- `python3 /tmp/check_tr03.py`: 765 upstream specification/crate/manifest/lock blobs match the pinned cached Git tree; 551 named definitions and 5,707 arity occurrences pass, including 34 Algorithm declarations across the checked files (25 new implementation bodies, five new regression bodies, four existing foundation wrappers). Balanced delimiters, new dependency acyclicity and new variable-token coverage pass. Unknown-name, wrong-arity and dependency-cycle corruptions reject. This is text integrity, **not lexical scope, type or semantic checking**. Formal examples remain explicitly open: source 70 (66 historical + 4), environments 50 (48 historical − 1 old E1 case + 3).
- `python3 /tmp/probe_tr03.py`: exact authored copies and separate prefix-localization copies prepared; all dependency version/source/checksum identities match the pin's Cargo.lock, with only the probe package added.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-16-probe/Cargo.toml`: exit 0. The unchanged [syntax launcher](../tests/capabilities/parse.rs) uses pinned `mizar-frontend`, `mizar-session`, `mizar-lexer` path dependencies, edition 2026, direct-import lexical summaries, no extra implicit core and no semantic dependency checking. The manifest points to this worktree's launcher. No upstream code was changed or rebuilt with patches.
- `python3 /tmp/check_tr03_docs.py`: local targets/anchors, reference labels/fences and full pinned upstream paths pass; missing-file/floating-pin corruptions reject. The complete E1 fixture remains exactly 136 bytes with only offsets 87/109/126 changed, and the five regression Algorithms contain 24 comparisons. This checks byte/document integrity only, not resolution or type semantics.
- `git diff --check`: passed. `git diff --cached --check` also passed after staging all 30 changed/new files. Initial staging hit the linked-worktree index outside the writable root; scoped escalation succeeded. Exact commit and remote-head checks follow at push/handoff.

The actual syntax commands (combined here for reproducibility) were:

```sh
/tmp/issue-3-upstream-pin/target/debug/tr03-syntax-probe /tmp/issue-16-input \
  reject formal/source/syntax.miz reject formal/source/examples.miz \
  reject formal/source/environments.miz reject formal/source/environment_examples.miz \
  reject tracer/definitions.miz reject tracer/prerequisites.miz \
  reject tracer/resolution.miz reject tracer/typing.miz reject tracer/values.miz \
  clean tests/tracer/algorithms.miz clean tests/source/namespace_roles.miz \
  clean tests/source/resolution.miz reject tests/source/resolution_duplicate_variable.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz reject tests/capabilities/invalid_return.miz
```

Exit 0 means those rejection/control observations matched, **not authored-source acceptance**. Log `/tmp/issue-16-input-syntax.log`.

| Exact authored input | Diagnostics / recovered | Status |
| --- | --- | --- |
| `formal/source/syntax.miz` | 49 / 46 | Rejected |
| `formal/source/examples.miz` | 161 / 174 | Rejected; 70 expectations open |
| `formal/source/environments.miz` | 76 / 68 | Rejected |
| `formal/source/environment_examples.miz` | 147 / 146 | Rejected; 50 expectations open |
| `tracer/definitions.miz` | 15 / 10 | Rejected |
| `tracer/prerequisites.miz` | 36 / 26 | Rejected |
| `tracer/resolution.miz` | 45 / 30 | Rejected |
| `tracer/typing.miz` | 33 / 22 | Rejected |
| `tracer/values.miz` | 22 / 17 | Rejected |
| `tests/tracer/algorithms.miz`, `namespace_roles.miz`, `resolution.miz`, prefix control | 0 / 0 each | Syntax-clean, imports unchecked |
| Duplicate-variable / invalid-call / invalid-return controls | 1/0, 2/2, 1/0 | Expected rejection; diagnostics alone reject |

Every input above had an AST. AST presence alone is insufficient. In separate prefix copies, only ordinary predicate applications are converted to the old term-list notation; definition heads remain intact. The following checked **all ten changed/new mathematical/Algorithm files**, each with zero diagnostics/recovered nodes, exit 0; log `/tmp/issue-16-prefix-syntax.log`:

```sh
/tmp/issue-3-upstream-pin/target/debug/tr03-syntax-probe /tmp/issue-16-prefix \
  clean formal/source/syntax.miz clean formal/source/examples.miz \
  clean formal/source/environments.miz clean formal/source/environment_examples.miz \
  clean tracer/definitions.miz clean tracer/prerequisites.miz \
  clean tracer/resolution.miz clean tracer/typing.miz clean tracer/values.miz \
  clean tests/tracer/algorithms.miz
```

These temporary variants localize drafting errors and the unchanged L2 blocker. They do not accept the authored bytes, supply a new grammar/tool pin, check dependencies/types, execute the routines or prove their contracts. Previous upstream parser/checker/VC corpora were not rerun: upstream is unchanged and those runs would not discharge the new routine/library obligations.

## Remaining obligations and owner handoff

Recipient: **aabaa, project/upstream owner**, through this branch's independent audit handoff. No external issue/comment or upstream edit is sent. #17 receives the explicit typing/support profile, completed-closure eligibility obligation and frozen declaration contract; #20 receives direct-slice, E1, conditional-registration, support-mask and closure-mismatch traces plus the retained SRC-06 B1/B2 traces. No new task queue or dispatch dependency is introduced.

| Finding / bounded example | Required disposition |
| --- | --- |
| L2 unchanged: parenthesized ordinary predicate in any new routine | Authored syntax rejects at the pin; old-prefix copies localize it. Owner-approved predicate-parentheses direction remains pending upstream. No repin/extension implementation here. |
| L4/executable gates: `trc_get`, `trc_size`, finite map/set/ordinal operations and `src_row`/staged-origin predicate tests | Mathematical definitions/gates are present, but existence/uniqueness, computable finite-data realizations, decision refinements and verified bindings remain open. A `means` definition or syntax-clean call is not an evaluator. Do not execute an unimplemented gate or claim a fully executable decider. |
| O2/L3: synthetic core roles and `tr_static_stamp(...) in J` | Explicit membership is not authentication. Actual core/dependency/import/static/evidence producers and exact context/revision binding remain unavailable. No accepted environment or receipt is generated. |
| E1: simultaneous variable/label spelling | Resolved in the independent SRC-02/v2 overlay; upstream task remains planned and normative specification/tool pin unchanged. Historical parser observations imply no revised upstream resolution acceptance. |
| Conditional closure completion/conflict/diagnostic ordering | Queries now require a completed derivation and external site-indexed Eligible input contract; their refinement/authentication remains open. Opposed conditional facts conservatively block; conflict-completeness and exact support refinement are open. Internal subroutines may return one of several failing witnesses; full TR-01 ordered request diagnostics are #17, not claimed here. |
| D2 and enriched source forms | Unsupported until their own reviewed semantics and source interface exist. No fallback synthesis, default domain narrowing or lost prerequisite. |

**Drafted:** five implementation files with pure Algorithm bodies and explicit mathematical helper/gate dependencies; bounded SRC-01/SRC-02 corrections; five test Algorithms/31 comparisons; formal/hand/source regression expectations and interface documentation. **Mechanically checked:** recorded text/blob/link/whitespace integrity and bounded syntax observations only; the original nine authored implementation/formal files and the revised regression file reject at the unchanged parser. **Executed:** review/build/syntax-probe software only; no Mizar-evo Algorithm, Tracer, runtime, semantic test, ATP or evidence checker. **Proved:** nothing.

Unresolved targets include helper existence/uniqueness and executable refinement, finite-set loop typing, scope/resolution exactness and determinism, ordinary/provisional closure termination and soundness, all support/guard/inhabitation refinements, definition stage/receipt correspondence, foundation/model existence, faithful source/record input, runtime/codec fidelity, #17 complete generation and #23/#24 assurance. The 120 source/environment expectations and all inherited FOL/SRC targets remain open. No `terminating` promotion or accepted output is inferred. Push delivers the draft implementation milestone for a fresh independent audit; it does not waive these blockers or authorize a PR/merge.
