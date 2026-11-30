# Issue #13 implementer self-review and audit handoff

## Owner-review revision round 1 (current)

2026-11-30, refining **`5aca837cc5b3722d49444d0e96c19e9ec7f33c20`** on
the same authorized branch, against the [owner's PR #50 review](https://github.com/aabaa/mizar-evo-formal/pull/50#issuecomment-7274625851).
The user authorizes commits, push and a PR summary comment for this round;
the original delivery authorization recorded below is historical. Issue #13
is open; dependencies #11/#12 are closed/completed. This is implementer
self-review only. The focused independent delta audit and any head-bound
receipt refresh follow separately; the earlier PASS/receipt covers only the
old head, not this revision. No receipt is signed/refreshed here, and no
sub-agent, merge or issue closure is performed.

The fragment remains **SRC-05/v1**, with unchanged specification/parser pin
**`22d63fd0673b9b00e589ef4c363f67ca350277ec`**, S0 exclusions and per-family
scopes. Re-read pinned §§19.2.3/19.4.3–4, §§17.6.4/17.9.4 and
§§18.2.5–6/18.10.1/5, plus `typ_requirements`, `typ_fact_formula`,
`typ_conjunction`, closure, substitution and existing use relations.

- **F1:** Corrected the vector-strictness prose and O11's explanation;
  added O13 / `ElbEqualSecondPosition` for (A,O) over (O,O) with arguments
  (A,O). `specificity.miz`, including `spc_maxima`, is byte-unchanged.
- **F2:** Added open `SpcResolutionExists` and `SpcResolutionUnique`.
  Valid finite catalog/database, natural arity and successful conflict-free
  argument closure are explicit existence premises; resolution is not assumed.
  Finite-subset construction is an inherited foundation obligation. Unique E,M
  includes no-match/ambiguity and is distinct from singleton root selection.
  Outcome, unique-selection and exact-candidate targets remain unchanged.
- **F3:** Retained the reduction/template relations and added their
  [typed-fact/evidence-adapter contract](elaboration.md#guard-evidence-contract).
  Every required radix/signed fact needs independent support at the exact
  site/context/assignment/stage, preserving full prerequisite origins and
  separately discharged `such`/constraints. Adapter soundness/completeness
  remains an explicit unproved future premise. T11/R15 cover permutations,
  fixed-template-O mismatch and separate-atom representation mismatch;
  T12/R16 lack +A with no independent derivation. Neither arbitrary-E
  invariance nor a new acceptance path is asserted.

Current inventory: **45 hand cases, 44 open expectations, 18 open theorem
targets**. All original 39 expectations and 16 targets are retained verbatim
apart from comments; exactly five expectations and two targets were added.
No existing rule relation changed; new mathematical definitions are fixture
helpers only (binary candidate, two guard orders, radix-only guard, schema
and pending graph). The only edits in `reductions.miz` and
`template_instances.miz` are contract comments; coercions are unchanged.

Actual round-1 checks (temporary tooling only, no repository infrastructure):

- `python3 /tmp/issue13_checks.py`: exit 0; **765** pinned Git blob matches,
  six-file import/name/delimiter checks, **816** call-arity checks and variable
  token coverage pass; exact authored and separate prefix copies prepared.
  These are text/integrity checks, not lexical scope or type checking.
- `python3 /tmp/issue13_round1_docs_checks.py`: exit 0; documentation
  **230** target/pinned-path/reference/fence checks and **45/44/18** inventories pass;
  missing-target and floating-pin negative controls reject. This reuses the
  original temporary checker with the new expected counts.
- `python3 /tmp/issue13_round1_delta_checks.py`: exit 0; unchanged rule
  relations and all old expectations/targets confirmed against the starting
  head; byte-identical authored copies and independently reconstructed prefix
  transformations checked across **48 formal files**; **nine** local heading links pass.
  This is a preservation/text check, not an independent mathematical audit.
- Reused `/tmp/issue-3-upstream-pin/target/debug/src05-syntax-probe` with
  the exact authored/prefix commands recorded below (same files/controls).
  Both exit 0 for their expected outcomes. No Cargo rebuild was performed.
  Edition 2026, direct-import lexical summaries, unchecked imports: authored
  sources still reject; all six separate prefix copies are clean (0/0).
- `git ls-remote origin refs/heads/issue-13-overload-coercion-templates-reductions`:
  initial sandbox DNS failure; scoped network escalation succeeds and confirms
  the remote still equals the starting head before commit/push.

| Input | Round-1 authored diagnostics / recovered | Prefix diagnostics / recovered |
| --- | --- | --- |
| specificity.miz | 26 / 25 | 0 / 0 |
| coercions.miz | 6 / 6 | 0 / 0 |
| template_instances.miz | 10 / 10 | 0 / 0 |
| reductions.miz | 40 / 38 | 0 / 0 |
| elaboration_lemmas.miz | 73 / 63 | 0 / 0 |
| elaboration_examples.miz | 70 / 90 | 0 / 0 |
| existing prefix control | 0 / 0 | not transformed |
| existing invalid predicate control | 2 / 2 | not transformed |
| existing invalid return control | 1 / 0 | not transformed |

Logs: `/tmp/issue-13-round1-authored-syntax.log` and
`/tmp/issue-13-round1-prefix-syntax.log`. `git diff --check` and
`git diff --cached --check` pass. No semantic tests, runtime, ATP, differential
comparison or mechanical theorem proofs were run. Syntax/dependency/type/
runtime/proof blockers and pending-versus-accepted boundaries remain unchanged.
The evidence adapter/completeness premise is also undischarged; there is no
concrete producer, canonicalizer or Tracer extension. Follow-ups to #23/#24
remain conditional on later SRC-05 support, with no new S0 gate or dispatch
dependency. **Drafted:** revised contracts and open targets/fixtures.
**Mechanically checked:** the named text/integrity and syntax observations
only. **Executed:** inspection/check/probe commands only. **Proved:** nothing.

## Original delivery record (historical, before owner revision)

The counts, commands and delivery authorization below describe the original
40-case / 39-expectation / 16-target implementation, not the current inventory.

2026-11-30, **SRC-05/v1**, branch
`issue-13-overload-coercion-templates-reductions`. Clean starting HEAD and
origin/main: **`d68fcc80f7d58e8539cc7e945c11d0be81fe1d7f`**, including merged
Issue #21 and its assignment-model audit repair. Read-only remote inspection
confirmed the same main and no existing topic branch. This is implementer
self-review, not independent audit, acceptance, execution of the semantics
or proof. The user authorized implementation and push, explicitly excluding
PR creation, owner/PR comments and merge. No sub-agent was used.

## Protocol, dependencies and independent authority

Ran `gh issue view 13 --repo aabaa/mizar-evo-formal` first: network connection
failed in the sandbox. Connected GitHub `fetch_issue` then read #13 in full;
`fetch_issue_comments` returned no comments. Read closed/completed dependencies
#11 and #12 in full through the connector. No issue/PR/comment write was made.

Read repo [AGENTS.md](../../AGENTS.md), [CONTRIBUTING.md](../../CONTRIBUTING.md),
README.md, docs/architecture.md and docs/roadmap.md, specification pin,
fragment inventory, prior source definitions/examples/reviews, FOL binding
and semantics. The repository self-review protocol is the independent-spec
review, small scope, exact commands/revisions, negative inputs, and separate
assurance status required by AGENTS.md and CONTRIBUTING.md; there is no
additional checklist. User instructions authorize this branch handoff, so
the generic PR workflow does not cause a PR to be created.

The language and parser pin remains
**`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. Read the retained pinned
Chapters 18/19, §17.6.4/17.9.4, §13.8.7 and their scope/encoding boundaries,
with the relevant SRC-03/SRC-04 and FOL-02/03 interfaces. Local archived
specification and dependency blobs were checked against the pinned Git tree.
No production resolution/rewrite verdict was consulted to set an expected
answer. No upstream files were modified and no new syntax was proposed.

## Acceptance-criteria review

| Criterion / family | Independent self-review finding |
| --- | --- |
| Separate scope/status | [elaboration.md](elaboration.md) records each family's drafted, mechanically checked, executed and proved dimensions separately. All mathematical claims remain drafts; six authored sources reject. |
| Overload specificity/ambiguity | `specificity.miz` uses both conditional-cluster closures, the SRC-03 object/set radix relation and componentwise comparison. Exact candidate/viable/maximal sets retain equivalent and incomparable alternatives. Same-argument ordinary declarations conflict before selection. Return types and declaration order never choose a winner. |
| Negative lookup/candidate validation | O09 refuses an omitted alternative from the declared complete prefix; `SpcNoLostCandidate` states exact-input coverage. Authenticating the prefix against all source declarations remains external, explicitly stronger than table shape. Conflicting arguments fail closure rather than becoming a successful no-match. |
| Legal coercion | `coercions.miz` separates abstract comparison from actual term classification. Implicit widening and same-radix `qua` preserve the term; the selected target dispatch type replaces the stronger source view. Narrowing, `reconsider` and structure/reduct paths are excluded. |
| Capture-safe templates | `template_instances.miz` covers explicit value parameters only, with exact graph domain, fixed types, simultaneous substitution and binder shifting. Every guard and constraint survives in pending O. Symbolic body/receipt and use evidence remain separate; no axiom is released from formation. Type/pred/func parameters and inference are unsupported, not approximated. |
| Guarded reductions/order | `reductions.miz` covers zero/one-variable unary patterns with exact FV, nonduplication by shape and strict node-count decrease. Complete applicability precedes pattern maxima, corresponding guard maxima, least FQN and innermost traversal. `such` evidence is mandatory for applicability but excluded from priority. |
| Source/stage/receipt gates | Catalog completeness, earlier visibility and checked declarations; schema symbolic validity/inhabitation; and reduction typing/definedness/reducibility/site evidence are explicit external authentication conditions. Pending goals do not activate themselves. No existing S0, host, Tracer or Checker behavior changes. |
| Representative ambiguous/invalid cases | [40 hand cases](elaboration-fixtures.md), 39 open expectations include equivalent roots, return-only conflicts, lost alternatives, contradictory closures, mixed argument positions, narrowing, capture, missing/duplicate actuals, escaped IDs, missing guards/receipts, same-size/increasing/fresh-RHS reductions, priority and complete strategy traces. All semantic expectations remain unexecuted. |
| Open correctness statements | 16 targets separate preorder/guard consequence, complete unique resolution, coercion, template instance validity and reduction rank/determinism/termination/meaning. Model-validity and semantic-evidence hypotheses are explicit; neither an ATP result nor differential agreement supplies them. |

The four definition files are deliberately independent review units on the
one authorized branch, with shared expectation/target files and documentation.
They do not introduce process infrastructure. Extension to general source
syntax/Tracer behavior is not hidden in this formal milestone. Issue #13
remains open; neither this draft handoff nor the owner's later audit is
preempted by a claimed mechanical verification result.

Self-review strengthened the viable-input boundary to require conflict-free
argument closure, rather than presenting contradictory types as no-match.
It also checked the unary-pattern restriction against the selection rule:
patterns matching one unary-chain redex are comparable by prefix subsumption,
so pattern maxima are equivalent before the unique variable-guard comparison.
The R12 trace checks innermost traversal separately from same-redex priority;
it does not confuse deterministic strategy normality with confluence.
Boundary coverage also checks zero-variable ground normalization (R14),
category/name/arity lookup exclusion (O12) and surplus template actuals (T10).

## Actual commands/results

All temporary inspection/localization tooling lives under `/tmp`. It is not
a semantic implementation, runtime or repository test framework.

- `git status --short`, `git branch --show-current`,
  `git rev-parse HEAD origin/main`: clean requested branch/base as above.
  `git ls-remote origin refs/heads/main
  refs/heads/issue-13-overload-coercion-templates-reductions` (scoped read
  escalation) confirmed matching main and absent topic remote.
- `python3 /tmp/issue13_checks.py`: exit 0, **765 pinned Git blob matches**;
  six new files pass import-closure, earlier-only names, unique new labels,
  balanced delimiters, **675 call-arity checks** and variable-token coverage.
  Authored temporary copies are byte-identical; prefix copies are separate.
  The temporary launcher lock's package identities/checksums and dependency
  names match the pinned lock, apart from the new probe package identity.
  These are text/integrity checks, not lexical scope/type/semantic checking.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
  --locked --manifest-path /tmp/issue-13-probe/Cargo.toml`: exit 0,
  compiles the temporary `src05-syntax-probe` launcher using unchanged
  `tests/capabilities/parse.rs` against pinned frontend/lexer/session crates.
  Cached upstream dependencies were reused; no new upstream compiler is
  claimed.
- Authored and prefix syntax commands below both exit 0 for their **stated
  expected outcomes**. Authored rejection is not success of the mathematics.
  All prefix files have zero diagnostics/recovered nodes with unchecked
  imports. Edition is 2026, direct-import lexical summaries only; canonical
  core/dependency checking, typing and proofs are not configured by this probe.

```sh
/tmp/issue-3-upstream-pin/target/debug/src05-syntax-probe /tmp/issue-13-input \
  reject formal/source/specificity.miz \
  reject formal/source/coercions.miz \
  reject formal/source/template_instances.miz \
  reject formal/source/reductions.miz \
  reject formal/source/elaboration_lemmas.miz \
  reject formal/source/elaboration_examples.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  reject tests/capabilities/invalid_return.miz
```

The prefix command uses `/tmp/issue-13-prefix`, replaces the six `reject`
arguments with `clean`, and omits the controls. Logs:
`/tmp/issue-13-authored-syntax.log`, `/tmp/issue-13-prefix-syntax.log`.
The localizer replaces ordinary predicate applications only in temporary
copies with the old prefix term-list form, preserving definition heads.

| Input | Authored diagnostics / recovered | Prefix diagnostics / recovered |
| --- | --- | --- |
| specificity.miz | 26 / 25 | 0 / 0 |
| coercions.miz | 6 / 6 | 0 / 0 |
| template_instances.miz | 10 / 10 | 0 / 0 |
| reductions.miz | 40 / 38 | 0 / 0 |
| elaboration_lemmas.miz | 62 / 54 | 0 / 0 |
| elaboration_examples.miz | 63 / 80 | 0 / 0 |
| existing prefix control | 0 / 0 | not transformed |
| existing invalid predicate control | 2 / 2 | not transformed |
| existing invalid return control | 1 / 0 | not transformed |

`python3 /tmp/issue13_docs_checks.py` passes **226** documentation target/path/
reference/fence checks, all 40 unique fixture IDs and 39/16
expectation/target inventories; missing-target and floating-pin negative
controls reject. A separate local-heading check passes all six referenced
anchors in changed documents. `git diff --check` and `git diff --cached --check` pass.
No semantic corpus, differential comparison, ATP, MVM or proof checker was run.
There is no executed semantic-test pass count.

## Blockers and obligations retained for independent audit

- **L2 unchanged:** the existing predicate-prefix/invalid-parenthesized-call
  controls reproduce the pin boundary. The separately owner-approved
  PRED-ARG-PARENS direction remains pending; this branch implements no syntax
  extension. Temporary localization does not make authored files accepted.
- Canonical library/core/dependency checking, executable predicate bindings,
  runtime/codec, and actual source/receipt/evidence authentication remain
  unavailable/unconfigured as in the preceding source reviews. Mathematical
  drafts do not depend on a fabricated runtime success.
- Prove the 16 targets plus inherited finite-graph/constructor existence,
  FOL substitution/semantics and SRC-03 closure lemmas. In particular prove
  closure inclusion yields semantic guard implication, exact-input maximal
  completeness, template substitution/typed-value correspondence, unary size
  decrease under all substitutions, innermost rank decrease, total finite
  deterministic selection and equality preservation under true guards.
- Authenticate source declarations/complete alternatives, context/binder
  identities, declaration-time type/definedness/inhabitation gates, earlier
  active registrations and schema/reduction receipts, exact prerequisites
  and view-specific evidence before integration. Membership in J/E or a
  finite table is not an evidence producer or a staged-origin derivation.
- The excluded structures/redefinitions/type-schema templates/general
  patterns remain unsupported. Broader rules require their own reviewed
  specification scope, examples and proofs, not reuse of identity coercions
  or implicit first-candidate defaults.
- Complete P/R comparison, justified background/alignment, P-to-R sufficiency,
  production validity, reference soundness and source fidelity remain
  independent. Unknown, timeout, unsupported, agreement and ATP results alone
  establish none of them. No pin, production processor or host changed.

**Drafted:** four scoped rule families, 40 cases, 39 expectations and 16 open
targets. **Mechanically checked:** only the recorded integrity/whitespace and
syntax observations; all authored sources reject, all separate prefix copies
are syntax-clean with unchecked imports. **Executed:** those read/build/probe
and integrity commands only; no semantic execution. **Proved:** nothing.
Independent audit follows the pushed branch. No PR, owner comment, merge or
issue closure is performed.
