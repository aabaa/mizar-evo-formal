# Issue #7 self-review and audit handoff

Implementer self-review, 2026-11-30, for **FOL-04/v1 / INIT-02/v1 F0** on
`issue-7-fol-checking-rules`. Base is
`fc98bc5e611a1bc0fa4e66a858e62237f5b008b9`, equal to origin/main and remote
main at inspection, including merged #19 and #20. The worktree started clean;
the remote topic branch was absent. #5 and #6 were read in full and are closed.

Language/specification/parser pin is unchanged:
**22d63fd0673b9b00e589ef4c363f67ca350277ec**. Read the pinned Chapter 14,
Chapter 16 §§16.1/16.4/16.5 and Chapter 21 §§21.7.1/21.7.5, plus independent
FOL-01/02/03 and TR-05/TEST-01 contracts. The owner's SAT direction is separately
pinned [PERF-D07 at f1aaa67e41e720f82bd3c0f74f05e32be1cba87c][perf],
not a language/tool repin or evidence of implementation. LRAT terminology and
format were cross-checked with the [original paper, §§2–4][lrat]; this issue
selects a strict RUP subset and states its additional restrictions explicitly.
No production verdict or solver result supplies an expected outcome.

## Protocol and findings

Read [AGENTS.md](../../AGENTS.md), [README.md](../../README.md),
[architecture](../../docs/architecture.md), [roadmap](../../docs/roadmap.md)
and [CONTRIBUTING.md](../../CONTRIBUTING.md) before implementation.
The repository protocol is independent-specification review, actual
commands/results, fragment/revisions, changed definitions and explicit
obligations/blockers. No additional self-review checklist is present.
This is the implementer's self-review, **not the subsequent independent
audit, a proof or an acceptance receipt**. The user authorized commit/push;
PR creation, owner comments and merge are excluded. No upstream file, issue,
frozen corpus, host, Tracer or production checker was modified.

| Scope / acceptance question | Review finding |
| --- | --- |
| Small candidate FOL calculus | `evidence.miz` adds 24 rule tags and exact finite judgment/witness sequences. Reviewed each alternative against the independent rule table in `evidence.md`, including all Boolean connectives, discharge, classical refutation, quantifiers and equality. Parent indices are explicit and earlier; every row, context and final goal checks. No search implementation. |
| Explicit premises and substitution | Every row carries a finite well-formed A. Weak has the correct subset direction; discharge checks exact union. Subst takes the exact simultaneous image of **all premises and goal**, not local goal-only instantiation. EqReplace uses capture-avoiding single-ID substitutions on its declared template. |
| Quantifier context | AllI freshness includes original body and undischarged premises; ExE also checks the conclusion. Opening uses FOL-02 depth/lifting. G is fixed and includes any reserved eigen IDs; no hidden source-context mutation. An insufficient ID supply makes a proof unavailable, not unsound. |
| Evidence alternatives | Direct replay, FOL refutation, instance-plus-SAT refutation and general clausification/log reconstruction are compared explicitly. The last is unsupported, with model-extension/Skolem obligations retained. No widening for all production certificate formats. |
| Ordered-hint RUP | `rup.miz` adds literal/variable/clause/map, initial numbering, residual, ordered propagation, high-water state, add/delete, complete refutation and Boolean model relations. V is fixed; initial IDs are exactly 1..m. Every hint must be active and unit in order, with final conflict. No RAT, fresh SAT variables, implicit search or satisfied-hint skipping. |
| Deletions and empty success | Deletion removes exactly active IDs without reducing high, never enables ID reuse and preserves only the forward model invariant. The final step adds empty after successful propagation; all earlier steps, states and the complete suffix must check. Initial empty still needs its conflict hint. |
| Exact bytes/profile | `sat-evidence.md` specifies a bounded future ASCII CNF/RUP profile, including labels, token/zero/ID semantics and complete consumption. Its decoder is **not implemented**. Set graphs cannot detect duplicate serialized keys; future decoding must. Machine bounds/timeout/resource failures never succeed. |
| FOL composition | Separate exact origins/polarity, replay-derived instances, equality schemas, bijective atom/fresh auxiliary maps, independently checked deterministic truth-table encoding and RUP replay. Checked UNSAT alone concerns C0. The required countermodel-to-CNF-model direction is explicit. Arbitrary preprocessing, existential/Skolem expansion and SMT/theory rules remain unsupported. |
| Malformed / wrong context | 52 hand-reasoned case groups: F01–F23, R01–R17, C01–C12. Includes complete replay, state/propagation and encoding examples, wrong premises/assignments/eigenvariables, malformed maps, hint order, deleted/recycled IDs, wrong CNF/polarity/target and immutable invocation mismatch. All are drafted expectations, never counted as executed semantic tests. |
| Three layers / #19 binding | L results neither authenticate A nor establish I. Bridge-attempt failure gives no bridge credit, while another checked structural rule may validate the complete admitted request. Bridge success cannot repair missing origins/coverage. Whole request/evidence/return bytes/invoking revision/runtime/codec association is mandatory. No #19 dependency or bridge integration was added. |
| Soundness statement | Nine `open theorem` targets: replay, classical refutation, sequent substitution, universal/existential eigenvariables, equality replacement, ordered RUP, transition model preservation and exact-initial-CNF refutation. FOL encoding/composition and checker refinement are explicit additional prose targets, not truth flags or assumed receipts. None is proved. |

Self-review tightened background admission: every background formula used in
the finite SAT route must already be in A or have a checked derivation from A;
metadata alone cannot enlarge the logical premises. It also fixed the original
atom ID range and truth-table coordinate order, so the initial CNF sequence and
its clause IDs are determined by the frozen input/encoding. The final review
also fixed the refutation-replay endpoint and complete SAT payload layout,
and explicitly preserved source-origin multiplicity outside logical set
contexts. These were draft
contract clarifications, not reproduced checker defects. No new upstream
language ambiguity or processor defect was established.

## Actual checks

Commands executed in this worktree, with temporary review/probe inputs only
under `/tmp`:

- `gh issue view 7 --repo aabaa/mizar-evo-formal` initially failed to connect
  inside the sandbox. A scoped network escalation succeeded and read #7 in
  full, including its owner SAT direction and independence requirements.
  `gh issue view 5` and `gh issue view 6` read both dependency bodies and their
  closed state. `gh api ...PERF-D07.md?ref=f1aaa67... --jq .content | base64 -d`
  read the separate pinned decision. No external message was sent.
- `git rev-parse HEAD origin/main` returned the base above for both.
  `git ls-remote origin refs/heads/main refs/heads/issue-7-fol-checking-rules`
  returned that main and no topic ref before editing.
- `python3 /tmp/issue7_checks.py`: passed **765** pinned Git blob matches for
  archived specification/crates/manifest/lock inputs, earlier-only named
  references, unique labels, balanced delimiters and byte-identical syntax
  input preparation. There are **172** named definitions over the inspected
  dependency closure, **52 new definitions** and **nine open targets**.
  The first invocation hit a removed prior-worktree path in a probe-source
  comparison; corrected it to the retained byte-identical `/tmp/issue-6-input`
  snapshot and reran successfully. No formal input was changed to hide it.
- Built the unchanged `tests/capabilities/parse.rs` against pinned external
  path dependencies with an isolated `/tmp/issue-7-probe/Cargo.toml` and the
  existing dependency lock, changing only launcher package/path identity.
  `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
  --locked --manifest-path /tmp/issue-7-probe/Cargo.toml`: exit 0. The temporary
  lock's dependency versions, sources, checksums and dependency-name inclusion
  match upstream; only `fol04-syntax-probe 0.0.0` is new. Unused/dev dependency
  packages are omitted. No repository build infrastructure was added.
- `python3 /tmp/issue7_text_checks.py`: passed **940** call arity checks over
  the 172 definitions, earlier-only dependencies, unique labels and new-file
  variable-token coverage. Self-reference, unknown-name, duplicate and
  wrong-arity text mutations were rejected. These are text checks, not a
  parser, scope/type checker, evidence evaluator or proof.

The exact-authored syntax command (exit 0 for expected **rejections**, log
`/tmp/issue-7-authored-syntax.log`) was:

```sh
/tmp/issue-3-upstream-pin/target/debug/fol04-syntax-probe /tmp/issue-7-input \
  reject formal/fol/evidence.miz \
  reject formal/fol/rup.miz \
  reject formal/fol/evidence_lemmas.miz \
  reject tests/capabilities/invalid_return.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  clean tests/capabilities/predicate_prefix.miz
```

| Exact input | AST | Diagnostics | Recovered | Observation |
| --- | --- | --- | --- | --- |
| evidence.miz | present | 18 | 17 | Rejected |
| rup.miz | present | 30 | 30 | Rejected |
| evidence_lemmas.miz | present | 27 | 27 | Rejected |
| invalid_return.miz | present | 1 | 0 | Rejected control |
| invalid_predicate_call.miz | present | 2 | 2 | Rejected pending-extension control |
| predicate_prefix.miz | present | 0 | 0 | Clean syntax control |

For localization only, the temporary text utility converted ordinary predicate
applications in **copies** to the pin's old prefix term-list form, preserving
definition heads. The following exited 0, with **zero diagnostics and zero
recovered nodes in each file** (`/tmp/issue-7-prefix-syntax.log`):

```sh
/tmp/issue-3-upstream-pin/target/debug/fol04-syntax-probe /tmp/issue-7-prefix \
  clean formal/fol/evidence.miz \
  clean formal/fol/rup.miz \
  clean formal/fol/evidence_lemmas.miz
```

These variants are not committed or a proposed grammar rewrite. The launcher
supplies lexical summaries from direct imports only, edition 2026, with no
canonical core/library closure or type/proof checking. All three exact authored
files remain rejected. Clean temporary syntax establishes none of the pending
extension, executable semantics, mathematical soundness or source correctness.

`PYTHONDONTWRITEBYTECODE=1 python3 tests/corpus/run.py --report
/tmp/issue-7-corpus.json`: exit 0, **103 tests, seven passed, 96 skipped**.
No real Host01 launcher/hash was configured for that runner, so syntax tests
were skipped along with semantic/production comparisons. The seven available
transport checks executed. The new evidence cases were **not executed** or
added to its counts. The original frozen corpus/manifest/layer files are
unchanged; no differential-agreement or coverage claim is made.

`python3 /tmp/issue7_docs_checks.py` passed **160** documentation
link/anchor/reference/pinned-path/fence checks, missing-target/floating-revision
negative controls, the 52-case ID inventory and final authored/probe input
byte identity. Its first draft mistook an inline token regex for a Markdown
reference; excluding code spans/fences corrected that review-tool false
positive. `git diff --check` and staged whitespace checks complete the handoff.
These integrity checks are not formal verification. The final commit/push is
limited to the authorized topic branch.
Staging initially failed because the linked worktree's Git index is outside
the writable root; scoped Git escalation then succeeded. This changes no
research or upstream boundary.

## Unresolved obligations and owner handoff

- **L2, unchanged:** `invalid_predicate_call.miz` is the existing minimal
  reproducer for ordinary parenthesized predicates at the language/tool pin;
  prefix control is clean. The separately owner-approved
  [PRED-ARG-PARENS direction][parens] remains pending. Select/review an upstream
  grammar/tool update before claiming authored acceptance. No upstream change
  or repin is made here.
- **O2/L3/L4, unchanged:** canonical core/set artifacts, library bindings and
  whole-file dependency/type/proof checking remain unavailable/unconfigured.
  See [FOL-03's owner findings](semantics-review.md#owner-findings-and-unresolved-obligations).
  No unrun checker/runtime result is labeled a new upstream defect.
- **Mathematics:** prove FOL-01 coding/formation, FOL-02 finite/FV/freshness,
  shifting/opening and simultaneous substitution, FOL-03 total truth/evaluation,
  pullback, assignment variation/context invariance and identity equality.
  Then prove replay induction, equality replacement/schema validity, ordered
  propagation, exact state transitions, initial-map uniqueness and refutation
  soundness. Separately prove model-to-instance-to-propositional-to-CNF
  preservation, including exact atom/auxiliary maps. All nine Mizar targets
  and every hand expectation remain open.
- **#25 / owner aabaa:** independent Algorithm implementation, lossless decoder,
  resource-safe IDs/arithmetic, complete stream consumption, executable
  library/core bindings, runtime and refinement are deferred by #7's scope.
  No availability of suitable production SAT proofs/conversion is assumed.
  Proof search, ATP reconstruction, SAT solving and conversion stay outside
  the trusted checker. Do not add full RAT without a separately reviewed need.
- **#19/#24/#26:** no bridge integration is supplied. Future evidence consumption
  retains exact immutable full-request/payload/result/invocation association,
  admissible stage-local context and every-row coverage. An independent sound
  checker does not by itself verify production, source fidelity, translation
  sufficiency, the original theorem or a whole-checker outcome.

## Assurance dimensions

- **Drafted:** FOL replay/RUP relations, evidence and bounded byte contracts,
  SAT composition/alternatives, 52 hand case groups, nine open Mizar theorem
  targets and additional prose composition/refinement targets.
- **Mechanically checked:** only recorded blob, text, documentation, whitespace
  and syntax-probe checks. **All three authored Mizar files rejected; none
  accepted, type checked or proof checked.** Prefix copies are syntax-clean
  with unchecked imports.
- **Executed:** inspection/build/integrity/probe commands and seven existing
  transport tests. No evidence rule, mathematical example, encoder, SAT/ATP,
  semantic Algorithm, Tracer or Translation Checker execution.
- **Proved:** nothing. Informal induction/encoding arguments and independently
  reasoned expectations are not mechanically checked proofs.

[perf]: https://github.com/aabaa/mizar-evo/blob/f1aaa67e41e720f82bd3c0f74f05e32be1cba87c/doc/design/task_contracts/en/PERF-D07.md
[lrat]: https://www.cs.utexas.edu/~marijn/publications/lrat.pdf
[parens]: https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md
