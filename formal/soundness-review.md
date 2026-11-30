# Issue #23 self-review and independent audit handoff

Implementer self-review, 2026-11-30, **ASSURE-01/v1**, branch
`issue-23-translation-vc-soundness`. Base:
`95644adf501e3fe7b7ee05887fcaabfd91d2cab5`, equal to origin/main and
remote main at inspection, including merged #22 and prior #14/#19/#21.
The remote topic branch was absent at initial implementation.
This is a **draft assurance development
handoff**, not an independent audit, completed soundness proof, issue closure
or waiver of the acceptance criteria. Initially the user authorized
implementation and push, excluding PR creation, owner PR comments and merge. No delegated
agents, upstream modifications, external messages or GitHub task writes were
used in that initial handoff. The round-1 authorization and delta are recorded
below; PR comments and push are authorized for this revision, merge is not.

## Protocol and independent specification review

First attempted `gh issue view 23 --repo aabaa/mizar-evo-formal`; sandbox
network access failed. The same command with scoped network access read the
full issue, including all five staged/Algorithm follow-ups, before changes.
Then read its complete comments, closed dependency bodies #14/#21 and the
existing #37 proof-plan issue. Read AGENTS.md, README.md, architecture,
roadmap, CONTRIBUTING.md, pinned-spec/fragment/parser boundaries, SRC-06
meaning/translation/origins/extensions, SRC-07 steps/flow/VCs/package and
the eleven targets/A37, TR-05 basis/stage-transfer targets and TR-06 handoff,
plus corrected STG1/ASSOC and mixed-stage controls.

No additional repository self-review checklist was identified. Applied the
governing protocol: independent-spec review, bounded changes, explicit
revisions/commands/results, negatives and separate assurance dimensions.
Reviewed retained pinned specification Chapters 14–17 and declaration
authorities 7/9/10, and Chapter 20's old-state assignment, immutable parameters,
Pick, exits/assertions/loop/rank/normal-return rules. Proof authoring uses
§15.2–4/§16.2. Production translation behavior was not used as a semantic
oracle. Archive integrity is checked against the Issue #2 pinned Git tree,
not a floating upstream checkout.

## Changes and acceptance review

No existing semantic definition, VC rule, origin gate or checker behavior
changed. The only new definitions are five concrete STG1 value constructors:
the identity function table, two extended models, second declaration and
closed terminal claim. They reuse the existing set/FOL/source representations.

| Requirement / review question | Finding |
| --- | --- |
| Explicit statements/status | All 18 original SRC-06 statements and 11 SRC-07 statements retain their hypotheses/conclusions and open status. Ten new open targets comprise one declaration support helper, five context/path/composition targets and four concrete STG1 semantic targets. Four proof bodies are drafted; none is accepted. |
| Independent S0 sufficiency | Written induction covers variable identities, guarded binders, shared closure, exact hints, all assertion leaves and the leading proof skeleton. FOL table/binding/closure lemmas remain dependencies, not assumed production correctness. |
| Premise truth / staged derivation | Explicit simultaneous prefix/model/claim invariant derives each of four origin cases at the actual assignment/context. It retains exact support and earlier claims, not merely acyclicity or an arbitrary success flag. New context-restriction helper exposes a change-of-allocation-context step not supplied by the existing same-context agreement target. |
| Declaration and introduction | New support helper places all parameter/result/mode-RHS support, including transitive keys, before frozen declaration. Own introduction goals may occur at/after declaration and before extension. Registration truth/inhabitation/static premises and old-goal truth precede new axioms. |
| Extensions / initial model | Written constructions by declaration kind preserve domain/old tables; old-term/formula induction preserves assignments/stacks and earlier truth. Initial model is an explicit hypothesis; no foundation consistency/model-existence theorem is claimed. |
| STG1 | Exact U={0,1,3,5}, distinct from registrations={}, event_count=6, all four row-keyed domains and signatures/edges/owners/supports retained. Detailed conditional arguments establish initial B0, E_f/U_f, old G_g, M1/M2 reduct witnesses and H; four concrete open targets expose semantic checks. No table or runner pass counts as proof. |
| Corrected ASSOC | Declaration 0 is not a registration obligation row: mixed U={1,2,3,5,7}. Association remains distinct from sufficiency and terminal claim remains outside current resolved-record generation. |
| P-to-R composition | Draft body invokes named open #24 stage-transfer result, then existing staged sufficiency with all independent core/request/static/model hypotheses. It assumes actual production stage validity separately. Terminal validity is not pulled backward or used circularly. |
| Algorithm targets | Existing eleven targets and AC/AS are reused. Written argument covers exact stores/frame, A37, nonempty/every-choice Pick, distinct exits, nested cutpoints/snapshots, assertion safety/erasure and structural/rank induction with progress. Round 1 plans the four alg_total conjuncts directly. Partial, finite return, universal totality, computability and runtime completion remain distinct. |
| Algorithm stage/source boundary | Draft resolved composition uses actual path model and B_i and explicitly requires complete Q validity there. It does not infer source/static/prerequisite authentication from package shape. Source-to-block/initializer/contract simulation and assertion-erasure lifting remain explicit AS blockers. |
| Invalid inputs | Retained controls cover malformed interpretation A37, false premise laundering, missing support/row, wrong/future stage and premature own axiom. STG1 negatives include empty U, missing static-result goal and altered declaration stamp. Existing parser invalid-call/missing-semicolon inputs were actually run. |
| Optional extensions | SRC-05 assurance comment is recorded but not selected. No reflection/calls/recursion/uninitialized/structure/conditional-definition expansion, host fallback, new prover or process infrastructure. |
| Completion criterion | Mathematical implementation/proof drafts can be delivered despite runtime absence. Main soundness proofs are **incomplete**, with the toolchain and mathematical blockers below; #23 must remain open for them. |

Self-review corrected two local draft mistakes before final checks: the
composition initially referred to nonexistent TvBundle row_ids/failed fields;
it now uses explicit U/failed with complete basis/row admission. An ASSOC
description initially called both registration events rows; it now preserves
only goal row 1. Both were draft errors, not new upstream findings. The staged whitespace
check also caught extra EOF blank lines in four new files; they were removed
before the final commit revision and push.

## Actual checks and reproducibility

Temporary manifests, scripts, byte copies and logs live under `/tmp`;
none is project infrastructure. Reproduction uses repository
`tests/capabilities/parse.rs` unchanged, edition 2026 input, and pinned
external frontend/session/lexer path dependencies.

- `gh issue view 23 --repo aabaa/mizar-evo-formal`, its `--comments`
  variant, and `gh issue view 14/21/37 --repo aabaa/mizar-evo-formal`
  (each issue separately): successful after scoped network access.
- `git rev-parse HEAD origin/main` and `git ls-remote origin
  refs/heads/main refs/heads/issue-23-translation-vc-soundness`: established
  the base/remote facts above.
- `python3 /tmp/issue23_checks.py`: 765 available upstream crate/spec/
  manifest/lock blobs match the pin's Git blob hashes; four changed/new
  Mizar files pass direct-import/name, balanced-delimiter and 339 call-arity
  checks. Exact authored copies are byte-identical; separate prefix copies
  alter only ordinary predicate calls, retaining definition heads.
  The isolated launcher's dependency identities/checksums match the pinned
  lock; only launcher package identity is new. These are textual checks,
  not scope/type/proof acceptance.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
  --locked --manifest-path /tmp/issue-23-probe/Cargo.toml`: exit 0.
  The temporary manifest names binary `assure01-syntax-probe`, points to
  this worktree's unchanged `tests/capabilities/parse.rs`, and uses the
  same three pinned path dependencies as prior #21/#22 probes.
- Authored and separate prefix commands below: exit 0 for the **stated
  rejection/clean expectations**. No authored file is accepted.

```sh
/tmp/issue-3-upstream-pin/target/debug/assure01-syntax-probe /tmp/issue-23-input \
  reject formal/source/translation_lemmas.miz \
  reject formal/source/algorithm_lemmas.miz \
  reject formal/soundness_lemmas.miz \
  reject formal/soundness_stg1.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  reject tests/capabilities/invalid_return.miz

/tmp/issue-3-upstream-pin/target/debug/assure01-syntax-probe /tmp/issue-23-prefix \
  clean formal/source/translation_lemmas.miz \
  clean formal/source/algorithm_lemmas.miz \
  clean formal/soundness_lemmas.miz \
  clean formal/soundness_stg1.miz
```

| File | Authored diagnostics / recovered | Separate prefix diagnostics / recovered |
| --- | --- | --- |
| source/translation_lemmas.miz | 72 / 65 | 0 / 0 |
| source/algorithm_lemmas.miz | 49 / 44 | 0 / 0 |
| soundness_lemmas.miz | 27 / 25 | 0 / 0 |
| soundness_stg1.miz | 12 / 12 | 0 / 0 |

Logs: `/tmp/issue-23-input-syntax.log`,
`/tmp/issue-23-prefix-syntax.log`.
Existing prefix control: 0/0. Invalid predicate call: 2/2.
Missing-return-semicolon: 1/0. The launcher collects direct-import lexical
summaries only; it neither checks dependencies nor supplies canonical
core/library artifacts. Prefix transformation localizes the existing L2
syntax boundary; it is not acceptance of the authored sources or proof bodies.

`python3 /tmp/issue23_docs_checks.py` checks document targets/pins/fences,
retention of original theorem statements and A37, target/body inventories
and explicit staged-composition/fixture contracts. Missing-target,
removed-production-validity and wrong-U textual negative controls are
rejected. These integrity checks prove no mathematical statement.
`git diff --check` and `git diff --cached --check` pass.
No semantic corpus, production exporter, MVM, ATP or proof checker was run.

## Blockers, obligations and final status

- **L2, unchanged, minimal reproducer:** existing
  `tests/capabilities/invalid_predicate_call.miz` vs
  `predicate_prefix.miz`. Parenthesized calls reject at the pin; prefix
  control is syntax-clean. Owner-approved PRED-ARG-PARENS remains separately
  pending. This blocks authored syntax before proof checking; no upstream
  edit is authorized or performed.
- Canonical set/core/library artifacts and dependency/type/proof checking
  for this draft closure remain unavailable/unconfigured at the pin.
  Syntax localization is not a repair for these gates.
- Prove foundation finite graph/pair/ordinal/table formation and induction;
  FOL totality/uniqueness, quantifier/closing/substitution and context
  restriction; SRC-03 guard/registration/inhabitation soundness; SRC-04
  introduction/model expansion/reduct preservation; and the existing
  SRC-06 S0/staged targets. The full-path helpers require prefix versions in
  the finite model-path construction. No unconstrained invariant is assumed.
- Prove store/update and small-step/stack/exit simulation, loop/rank/frame
  invariants, assertion safety and both erasure directions, every-choice
  progress, finite-return construction, exclusion of given infinite traces,
  actual-Nat well-founded descent, AC and AS. Round 1 removes the blanket
  maximal-path/dependent-choice obligation: any additional foundation
  principle needs a concrete remaining proof step, not a general requirement.
  Runtime absence does not block these mathematical drafts.
- #24 still owns TR-05 rule/basis stage transfer, complete association and
  executable Tracer/Checker refinement. The two composition bodies depend
  on named open targets and supply no proof of them.
- External source/request/static/core authentication, source-to-block/store
  and faithful text-to-AST remain separate. Genuine complete production P,
  its independent stage validity and Kernel/evidence assurance are not
  discharged. No arbitrary production-only axiom, translator-correctness or
  production-acceptance implication is assumed.
- Concrete STG1 targets are open; manual derivation, syntax cleanliness,
  metadata association and test-runner success are not proofs. No actual
  source guarantee or completed Issue #23 acceptance claim is made.

**Drafted:** conditional arguments, ten open helper/instantiation targets,
five concrete constructors and four open derivation bodies.
**Mechanically checked:** only recorded text/blob/link/whitespace integrity
and syntax observations; all four authored sources reject.
**Executed:** read-only inspection and local integrity/build/parser probes.
**Proved:** nothing; the requested soundness proof milestone remains blocked
and mathematically incomplete. No merge or issue closure is performed.
The initial independent audit/receipt covers only head `37c4b78`; the revised
head requires a separate focused independent delta audit and head-bound
receipt as applicable. The implementer does not sign or refresh that receipt.

## Owner revision round 1: focused delta

Revises owner-reviewed head
`37c4b7823022c19451942db1a77c5ad5c5e3fdbc` for
[F1–F3 and N1–N3](https://github.com/aabaa/mizar-evo-formal/pull/52#issuecomment-7280164316).
Read live #23 acceptance criteria and closed dependencies #14/#21, the
review and #37/#38 ownership before editing. This round is authorized to
commit, push and post a PR summary, with no merge or receipt refresh.
Fragment ASSURE-01/v1 and upstream spec/tool pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec` are unchanged.

- F1: remove the event-only bound from both the statement and draft assume
  block of `AssureAlgorithmOnPath`, and the redundant boundary disjunction
  from `AssurePathBackground`. All other mathematical premises and draft
  proof steps remain unchanged. No semantic definition changes.
- F2: document event versus successor-sized boundary domains, deriving
  lookup admission from `TrModelPathDef`, `FolGraphDef`, `FolValueDef`,
  `FolPairDef` injectivity and `FolSuccessorDef`. Reuse those definitions
  and existing open foundation obligations; no new helper is needed for
  this draft. Retain strict e<i and all source/declaration/support ordering.
- F3: hand-reasoned empty-ledger and exact three-event STG1-prefix controls
  show boundary lookups 0/2/3, exclusion of 4 and the new S1/af immediately
  after edge 2. Original STG1 and negatives remain byte-identical around
  the inserted section. Domain admission does not establish VC validity.
- N1–N3: plan the four existing `alg_total` conjuncts directly using local
  Pick witnesses, structural/rank induction, given traces and progress.
  No blanket maximal-path or Dependent Choice premise is required by the
  plan; choice elimination and proof completion are not claimed. Retain
  genuine Nat/snapshot/all-choice/safety premises. #37 owns missing
  intermediate statements; #38 owns abstraction review. No new dependency,
  representation, infrastructure, language feature or supported scope.

Actual focused checks (all commands exit 0 for their stated expectations):

- `python3 /tmp/issue23_round1_checks.py`: exactly four changed files;
  formal delta equals precisely the three requested bound removals, with
  every other premise/body retained; 39 open targets (29 prior + ten
  handoff), four draft bodies; unchanged STG1/negatives; three revised
  documents' links/anchors/pinned citations/fences/whitespace; changed-file
  imports/names/delimiters and 93 call arities. This temporary integrity
  checker is not a semantic or independent audit.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
  --locked --manifest-path /tmp/issue-23-probe/Cargo.toml`: successful
  incremental build of the existing pinned syntax probe.
- `/tmp/issue-3-upstream-pin/target/debug/assure01-syntax-probe
  /tmp/issue-23-round1-input reject formal/soundness_lemmas.miz
  clean tests/capabilities/predicate_prefix.miz
  reject tests/capabilities/invalid_predicate_call.miz
  reject tests/capabilities/invalid_return.miz`: authored file still rejects
  with 27 diagnostics / 25 recovered nodes; valid prefix control 0/0;
  invalid call 2/2 and missing-semicolon 1/0 reject as expected.
- The same probe with `/tmp/issue-23-round1-prefix clean
  formal/soundness_lemmas.miz`: 0/0, syntax-only separate prefix variant.
  Logs: `/tmp/issue-23-round1-authored-syntax.log` and
  `/tmp/issue-23-round1-prefix-syntax.log`. Authored bytes and current
  direct-import lexical inputs were copied separately under `/tmp`.
- `git diff --check` and `git diff --cached --check`: pass.

No full repeat of unaffected checks, upstream edit, semantic execution,
production export, ATP or proof-checker run. All ten handoff targets and
four derivation bodies remain open; no main theorem is claimed proved.
Source/static/production assumptions, pending-versus-accepted boundary and
all mechanical blockers above remain. #23 stays open for actual proofs.
Focused independent delta audit against the revised pushed head, receipt
refresh as applicable and owner re-review remain separate follow-up work.
