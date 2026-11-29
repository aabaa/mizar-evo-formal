# Issue #12 self-review and audit handoff

Scope: **SRC-04/v1**, definitions/admissibility for fresh unary predicates/functors and unparameterized modes over SRC-03 normalized types. Issue [#12](https://github.com/aabaa/mizar-evo-formal/issues/12); branch `issue-12-definitions-admissibility`. Base and observed remote main: **`effaa4ba27b25c19caaab1feb5cd853834a876c0`**, including merged #6/#9/#11. Specification and syntax tool: **`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. No upstream source edit, repin, host semantic implementation, source-AST extension or new build/CI infrastructure.

## Protocol and specification review

Read Issue #12 in full first, then its dependency bodies/state and owner completion comments: #6/#9/#11 CLOSED, independently audited drafts merged through PRs #32/#34/#36. Their open proof and toolchain limitations remain in force. Read AGENTS.md, README.md, docs/architecture.md, docs/roadmap.md, CONTRIBUTING.md, upstream pin/fragment records and the existing FOL/SRC interfaces/reviews. The self-review protocol supplied by [AGENTS.md](../../AGENTS.md) and [CONTRIBUTING.md](../../CONTRIBUTING.md) requires comparison with the independent pinned specification, fragment/revision traceability, actual commands/results, explicit open obligations and blockers. This report applies it; it is **not the subsequent independent audit or an acceptance receipt**. No task was delegated to another agent.

Compared against pinned English Chapters 7, 9, 10, 16 and §17.3.4, using existing isolated review copies whose specification/crate inputs match pinned Git blob hashes. The [contract](definitions.md#authority-and-selected-fragment) cites the controlling clauses and canonical grammar boundary. Production resolver behavior, elaborated ASTs, ATP output and differential agreement were not used as semantic authorities.

| Scope / acceptance criterion | Review evidence and limits |
| --- | --- |
| Predicate/functor/mode definitions | Independent `DefDeclaration` mathematical carrier; fresh unary predicate `means`, functor `means`/`equals`, unparameterized mode `is`. Parameter/result/RHS guards use unchanged SRC-03 types. No new source grammar or parsing claim. |
| Explicit FOL translation | Exact fresh signature extension; full guarded biconditional, equation/definiens plus result guard, or full mode membership equivalence. FOL-02 capture-avoiding result substitution and finite universal closure; closure order explicitly documented. |
| Existence and uniqueness | Functor `means`: closed old-signature existential conjunction and typed two-result uniqueness; both required in the finite bundle. Predicates and direct `equals` do not receive invented existence/uniqueness blocks. |
| Coherence and static typing | Optional fresh unconditional `equals` coherence uses actual old RHS under parameter guards (§16.6.2). Pending equation/result fact cannot occur in the old-signature goal. Separate semantic result-typing constraint retains ordinary typing when no optional block is requested. |
| All applicable inhabitation gates | §17.3.4 applies to parameter types, functor returns and mode RHS, with exact full normalized keys and active registration evidence. Bare object/set rely on SRC-03 base/core assumptions. Semantic truth or vacuous correctness cannot replace missing attributed evidence. |
| Declarations versus assumptions | Structural declarations, generated goals, mathematical admissibility, external authenticated receipts, release and use-site visibility are separate. Old background contains already justified dependencies only. Release needs an explicit receipt premise and adds exactly one defining formula; no theorem-acceptance transition or receipt producer exists. |
| Refused definitions / invalid inputs | **49 open expectations**, with a synthetic old two-element model. False existence, nonuniqueness, wrong return guards, false coherence, exact/missing/late/wrong inhabitation evidence, circular references, arity/scope/bound-variable errors, missing uniqueness key, missing receipt and visibility/order failures. No expectation was evaluated or proved. |
| Soundness obligations | **15 open targets**: closure/goal correspondence, witness independence, signature/bundle/axiom existence, admissibility soundness, reduct preservation, conditional model expansion/conservativity and evidence/release/order boundaries. No old-model existence or foundation consistency claim. |
| Excluded/ambiguous families | [D1–D4](definitions.md#owner-findings-and-handoff) route source/evidence integration, conditional coverage policy, additional introduction families and dependent/recursive features to aabaa for the requested audit handoff. No source-order branch selection or invented generalization. |

Self-review corrections: the initial carrier field `coherence` collided with a reserved keyword and was renamed `coherence_request`. Initial prefix localization exposed this authoring error; after correction all localized files are syntax-clean. The bundle definition was corrected to a finite exact key graph with one construction witness per goal kind, rather than collecting infinitely many equivalent conjunction-witness ASTs. The independent §17.3.4 check added explicit parameter/return inhabitation gates and four positive/refusal expectations, so vacuous goals cannot bypass attributed type availability. These are implementation corrections, not upstream defects. The unchanged parenthesized-predicate blocker remains visible in all authored files.

No change is made to SRC-01/SRC-02, SRC-03 registration closure, foundation semantics, Tracer, Checker or host. The authored `open theorem` statements retain their open status; the core definitions import neither examples nor lemma targets as accepted evidence. Upstream §16.9 tracks open/assumed items separately; these drafts never authorize using such items as clean proof receipts or old accepted premises.

## Actual commands and results

Checks on 2026-11-29. All ad hoc scripts, input copies and logs are under `/tmp`; none is committed project infrastructure. Rust `1.99.1 (58cf8f9c3 2026-10-13)`; Cargo `1.99.1 (5f94df478 2026-08-27)`.

- `gh issue view 12 --repo aabaa/mizar-evo-formal`: sandbox network failure; scoped network-enabled retry read the complete issue. Dependency `gh issue view 6/9/11 ... --json number,state,body` and `--comments` reads confirmed scope, CLOSED state and owner/audit completion records.
- `git status --short --branch`, `git rev-parse HEAD origin/main`, `git log -5 --oneline`: requested branch clean at the base above before editing. `git ls-remote origin refs/heads/main refs/heads/issue-12-definitions-admissibility`: remote main matched and target branch was absent before work.
- `python3 /tmp/check_src12.py`: **765** archived upstream specification/crate/manifest/lock blobs matched the #2 pinned recursive Git tree. **373** named definitions including unchanged dependencies passed earlier-only known-name, unique-label and delimiter checks; **2,734** declaration/call arity occurrences matched. **96** new non-structure definition/expectation blocks passed declared/quantified variable-token coverage. Self-reference, unknown-name, duplicate-definition and undeclared-variable text corruptions were refused. All **49** examples and **15** targets remain explicitly open. These are text integrity checks, not scope/type checking or semantic evaluation.
- `python3 /tmp/probe_src12.py`: unchanged-byte authored input copies under `/tmp/issue-12-input/src`, diagnostic prefix copies under `/tmp/issue-12-prefix/src`, isolated probe manifest/lock under `/tmp/issue-12-probe`. Probe lock dependency versions/sources/checksums and dependency-name inclusion match the pinned upstream lock; only `src04-syntax-probe 0.0.0` is new, unused/dev packages omitted. The launcher is unchanged [tests/capabilities/parse.rs](../../tests/capabilities/parse.rs), with pinned `mizar-frontend`, `mizar-session`, `mizar-lexer` path dependencies.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-12-probe/Cargo.toml`: **exit 0**. No parser or upstream source patch.

Final authored-source syntax probe, edition `2026`, direct-import lexical summaries only, no extra implicit core summary:

```sh
/tmp/issue-3-upstream-pin/target/debug/src04-syntax-probe /tmp/issue-12-input \
  reject formal/source/definitions.miz \
  reject formal/source/definition_examples.miz \
  reject formal/source/definition_lemmas.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz
```

**Exit 0 means rejection/control expectations matched, not source acceptance.** Final log: `/tmp/issue-12-authored-syntax.log`.

| Input | AST | Diagnostics | Recovered nodes | Actual result |
| --- | --- | --- | --- | --- |
| `definitions.miz` | present | 36 | 35 | Authored syntax rejected |
| `definition_examples.miz` | present | 79 | 100 | Authored syntax rejected; all examples open |
| `definition_lemmas.miz` | present | 61 | 56 | Authored syntax rejected; all targets open |
| Existing prefix predicate control | present | 0 | 0 | Syntax-clean control |
| Existing parenthesized predicate control | present | 2 | 2 | Unchanged L2 rejection control |

For localization only, separate copies replace ordinary predicate applications with the old prefix term-list form, retaining predicate definition heads and all other syntax:

```sh
/tmp/issue-3-upstream-pin/target/debug/src04-syntax-probe /tmp/issue-12-prefix \
  clean formal/source/definitions.miz \
  clean formal/source/definition_examples.miz \
  clean formal/source/definition_lemmas.miz
```

**Exit 0**; each localized file has an AST, **zero diagnostics and zero recovered nodes**. Log: `/tmp/issue-12-prefix-syntax.log`. These temporary copies are not the authored artifacts, a grammar extension, dependency acceptance, source type checking, execution or proof. Imported files are not checked by this launcher. Syntax recovery in authored files can conceal other type/semantic issues.

`python3 /tmp/check_src12_docs.py` passed **119** local/upstream link-target checks, including local headings, reference labels, code-fence balance and pinned upstream citation paths/revisions. Missing-file and floating-pin negative controls were refused. Authored syntax input copies match the three repository files byte-for-byte, and counts/status are consistent. `git diff --check` and staged whitespace checks passed. These observations concern documentation/text integrity, not source-to-AST fidelity or logical correctness.

## Remaining obligations, owner handoff and status

Recipient: **aabaa**, via this branch's independent audit. [D1–D4](definitions.md#owner-findings-and-handoff), earlier core/export/tool/runtime blockers, and every open example/target remain explicit. Authentic source declaration identities, normalized attribute meanings, source typing/definedness, actual visible registration sets, acyclic dependency evidence and receipt authentication are not supplied by this draft. Receipt inputs are assumptions relative to the exact supplied old environment, not raw status flags produced by a generator. No source record can be promoted by its own generated goals.

Foundation/table-formation and FOL syntax/binding/model-theory proofs are still open. Conditional model expansion and conservativity must be proved before any verified extension claim. Source-to-FOL contexts/use-site definedness/theorem acceptance (#14), Algorithm implementation/refinement (#16/#24), syntax/export/runtime/codec transport (#18), source-to-AST correspondence (#15), and independent evidence/Kernel assurance stay with their owning issues. No unavailable runtime was required to author this mathematical draft.

- **Drafted:** 19 mathematical definitions and one carrier structure; 13 fixture definitions; 49 examples; 15 correctness targets; fragment/exclusion/evidence contract and this self-review.
- **Mechanically checked:** recorded blob/text/link/whitespace integrity and bounded syntax observations only. **All three authored sources reject at the unchanged pin; no dependency/type/proof acceptance.**
- **Executed:** local review/build and external syntax-probe software only. No declaration/admissibility judgment, mathematical expectation, Tracer, Mizar-evo Algorithm/runtime, ATP or evidence checker executed.
- **Proved:** nothing. No foundation consistency/model existence, admissibility/extension soundness, source correspondence or original theorem result is established.

This is the requested mathematical draft milestone for independent audit, with checking limits preserved. Commit/push is restricted to the authorized topic branch. **No PR is created, no issue is closed, and no merge is performed.**
