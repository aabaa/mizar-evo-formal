# Issue #21 self-review and independent audit handoff

Implementer self-review, 2026-11-30, **SRC-07/v1**, branch
`issue-21-algorithm-semantics-vc`. Clean base:
`7ae5bdf207872ddb4f37eab5cd1b6fdbd83f87ed`, equal to origin/main and remote
main at inspection, including merged #7, #19 and #20. The topic remote was
absent. This is not the independent audit, a proof or an acceptance receipt.
The user authorized implementation and push, and explicitly excluded PR
creation, owner comments and merging. None of those excluded actions was taken.

## Protocol and specification review

Read Issue #21 in full first (`gh issue view 21 --repo aabaa/mizar-evo-formal`),
including the PR #35 extension, then closed dependency bodies #6/#14. Read
AGENTS.md, README.md, docs/architecture.md, docs/roadmap.md, CONTRIBUTING.md,
the specification/fragment/parser boundaries, existing FOL-03/SRC-06 judgments
and their reviews. No additional repository self-review checklist was found;
the governing protocol requires independent-specification review, small scoped
changes, exact revisions/commands, negative inputs and explicit assurance
status/obligations. No delegated agents were used.

The language/parser pin remains **22d63fd0673b9b00e589ef4c363f67ca350277ec**.
Read the retained pinned Chapter 20, particularly §§20.1.2–4, 20.2.6,
20.3–5, 20.7.2 and 20.13.1–7, including the reflection and E1–E5 boundaries,
and the §13.1.2 set-functor authoring example. Local archived specification,
crate/manifest/lock bytes were checked against the pin's Git tree. Production
checker output was not used to derive an expected semantic outcome.

| Scope / acceptance criterion | Self-review finding |
| --- | --- |
| Bounded mathematical fragment | Six `.miz` files cover initialized resolved scalar blocks only, with finite formation witnesses. Source declaration prefixes, uninitialized/dependent state, fields, void, calls/recursion, for/match, ghost/snapshots/claims and reflection are explicit exclusions. No S0/source grammar, host or Tracer implementation changed. |
| Local state / assignment | Exact G-store updates use old RHS values and preserve other identities. W excludes immutable source identities under the source-authentication hypothesis. Relational successor VCs substitute only the continuation, preserving the old-state discipline rather than rewriting accumulated facts. |
| Control / contracts | Independent small steps use separate Normal, Return, Fail, assertion error, Break and Continue states. Continuation unwinding consumes the innermost loop. Separate static flow rejects fallthrough and out-of-loop jumps, including dead syntax; total mode forbids fail anywhere. |
| Partial / total / normal return | Partial includes every-return Q and assertion safety, allowing failure/divergence. Total explicitly requires some finite normal return, excludes infinite paths and requires every stuck reachable path to be a value return. No timeout/equality/ATP fact supplies a return. Nat semantics is independently well-founded, not an uninterpreted production assumption. |
| Loop / side obligations | Entry establishes T and I. Body/exit/rank checks universally close arbitrary head stores, losing entry-only mutable facts. Normal/continue restore I and decrease; break restores I and the outer continuation without not-guard or decrease. All child side goals survive even when partition differs from production. Nested loops get fresh immutable measure snapshots. |
| Pick / reflection | Static nonempty-set route requires existence plus all-choice correctness; p keeps old state. Empty Pick's semantic failure is distinct from a false nonemptiness VC. Type-based/unchecked fallback, ghost and reflection paths remain unsupported; R1/R2/R3, UID, Adm/InputOK, certified meaning/import and E1–E5 gates are documented, never fabricated. |
| Complete independent reference | Root obligation plus exact child/loop goal unions are pending. The package preserves every earlier ledger sequent with exact direct/transitive support and source order. Source/stage authentication is explicitly stronger than package shape or arbitrary false-premise sequents; pending goals never enlarge B. |
| Soundness / completeness | Eleven open Mizar targets include partial/safety and total sufficiency, finite return, prerequisite coverage and existence of generation. AC is an additional open relative Hoare-calculus completeness statement; AS is the open source/staged composition target. No absolute semantic completeness or FOL decision procedure is claimed. |
| Negative cases | 36 hand-reasoned case groups and 16 open Mizar expectations include stale facts, wrong results, bad jumps/writes, unreachable fail, assertion failure, break/continue, no measure/Nat, every-choice, missing prerequisites, false premise origins, unsupported reflection and invalid assurance promotion. All remain unexecuted. |

Self-review corrected authoring mistakes before handoff: an extra closing
parenthesis, undeclared set operators, reserved field/variable names, missing
direct lexical imports and an undeclared package graph variable. Those were
local draft defects, not upstream findings. A chosen prerequisite closure
graph replaced a potentially infinite set of every possible closure spelling.
Totality was strengthened to require an explicit finite return as well as
universal path conditions. No reference obligation was removed to fit a
production verdict. The initializer/source-authentication boundary and globally
checked invariant-calculus completeness limit are explicit in the final text.

## Actual commands and results

Temporary scripts, launchers, inputs and logs are under `/tmp`; no process
infrastructure was added to the repository.

- The first sandboxed GitHub read failed to connect. Scoped read escalation
  succeeded for #21 and dependencies #6/#14. `git rev-parse HEAD origin/main`
  and `git ls-remote origin refs/heads/main
  refs/heads/issue-21-algorithm-semantics-vc` established the base/remote facts
  above. No GitHub issue/comment/PR write was made.
- `python3 /tmp/issue21_checks.py`: **765 pinned Git blob matches**;
  six new files' imported closure, earlier-only names, balanced delimiters,
  unique new labels, **536 call arities** and variable-token coverage pass.
  Exact authored syntax copies are byte-identical; prefix copies are separate.
  The temporary launcher lock's dependency identities/checksums and dependency
  names match the pinned lock; only the launcher package identity is new.
  These are text/integrity checks, not mathematical or scope/type checking.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
  --locked --manifest-path /tmp/issue-21-probe/Cargo.toml`: exit 0. Built
  unchanged `tests/capabilities/parse.rs` against pinned external
  mizar-frontend/session/lexer with an isolated temporary manifest/lock.
- The authored probe command below exits 0 for expected **rejections** and
  controls, not accepted definitions. The separate prefix command exits 0
  with zero diagnostics/recovered nodes on all six files. Earlier localization
  runs exposed the authoring errors above; final observations replace those
  failed temporary experiments. No upstream code or pin was changed.

```sh
/tmp/issue-3-upstream-pin/target/debug/src07-syntax-probe /tmp/issue-21-input \
  reject formal/source/algorithms.miz \
  reject formal/source/algorithm_flow.miz \
  reject formal/source/algorithm_vcs.miz \
  reject formal/source/algorithm_package.miz \
  reject formal/source/algorithm_lemmas.miz \
  reject formal/source/algorithm_examples.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  reject tests/capabilities/invalid_return.miz
```

Log: `/tmp/issue-21-authored-syntax.log`. All exact authored inputs have ASTs
but reject; all prefix observations are syntax-only with unchecked imports.

| Input | Authored diagnostics / recovered | Prefix diagnostics / recovered |
| --- | --- | --- |
| algorithms.miz | 40 / 36 | 0 / 0 |
| algorithm_flow.miz | 17 / 15 | 0 / 0 |
| algorithm_vcs.miz | 29 / 27 | 0 / 0 |
| algorithm_package.miz | 2 / 2 | 0 / 0 |
| algorithm_lemmas.miz | 43 / 39 | 0 / 0 |
| algorithm_examples.miz | 35 / 36 | 0 / 0 |
| existing prefix control | 0 / 0 | not transformed |
| existing invalid predicate control | 2 / 2 | not transformed |
| existing missing-return-semicolon control | 1 / 0 | not transformed |

The prefix command uses `/tmp/issue-21-prefix`, replacing all six `reject`
arguments above with `clean` and omitting the three controls. Log:
`/tmp/issue-21-prefix-syntax.log`. Ordinary predicate applications are localized
to the old prefix term-list form in copies only, retaining definition heads.
The launcher uses direct-import lexical summaries, edition 2026, and no
canonical core/library closure, dependency typing or proof checking. This
neither implements the pending predicate extension nor establishes source
fidelity. All six authored sources remain rejected.

`python3 /tmp/issue21_docs_checks.py` checks changed documentation targets,
pinned source paths, fences, 36 unique fixture IDs and the 11/16 open-target
inventories: **209** target/path/reference/fence checks passed, with missing-target
and floating-pin negative controls rejected. `git diff --check` and
`git diff --cached --check` passed. Initial staging failed because the linked
worktree index is outside the writable root; scoped Git escalation succeeded. No semantic corpus, production differential, MVM, ATP or proof
checker was run; the new cases have no executed pass count.

## Unresolved obligations and audit handoff

- **L2 unchanged:** existing `tests/capabilities/invalid_predicate_call.miz`
  and prefix control reproduce the known predicate-call pin boundary. The
  separately owner-approved PRED-ARG-PARENS direction is pending. O1 message
  fail is excluded, not repaired. No new upstream defect or extension is
  claimed; no upstream checkout was modified.
- Canonical core/library artifacts, dependency/type/proof checking, the
  runtime/codec and authenticated source/executable bindings remain
  unavailable or unconfigured as recorded in prior reviews. Authored syntax
  rejection is independent of these later gates.
- Prove foundation pair/tag/finite graph and set-functor existence/uniqueness;
  FOL syntax/binding/substitution/model semantics; progress, immutable frame,
  flow/stack correctness and checkpoint-erasure simulation, assignment/Pick lemmas; invariant induction and
  well-founded Nat descent with nested snapshots; all-choice maximal-path
  decomposition (including dependent choice); the 11 targets, AC and AS.
  None is an assumed accepted theorem. No foundation consistency/model
  existence result is claimed.
- #22 must authenticate source/declaration/initializer/static/prerequisite
  correspondence, preserve source occurrence multiplicity and every reference
  goal, implement pure Algorithm generation and refuse excluded constructs.
  Package shape alone cannot authenticate an arbitrary origin/context.
  #23/#24 own sufficiency/refinement proofs, with #15 source fidelity and
  #7/#25/#26 evidence/production-validity composition kept separate.
- Future comparison must use complete P/R and the justified P-to-R direction;
  production validity, semantic reference sufficiency and source fidelity are
  independent. Unknown, unsupported, timeout, failure and agreement alone
  establish none of them. No existing #19 runtime behavior was changed.

**Drafted:** bounded semantics/VCs/package, 36 groups, 16 expectations,
11 theorem targets plus AC/AS and exclusions. **Mechanically checked:** only
recorded integrity/whitespace and syntax observations; all six authored files
reject, temporary prefix copies are syntax-clean with unchecked imports.
**Executed:** repository/specification reads, temporary integrity/build/probe
commands only. **Proved:** nothing. Independent audit is pending on the pushed
commit; no PR, owner comment, merge or issue closure is performed.
