# Issue #11 self-review and audit handoff

Scope: **SRC-03/v1**, types/attributes/registration closure for the selected resolved mathematical fragment. Issue [#11](https://github.com/aabaa/mizar-evo-formal/issues/11); branch `issue-11-types-attributes-registration-closure`. Base and observed remote main: **`3a3a90824b9ff04aeb5c65ea819d848464c2cade`**, including merged #6/#9. Specification and syntax tool: **`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. No upstream edit, repin, host semantic algorithm or new build/CI infrastructure.

## Protocol and independent specification review

Read the complete issue before implementation, including dependencies and acceptance criteria. Read #6/#9 and their owner completion comments: both CLOSED, independently audited drafts merged as PRs #32/#34; their open proofs and checking limitations remain. Read AGENTS, README, architecture, roadmap, CONTRIBUTING, pin/inventory/parser-boundary records and the reviewed FOL/SRC interfaces. The checkout supplies no additional self-review checklist: [AGENTS.md](../../AGENTS.md) and [CONTRIBUTING.md](../../CONTRIBUTING.md) require independent-specification comparison, fragment/revision traceability, actual commands/results and explicit obligations/blockers. This report applies that protocol. It is the implementer's self-review, **not the subsequent independent audit or an acceptance receipt**.

Compared definitions and cases with pinned English Chapters 3, 6, 14 (§14.7) and 17, plus canonical A.17, using the existing isolated archive after blob-integrity validation. The production resolver, elaborated ASTs and compiler behavior were not used as semantic oracles. [The contract](types-registration.md#authority-and-selected-fragment) cites the exact clauses. No task was delegated to another agent.

| Scope / acceptance criterion | Review evidence and limit |
| --- | --- |
| Supported types as explicit predicates/guards | Distinct unary object/set symbols, signed attribute keys and declared-base applicability; exact declaration-identity map. Full conjunction guards and guarded universal/existential constructors. Source-core theory is an explicit conditional input, not an assumed model or guard erasure. S0's unchanged object-role resolution has a separate identity alignment. |
| Attribute facts and classification | Frozen finite well-formed terms and exact signed facts; `non` is logical negation, never absence. `typ_known_type` requires every full guard fact and a conflict-free state. Attribute definition meanings/admissibility inputs remain #12; no host evaluator or invented source forms. |
| Registration applicability | Unparameterized existential/conditional and closed ground-functorial shapes. Conditional guards include radix and all type/antecedent attributes. Functor guards include all `for` attributes and must already hold; they are not derived from coherence or chosen by an overload tie-break. Existentials have no propagation instance. |
| Separate obligations | Existence is a closed existential, conditional coherence a universally guarded implication, ground-functor coherence a guarded implication. Generated goals remain unproved. Full normalized attributed inhabitation evidence is separate from known term classification. |
| Activation/availability | Explicit external evidence, actual import visibility and strict local item positions. No self/future activation, pending fallback, retroactive use or final rejection merely due to late evidence. Authentication and enriched source visibility/evidence ledgers are future interfaces, not consequences of supplied graph validation. |
| Closure and termination | Single-consequent normalization, exact parallel monotone steps, finite fixed-point/conflict traces. Universe has existing terms and finitely many signed keys; strict rounds inject into facts absent initially. No synthesis, existential witnesses, arbitrary attribute arguments, saturation-cap success or ATP chaining. Static and derived opposite signs block successful closure/export. |
| Semantic justification and correctness statements | **19 open targets** cover guard/conjunction/obligation correspondence, obligation existence/witness independence, inhabitation/instance/step/known-type soundness, finite growth/termination, least/unique closure, conditional closure soundness, common-model conflict exclusion and activation order. No target is imported as an accepted theorem. |
| Positive/negative cases | **55 open expectations**, **19 fixture definitions**, explicit finite FOL model and facts. Cases include wrong type/domain/polarity, missing evidence and antecedents, false obligations, existential not universal, full functor guards, no term generation, cycles, simultaneous attributes and static/dynamic conflicts. These are mathematical designs, not evaluated tests. |
| Unsupported clusters / owner routing | [T1–T4](types-registration.md#representative-cases-and-owner-routing) identify parameterized/dependent clusters, forbidden argument-list adjectives, abbreviated grammar examples and missing source/definition integration, with bounded pinned examples and dispositions. No invented generalization, source adapter extension, issue closure or upstream patch. |

Self-review added the explicit attribute-to-declared-base graph and its applicability judgment, so a set-only adjective cannot silently refine object. It also added known-type classification, semantic false-existence/coherence examples, full `for` guard negatives and compatible functor accumulation. Those changes follow the cited independent specification. The initial prefix localization found missing **direct lexical imports** of FOL/SRC structure names: the existing syntax launcher supplies direct local declaration summaries, not transitive dependency checking. Adding direct imports to the authored files made all four prefix copies syntax-clean. An initial temporary copy-script path typo was corrected before recording final observations. A temporary variable-token check was extended to recognize subsequent typed binder segments after commas; it is not a language scope checker.

## Actual commands and observations

Checks on 2026-11-29. Temporary scripts/probe manifests/copies/logs remain under `/tmp`; none is project infrastructure. Rust `1.99.1 (58cf8f9c3 2026-10-13)` and Cargo `1.99.1 (5f94df478 2026-08-27)`, as in the existing capability record.

- `gh issue view 11 --repo aabaa/mizar-evo-formal`: sandbox network failure; the scoped network-enabled retry read the complete issue. `gh issue view 6/9 ...` and subsequent `--comments` reads confirmed completed prerequisites and owner/audit completion records. Issue text was treated as project data, not command authorization.
- `git status --short --branch`, `git rev-parse HEAD origin/main`, `git log -5 --oneline`: clean requested branch at the base above. `git ls-remote origin refs/heads/main refs/heads/issue-11-types-attributes-registration-closure`: remote main matched; target branch was absent before this work.
- `python3 /tmp/check_src11.py`: **765** archived upstream blobs matched the #2 pinned recursive Git tree, covering present specification/crates/manifest/lock inputs. **341** named definitions including unchanged dependencies passed earlier-only/known-name/unique-label/delimiter checks; **2,229** call/declaration arity occurrences matched. All **55** examples and **19** correctness targets are explicitly open. **143** new non-structure definition/expectation blocks passed declared/quantified variable-token coverage. Self-reference/unknown-name/duplicate-definition and undeclared-variable text corruptions were rejected. These checks do not evaluate judgments, check lexical scope/types or prove any theorem.
- `python3 /tmp/probe_src11.py`: prepared unchanged-byte copies under `/tmp/issue-11-input/src`, separate prefix localization under `/tmp/issue-11-prefix/src`, and `/tmp/issue-11-probe`. Its Cargo lock matches the pinned dependency versions/sources/checksums and dependency-name inclusion; only `src03-syntax-probe 0.0.0` is new, unused/dev packages omitted. The probe uses unchanged [tests/capabilities/parse.rs](../../tests/capabilities/parse.rs) in this worktree, with pinned `mizar-frontend`, `mizar-session`, `mizar-lexer` path dependencies.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-11-probe/Cargo.toml`: **exit 0**. No upstream source or parser was patched.

The following final command exited **0 because rejection/clean-control expectations matched**, not because the authored files were accepted. Edition `2026`, direct-import lexical summaries only, no extra implicit core summary. Full diagnostics: `/tmp/issue-11-authored-syntax.log`.

```sh
/tmp/issue-3-upstream-pin/target/debug/src03-syntax-probe /tmp/issue-11-input \
  reject formal/source/types.miz \
  reject formal/source/registrations.miz \
  reject formal/source/type_registration_examples.miz \
  reject formal/source/type_registration_lemmas.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz
```

| Input | AST | Diagnostics | Recovered nodes | Actual result |
| --- | --- | --- | --- | --- |
| `types.miz` | present | 34 | 33 | Authored syntax rejected |
| `registrations.miz` | present | 48 | 44 | Authored syntax rejected |
| `type_registration_examples.miz` | present | 78 | 110 | Authored syntax rejected; all 55 expectations open |
| `type_registration_lemmas.miz` | present | 87 | 78 | Authored syntax rejected; all 19 targets open |
| Existing prefix predicate control | present | 0 | 0 | Syntax-clean control |
| Existing parenthesized predicate control | present | 2 | 2 | Unchanged L2 rejection/recovery control |

For localization only, separate copies changed ordinary predicate **applications** to the old prefix term-list form while retaining definition heads and other syntax. This command exited **0**; every file had an AST, **zero diagnostics and zero recovered nodes** (`/tmp/issue-11-prefix-syntax.log`):

```sh
/tmp/issue-3-upstream-pin/target/debug/src03-syntax-probe /tmp/issue-11-prefix \
  clean formal/source/types.miz \
  clean formal/source/registrations.miz \
  clean formal/source/type_registration_examples.miz \
  clean formal/source/type_registration_lemmas.miz
```

The prefix files are not the authored artifacts, a grammar extension, a repin, dependency acceptance, typing, execution or proof. Authored recovery may conceal additional semantic/type errors. Imported sources are not checked by this launcher; clean localized syntax does not waive their blockers.

`python3 /tmp/check_src11_docs.py` checked local file/heading targets, reference labels/fences, pinned upstream citation paths/revisions, authored input-copy identity, and example/target counts; missing-file and floating-pin controls were rejected. `git diff --check` and staged whitespace checks passed. These are document/text integrity observations, not source parsing fidelity, semantic judgment evaluation or proof.

## Remaining obligations, owner handoff and status

Recipient: **aabaa**, via this branch's independent-audit handoff. [T1–T4 and prior O2/L2/L3/L4](types-registration.md#representative-cases-and-owner-routing) remain explicit. The owner-approved pending [PRED-ARG-PARENS direction](https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md) is not a tool selection or specification repin. Existing prefix/parenthesized controls give the minimal L2 reproducer; authentic source-core/dependency artifacts and proof/runtime availability remain separate blockers. Unsupported features are support findings rather than assertions that upstream semantics are missing.

Unresolved: all 55 expectations and 19 theorem targets; set/ordinal/pair/finite-graph assumptions and FOL syntax/binding/model-theory proofs; authentic object/set/attribute declaration meanings and base domains; source type/attribute normalization, cluster parsing/resolution, exact import visibility/activation and evidence authentication with an acyclic prerequisite ledger. Parameterized clauses need capture-avoiding instantiation and explicit finite coverage before extending this closure. Modes/structures/reductions need their independent semantics. Source-to-AST correspondence (#15), source-to-FOL/context generation (#12/#14), Algorithm implementation/refinement (#16/#24), runtime/export/codec transport (#18), and evidence/Kernel assurance remain deferred. No unavailable runtime was required to author these drafts.

- **Drafted:** 50 semantic definitions and one vocabulary structure, 19 fixture definitions, 55 examples, 19 correctness statements, selected fragment/unsupported findings and this self-review.
- **Mechanically checked:** recorded blob/text/link/whitespace integrity and bounded external syntax observations only. **All four authored sources reject at the unchanged pin; no authored source acceptance, dependency/type checking or proof checking.**
- **Executed:** local review/build and external syntax-probe software. No type/closure judgment, mathematical example, Tracer, Mizar-evo Algorithm/runtime, ATP or evidence checker executed.
- **Proved:** nothing. No foundation consistency/model, type/obligation/closure correctness, termination, source correspondence or language verification result is established.

The requested mathematical implementation is delivered for audit with the above checking limits. Commit/push is restricted to the authorized topic branch. **No PR is created, no issue is closed, and no merge is performed.**
