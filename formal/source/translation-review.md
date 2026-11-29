# Issue #14 self-review and independent audit handoff

Scope: **SRC-06/v1**, independent S0 source-to-FOL translation and theorem obligations, plus the separate conditional reference interfaces for the reviewed SRC-03/SRC-04 resolved fragments. Issue [#14](https://github.com/aabaa/mizar-evo-formal/issues/14); branch `issue-14-source-fol-translation`. Base and observed remote main: **`c6b829ada67cecb636efb9d4e824619ff38f3c35`**, including merged Issue #12. Specification/syntax tool: **`22d63fd0673b9b00e589ef4c363f67ca350277ec`**, unchanged. D2 owner decision is separately cited at `589d2b234e858744c419ffa152bf45c3a57c0aa9`; it is not a specification repin. No upstream edits, new source syntax, host semantics, executable Tracer or new infrastructure.

## Protocol and specification review

Attempted `gh issue view 14 --repo aabaa/mizar-evo-formal` first. The sandbox had no GitHub network connection; a scoped retry returned HTTP 504. The connected GitHub read tools then supplied the complete issue, including the PR #35 translation-validation boundary, PR #36 conditional-reference follow-up and PR #41 D2 owner decision. There are no Issue #14 comments. Read the complete bodies/states and owner completion comments of #5/#6/#8/#9/#11/#12: all CLOSED, with independently audited draft interfaces merged in PRs #31/#32/#33/#34/#36/#41. Their unproved targets and tool blockers remain in force; closure does not mean mechanically proved.

Read AGENTS.md, README.md, docs/architecture.md, docs/roadmap.md and CONTRIBUTING.md before editing, followed by the pin/fragment/parser records and the existing FOL, source, registration/definition and Tracer interfaces. [AGENTS.md](../../AGENTS.md) and [CONTRIBUTING.md](../../CONTRIBUTING.md) supply the self-review protocol: compare against independent specification authority, state fragment/revisions, actual commands/results, unresolved obligations and blockers. This report applies that protocol. It is **not an independent audit, approval receipt or theorem acceptance**. No task was delegated to another agent.

Reviewed the pinned English Chapters 3/4/7/9/10/13–17 and their existing draft correspondence; controlling clauses are cited in [translation.md](translation.md#authority-and-fragment). Read the complete owner D2 task contract via the connected GitHub tool. Local specification/crate inputs were checked against the pinned recursive Git tree before using the external syntax probe. Production elaboration, solver success and differential agreement were not semantic authorities.

| Acceptance/scope item | Self-review evidence and limits |
| --- | --- |
| Typed terms/formulas | `translation.miz`: exact resolved occurrence IDs, explicit object guard, all S0 constructors, capture-avoiding closing and right-folded single-variable segments. Required guards are not proof receipts. Source typing outside S0 remains unsupported. |
| Independent meaning | `meaning.miz`: source-value/truth tables, direct domain equality and source-assignment quantifiers, without translated FOL or production output. Meaning preservation/existence targets are open. |
| Declarative proof/context | `proof_obligations.miz`: narrow leading universal/implication, conjunction-left/whole-goal skeleton; exact earlier-local citations and type context; omitted `by` adds no proposition facts. Separate done marker prevents empty proofs from silently discharging FOL true. |
| Complete obligations | Every assertion/`thus`, even unused assertions, remains in the exact row/key graph. Omitted item justification produces a target obligation. Whole sequents are closed under one assignment, retaining guards, support IDs and original spans. |
| Conditional registration/typing | Separate use constructors retain exact SRC-03 goal and all transitive/guard-fact support; full inhabitation keys and strict visibility/order. Existing accepted activation/closure is unchanged. Conditional fact derivability alone is not a completed conflict-free typing closure. |
| Conditional definitions/claims | All SRC-04 goals, static `equals` result typing, parameter/return/mode inhabitation and external source-static gates. Fresh old-signature checks precede model-extension edges. A theorem claim links its entire bundle. No pending axiom or claim enters unconditional B, accepted environments or exports. |
| Admissible premises | The staged finite origin rule specifies the only permitted origins. Generic carriers do not authenticate arbitrary `A`; an untracked false premise is explicitly refused by the full judgment. Authenticated source/static integration and the executable origin derivation remain #16/#17 work. |
| Sufficiency and comparison | 14 Mizar-evo open targets include meaning preservation, local closure, S0 obligation/source sufficiency, dependency soundness, conditional introduction/expansion and P-to-R composition. The full staged sufficiency target and induction plan are stated separately in the contract; its stronger Mizar-evo carrier/proof is deferred to #17/#23. Complete R plus justified interpretation/background/context/extension alignment is required. |
| Examples and invalid inputs | 38 open mathematical expectations, including a canonical five-node theorem-to-bundle case; full parser-free Id/falsum/conditional-chain traces and mutation outcomes in `translation-fixtures.md`. None evaluated/proved. Invalid dependency, coverage, guard, closure, receipt and comparison cases are retained. |
| Owner findings | S1 source/static/staged integration, S2 unchanged syntax/runtime limits and S3 strategy coverage routed to aabaa through this audit handoff. D2 explicitly owner-decided with residual fallback/overlap discipline, unsupported conditional definitions and unchanged pin. Earlier SRC-04 D2 wording updated; historical review left intact. |

Self-review corrections: replaced reserved module name `conditional` and variable `proof`/`mode` with `conditional_obligations`, `block_node` and `mode_keys`; added direct lexical imports needed by the existing bounded syntax launcher. These were authoring/probe-input errors, not upstream defect claims. Used a separate done marker instead of FOL true, added its empty-proof negative, and required a finite graph in `tr_valid_bundle`. Complete claim use was strengthened to link the entire earlier theorem bundle instead of accepting a bare target row. Added a use-site bound on every registration support ID, including its own correctness key, and a future-key negative. The staged origin invariant is documented explicitly so arbitrary generic row premises cannot masquerade as source-derived references.

## Actual commands and results

Checks on 2026-11-29. Temporary scripts, copied inputs, isolated manifest/lock and logs are under `/tmp`; none are project infrastructure. Rust **`1.99.1 (58cf8f9c3 2026-10-13)`**; Cargo **`1.99.1 (5f94df478 2026-08-27)`**.

- `git status --short --branch`, `git rev-parse HEAD origin/main`, `git log -5 --oneline`: requested branch initially clean at the base above. Connected GitHub GET of `git/ref/heads/main` matched that base. No reset, upstream edit or merge was performed.
- `python3 /tmp/check_src14.py`: **765** local upstream specification/crate/manifest/lock blobs match the #2 pin; **420** named definitions including unchanged dependencies pass earlier-only known-name, unique-label and delimiter checks; **3,444** declaration/call arity occurrences match; **195** definition/expectation blocks pass declared/quantified variable-token coverage. Self-reference, unknown-name, duplicate-definition and undeclared-variable corruptions are rejected by the text checker. These are text integrity observations, not lexical-scope/type checking or semantic evaluation. The new files contain **47** mathematical definitions, **37** open expectations and **14** open targets.
- `python3 /tmp/probe_src14.py`: prepared byte-identical authored copies and separate prefix localization copies. Probe lock dependency identities (versions/sources/checksums and dependency-name inclusion) match the pinned lock; only `src06-syntax-probe 0.0.0` is new. The launcher is unchanged [tests/capabilities/parse.rs](../../tests/capabilities/parse.rs) with the pinned `mizar-frontend`, `mizar-session`, `mizar-lexer` path dependencies.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-14-probe/Cargo.toml`: **exit 0**. No upstream/parser patches.

Final authored-source probe (edition `2026`, direct-import lexical summaries, no extra implicit core):

```sh
/tmp/issue-3-upstream-pin/target/debug/src06-syntax-probe /tmp/issue-14-input \
  reject formal/source/translation.miz \
  reject formal/source/meaning.miz \
  reject formal/source/proof_obligations.miz \
  reject formal/source/conditional_obligations.miz \
  reject formal/source/translation_examples.miz \
  reject formal/source/translation_lemmas.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz
```

**Exit 0 means the expected rejection/control observations matched, not source acceptance.** Log: `/tmp/issue-14-authored-syntax.log`.

| Input | AST | Diagnostics | Recovered nodes | Observation |
| --- | --- | --- | --- | --- |
| `translation.miz` | present | 24 | 24 | Authored syntax rejected |
| `meaning.miz` | present | 15 | 14 | Authored syntax rejected |
| `proof_obligations.miz` | present | 34 | 33 | Authored syntax rejected |
| `conditional_obligations.miz` | present | 20 | 19 | Authored syntax rejected |
| `translation_examples.miz` | present | 73 | 82 | Authored syntax rejected; expectations open |
| `translation_lemmas.miz` | present | 52 | 48 | Authored syntax rejected; targets open |
| Existing prefix control | present | 0 | 0 | Syntax-clean control |
| Existing parenthesized invalid-call control | present | 2 | 2 | Existing L2 rejection control |

For localization only, the separate copies replace ordinary predicate calls with the old prefix term-list form, retaining predicate definition heads and all other syntax:

```sh
/tmp/issue-3-upstream-pin/target/debug/src06-syntax-probe /tmp/issue-14-prefix \
  clean formal/source/translation.miz \
  clean formal/source/meaning.miz \
  clean formal/source/proof_obligations.miz \
  clean formal/source/conditional_obligations.miz \
  clean formal/source/translation_examples.miz \
  clean formal/source/translation_lemmas.miz
```

**Exit 0**; all six have ASTs with **zero diagnostics and zero recovered nodes**. Log: `/tmp/issue-14-prefix-syntax.log`. These copies are not authored artifacts, language extensions, accepted dependency closures or proofs. Imports are used as lexical summaries and are not type/proof checked by this launcher; syntax recovery can conceal further source errors.

`python3 /tmp/check_src14_docs.py` passed **152** local/upstream target, heading, reference-label and fence checks, with missing-file/floating-pin negative controls refused. Authored copies match the six repository sources byte-for-byte; 38 examples and 14 targets remain explicitly open. `git diff --check` passed. `git diff --cached --check` also passed after staging. The linked worktree index required scoped sandbox escalation because it resides outside the writable worktree. None is a language verification result.

## Remaining obligations and handoff

**Drafted:** 47 mathematical definitions, 38 open expectations, 14 Mizar-evo open targets, the additional staged origin/sufficiency rule and proof plan, complete parser-free traces, exclusions and owner findings. S0 and SRC-03/SRC-04 support boundaries stay unchanged.

**Mechanically checked:** only recorded blob/text/link/whitespace integrity and bounded syntax observations. **All six authored sources reject at the unchanged pin.** No source typing, dependency/evidence acceptance or proof checking.

**Executed:** read-only GitHub/repository inspection, local text checks and the external Rust syntax probe. No source translation judgment, Mizar-evo Algorithm, Tracer, runtime, ATP or evidence checker executed.

**Proved:** nothing. In particular no foundation model/consistency, FOL binding/model-theory result, registration/definition soundness, staged model extension, source sufficiency/correspondence or original theorem proof.

Recipient: **aabaa**, through the independent audit following this push. Authentic input/core/dependency/source-static receipts, the full staged derivation implementation, conflict-complete conditional closure, source-to-AST fidelity and evidence/Kernel assurance remain explicit conditions with their existing owners (#15–#17/#20/#23–#26). No unavailable runtime was required to write the mathematical draft. Review this head against the cited specification and exact supported fragment; semantic carrier well-formedness alone is insufficient.

The user authorized commit/push of this topic branch only. **No PR is created, no issue is closed, and no merge is performed.**
