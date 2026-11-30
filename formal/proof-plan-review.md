# Issue #37 self-review and audit handoff

Implementer self-review, 2026-12-01. Fragment **ASSURE-05/v1**, branch
`issue-37-proof-plan`, baseline `3acc2c5348dce47afe742d61682dc1a2a3c82fbb`
(HEAD and origin/main at start). Specification/tool pin remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`; no upstream source or other
worktree changed. This is an implementer review for the independent audit,
not an independent review or a proof receipt. Push is authorized; PR creation,
owner comments and merge are excluded.

## Governing protocol and acceptance review

Read Issue #37 in full and both comments, including 7283179783; read closed
dependency bodies #3/#4/#5/#6/#8/#9/#11, and #38/#39/#40/#24 interfaces.
Read AGENTS.md, README.md, architecture, roadmap, CONTRIBUTING.md, pin and
capability findings, all existing correctness statements and the relevant
independent definitions, fixture boundaries and corrected #25 contracts.
No additional repository self-review checklist was identified. Apply the
AGENTS/CONTRIBUTING protocol: independent-spec review, small bounded changes,
explicit status/revisions/commands, negative controls and blockers. The pinned
specification, rather than production behavior, governs review. Relevant
chapter authorities are linked in the [plan](proof-plan.md); local archive
identity checks below bind them to the pin.

| Acceptance item / registered follow-up | Review outcome |
| --- | --- |
| Theorem-level dependency map and sketches | [One inventory](proof-plan-inventory.md) accounts for all 146 existing correctness targets, 542 open example statements and 28 new helpers. Every correctness row has explicit prerequisites and an informal argument. Examples remain in their original files. |
| First proof slice | #39 finite graph/sequence/set/ordinal lemmas, then #40 registration termination/leastness/uniqueness and conditional soundness; no new dispatch dependency or wait for runtime. |
| Currently stable statement gaps | 16 foundational, seven source/closure/reduct and five encoding open helpers. No definitions, axioms or proof bodies added; new helper modules import definitions only. |
| Hypothesis correction | `DefOldFormulaPreserved` additionally requires formation in N. Exact empty-predicate/changed-arity counterexample is documented; genuine stage embedding supplies the intended prerequisite. No semantic definition or #24-owned file changed. |
| SRC-04 and SRC-06 | All 15 and 19 targets reused; full declaration-time support helper already exists and is not cloned. Old-signature goal truth, result typing, exact inhabitation, receipts, reducts, finite staged induction and #20 successful expansion fixtures remain explicit. Conditional guard/unfolding relations remain unsupported under the explicit D2 contract. |
| TR-03 | Actual helper/finite-predicate and saturation contracts are mapped to foundations/#40/#24. Finite annotated support universe, all alternatives, exact row transitivity and full-context seed-specific eligibility retained. Caller completion flags confer no proof. |
| SRC-07 and ASSURE-01 | Eleven targets plus AC/AS, four draft bodies and four STG1 targets retained. All 37 case groups/A37, genuine Nat/all-choice/progress, exact boundary domains and assertion-erasure/source authentication preserved. Four alg_total conjuncts planned directly; no new choice axiom or claim of choice elimination. |
| Comment 7283179783 | All nine FOL-04 plus six ASSURE-03 targets and corrected eight Algorithm contracts inventoried. Exact occurrence/postorder/ID/clause structure, same-model/assignment valuation, exclusion/root truth, countermodel-to-C0/RUP composition and modular prefix/high-water/subtree invariants planned separately. |
| Representation handoff | [Concrete before/after candidates](proof-plan-representations.md), bidirectional correspondence and dependency impact for #38; prefer genuine pinned MML, retain stable encodings now. No wholesale refactor or unchecked record/set embedding. |
| Missing interfaces/capabilities | Exact blockers for model-prefix, conditional definitions, annotation calculus, source composition and recursive subtree/work-state relation; L2/O2/L3/L4, callable decisions and runtime/codec/authentication remain distinct. None is invented as an axiom. |

## Actual commands and results

These are integrity and syntax checks, not mathematical proof checks.
Temporary scripts, exact-byte copies, separate prefix variants and logs are
under `/tmp`; no validation infrastructure is added to the repository.

- Initial sandboxed `gh issue view 37 --repo aabaa/mizar-evo-formal
  --comments` could not connect. Connected GitHub `fetch_issue` and
  `fetch_issue_comments` read the full body and both comments; the gh command
  subsequently succeeded with scoped network access. Dependencies and
  coordination issue bodies were read through the connected GitHub tools.
- `git rev-parse HEAD origin/main`, `git status --short` and
  `git branch --show-current` established the clean requested baseline/branch.
  `git ls-remote origin refs/heads/main refs/heads/issue-37-proof-plan`
  confirmed main still at the baseline and the remote topic branch absent.
- `python3 /tmp/issue37_inventory.py` initially caught an arithmetic count
  error (642 vs the actual 542 examples); corrected before delivery. It
  constructs the static inventory from exact names and manually assigned
  proof dependencies, checking all 146 pre-existing correctness targets.
  The final inventory also includes the subsequently added TR-03 contract
  table; it is validated by the following checker.
- `python3 /tmp/issue37_checks.py`: passes. Checks 765 available pinned
  crate/spec/manifest/lock blobs against Git blob IDs, and the launcher's
  dependency identities/checksums against the pinned lock. Confirms exactly
  ten changed/new files; only the intended N-formation premise changes
  existing formal code; 28 new open statements, no new bodies/definitions;
  146+28 correctness/helper targets, all 542 unchanged example items and
  four unchanged draft bodies. Four changed Mizar files pass direct symbol
  import/name, delimiter and 174 call-arity checks. All 25 TR-03 routines
  are covered; the eight evidence routines match their corrected owning
  interfaces. Six Markdown files pass 198 local/upstream target, pin,
  reference-label, fence and whitespace checks. Missing-file, floating-pin,
  removed/duplicate-target and removed-hypothesis integrity mutations reject.
  These are textual integrity controls, not countermodel evaluation or proofs.
- Initial `cargo build --offline --manifest-path
  /tmp/issue37-probe/Cargo.toml` succeeded but generated a lock with four
  registry versions differing from the pin; the identity check rejected it.
  Restored the existing pinned dependency lock with only the new launcher
  package identity, then ran `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target
  cargo build --offline --locked --manifest-path
  /tmp/issue37-probe/Cargo.toml`: exit 0. All syntax results below use this
  corrected locked build and this worktree's unchanged
  `tests/capabilities/parse.rs`, not the initial build.

```sh
/tmp/issue-3-upstream-pin/target/debug/assure05-syntax-probe /tmp/issue37-input \
  reject formal/foundation/collection_lemmas.miz \
  reject formal/source/proof_plan_lemmas.miz \
  reject formal/fol/encoding_lemmas.miz \
  reject formal/source/definition_lemmas.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  reject tests/capabilities/invalid_return.miz

/tmp/issue-3-upstream-pin/target/debug/assure05-syntax-probe /tmp/issue37-prefix \
  clean formal/foundation/collection_lemmas.miz \
  clean formal/source/proof_plan_lemmas.miz \
  clean formal/fol/encoding_lemmas.miz \
  clean formal/source/definition_lemmas.miz
```

Both commands exit 0 for their **stated rejection/clean expectations**.
Logs: `/tmp/issue37-authored-syntax.log`, `/tmp/issue37-prefix-syntax.log`.

| Changed file | Authored diagnostics / recovered | Separate prefix diagnostics / recovered |
| --- | --- | --- |
| foundation/collection_lemmas.miz | 66 / 57 | 0 / 0 |
| source/proof_plan_lemmas.miz | 23 / 21 | 0 / 0 |
| fol/encoding_lemmas.miz | 19 / 18 | 0 / 0 |
| source/definition_lemmas.miz | 61 / 56 | 0 / 0 |

Existing prefix control is 0/0; invalid predicate call 2/2 and missing
return-semicolon 1/0 reject. Exact authored copies are byte-identical;
separate prefix conversion changes predicate calls for syntax localization
only. The launcher supplies direct-import lexical summaries with unchecked
imports, no canonical core artifacts or dependency/type/proof checking.
Consequently no authored statement or existing proof body gained acceptance.

`git diff --check` and `git diff --cached --check` pass. Linked-worktree
staging requires scoped access to its Git index outside this writable root;
that authorized metadata operation succeeded. No semantic runner, upstream proof checker, exporter,
MVM, evidence checker or ATP is invoked. No external HTTP link crawl is
claimed; pinned link paths are checked against the archived tree.

## Open obligations and assurance status

All 174 correctness/helper targets remain open. Four pre-existing draft bodies
are unchanged and unaccepted. The 542 example theorem statements, hand cases
and drafted test Algorithms provide no proof credit. The strengthened reduct
statement still needs a mutual semantic induction proof and new-formation
derivation in callers. All existing formal definitions, Tracer/Checker bodies,
tests, staged support/coverage rules and issue-dispatch dependencies are
unchanged. No infrastructure, external message, task issue, PR, merge or audit
receipt is created by this work.

**Mathematical statements:** inventoried, with 28 new open helpers and one
strengthened existing statement. **Informal proof sketches:** written in the
plan/map/evidence handoff. **Authored proofs:** no new bodies; the four existing
drafts are unchanged. **Mechanically checked proofs:** none. **Executed:** only
the inspection/integrity/build/syntax commands recorded here; no semantic
Tracer, Translation Checker, evidence checker, ATP, MVM or production export.

Actual proofs remain #39/#40/#23/#24/#25 work under their existing criteria.
Statement authoring still hits L2 before dependency/type/proof checking; core
and library bindings and faithful structure/set representation remain unresolved.
Runtime/codec/export and authentic source/static/request/result association
remain required where the corresponding execution or end-to-end claim uses
them. This planning milestone supplies no foundation consistency, source
fidelity, production Kernel correctness or original-theorem guarantee.
Independent audit of the pushed head and later owner review remain separate.
