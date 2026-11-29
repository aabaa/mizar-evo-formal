# Issue #6 self-review and audit handoff

Scope: FOL-03/v1, model theory and consequence for INIT-02/v1 F0. Base: `5ccf95e43af8ec2347d6902c4925cf99d2c0bdf8` (merged #1–#5); branch `issue-6-model-theory`. Direct dependencies #4/#5 are closed/completed, with owner completion records for PRs #29/#31. Language/tool pin remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. No upstream sources, foundation contract, FOL-01 syntax or FOL-02 definitions were modified.

## Self-review protocol and findings

[AGENTS.md](../../AGENTS.md) requires review against the independent specification and explicit fragment, revisions, commands/results, obligations and blockers; [CONTRIBUTING.md](../../CONTRIBUTING.md) supplies the handoff requirements. No additional self-review checklist exists in this checkout. This report applies that protocol before the authorized push. It is the implementer's self-review, not the subsequent independent audit or an acceptance receipt. The user requested push only: no PR creation, issue closure or merge is part of this work.

| Acceptance criterion / review question | Evidence and finding |
| --- | --- |
| Nonempty domains and interpretations | `FolInterpretation` and `fol_interpretation` require a nonempty set carrier, exact symbol graphs, total single-valued function tables and predicate extensions of precisely the declared arity. Domains may be infinite; constants and nullary predicates use the unique empty tuple. No arbitrary equality interpretation or unique-names axiom. |
| Assignments and ambient scope | Exact finite free-ID assignment, separate length-`d` stack, prepend push. Traced `Free(0)` versus `Bound(0)` with different values and nested index one versus zero. Invalid missing/extra/conflicting/out-of-carrier assignments, wrong stack length and reversed push are drafted expectations. |
| Independent semantics | Compared each term, atom, equality, falsum, connective and quantifier clause in `semantics.miz` with the independently stated equation table in `semantics.md`. Function/predicate arguments preserve position. Equality uses the same carrier value for both operands. Falsum has no true clause; implication and biconditional have classical truth conditions. |
| Quantifiers and witness adequacy | A finite #4 syntax derivation has a semantic table at every row, over **all** environments at that row's depth. Tables may be infinite. Quantifiers read the earlier body table for all/some pushed carrier values. Formation is required independently of whether the current truth clause succeeds; a missing child cannot counterfeit falsity. Existence, uniqueness and agreement across duplicate/alternative derivations remain open. |
| Consequence and vacuity | `fol_theory` validates all premises at depth zero; `fol_consequence` validates its conclusion before quantifying. Open premises and conclusion share one assignment. The explicit counterexample distinguishes local consequence from universal closure of every premise. Sentence models/consequence, validity and satisfiability have separate predicates. Unsatisfiable theories entail all well-formed conclusions; no foundation consistency or model existence is inferred. |
| Source types/guards | Reviewed pinned §3.1/3.7, §9.9, §10.12 and §14.2.3/14.7. The intended encoding retains type predicates, typed/restricted quantifier guards, functor result guards and coverage obligations. A nonempty FOL carrier does not imply inhabited types. Even the S0 `object` guard remains conditional on an explicit core interpretation. No source translation, parser fidelity or foundation soundness is claimed. |
| Substitution target | `fol_assignment_subst` evaluates replacement terms once in the target assignment and root ambient stack. Separate open term/formula targets cover arbitrary ambient depth and #5's simultaneous substitution. The ambient example changes truth under silent capture; the simultaneous assignment example distinguishes evaluation from cascading replacement. Lifting/stack coherence and pullback existence/uniqueness remain substantive obligations. |
| Examples and proof status | 54 `open theorem` expectations (33 statements begin with negation), including valid false formulas as well as malformed candidates. Twelve open theorem targets cover tables/evaluation, binders, substitution and consequence. None evaluated or proved; open modules are not imported into the definition module as facts. |
| Scope and authoring | 26 new nonrecursive predicate definitions and one interpretation structure; nine example functors. No recursive authoring forms, accepted axioms, host semantic evaluator, Tracer implementation, runtime requirement, upstream patch or new build/CI framework. The pending parenthesized predicate exception and observed rejection remain explicit. |

Self-review strengthened the extra-symbol negative example to include every declared predicate *as well as* an undeclared one, isolating the exact-domain error from a missing-entry error. No mathematical or language acceptance result is inferred from that edit. The initial temporary Cargo-lock check compared full package records and failed because the isolated probe omits unused/dev dependencies and normalizes dependency disambiguators; the corrected check compares package versions/sources/checksums and dependency-name inclusion, as described below. This was a review-tool assumption, not an observed toolchain defect.

## Actual commands and results

Checks performed on 2026-11-29 in this worktree:

- `gh issue view 6 --repo aabaa/mizar-evo-formal`: failed to connect to `api.github.com` in the sandbox. Connected GitHub `fetch_issue` then read #6 in full and #4/#5 in full; `fetch_issue_comments` found no #6 comments and read the dependency owner completion/merge records. No external message was sent.
- Read `AGENTS.md`, `README.md`, `docs/architecture.md`, `docs/roadmap.md`, `CONTRIBUTING.md`, pin/fragment/parser-boundary documents and the reviewed syntax, binding, foundation and prior review/probe artifacts. `git rev-parse HEAD origin/main` returned the base above for both. Initial worktree clean on the requested branch. `git ls-remote origin refs/heads/main refs/heads/issue-6-model-theory` confirmed that remote main base and no existing remote topic branch.
- Read pinned upstream specification sources from the existing isolated archive `/tmp/issue-3-upstream-pin`. An initial read used the incorrect filename `02.types.md`; retried against canonical `03.type_system.md`. `python3 /tmp/check_fol06.py` matched **765** archived Git blobs against #2's cached pinned tree: all present `crates/`, `doc/spec/`, `Cargo.toml` and `Cargo.lock` inputs. No upstream source was edited.
- Built the unchanged [#3 syntax launcher](../../tests/capabilities/parse.rs) against the pinned archive, using an isolated `/tmp/issue-6-probe/Cargo.toml` with `mizar-frontend`, `mizar-session`, `mizar-lexer` path dependencies and the prior probe lock with only the launcher package renamed. `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-6-probe/Cargo.toml`: exited 0. Lock validation matched every dependency package's version, source and checksum to the pinned upstream lock and checked dependency-name inclusion. Only `fol03-syntax-probe 0.0.0` is new; unused packages/dev dependencies are omitted in the isolated lock. No repository build setup was added.
- `python3 /tmp/check_fol06.py`: passed earlier-only definition references, known names, unique labels and delimiter balance across the syntax/natural-arithmetic/binding dependencies and the new files: **129 named definitions**, 54 examples and 12 lemmas. Self-reference, unknown-reference, duplicate-name and unmatched-delimiter corruptions were rejected by the temporary text checks. A separate declared/call arity text check passed for 984 occurrences. These are text-integrity checks, not a Mizar-evo parser, type checker or semantic evaluator. The script also prepared byte-identical input copies and separate syntax-localization variants.

The following command exited 0 because all declared **syntax rejection** and clean-control expectations were met. Output was captured in `/tmp/issue-6-authored-syntax.log`:

```sh
/tmp/issue-3-upstream-pin/target/debug/fol03-syntax-probe /tmp/issue-6-input \
  reject formal/fol/semantics.miz \
  reject formal/fol/semantics_examples.miz \
  reject formal/fol/semantics_lemmas.miz \
  reject tests/capabilities/invalid_return.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  clean tests/capabilities/predicate_prefix.miz
```

| Exact input | AST | Diagnostics | Recovered nodes | Observed syntax status |
| --- | --- | --- | --- | --- |
| `semantics.miz` | present | 61 | 57 | Rejected |
| `semantics_examples.miz` | present | 87 | 108 | Rejected |
| `semantics_lemmas.miz` | present | 40 | 39 | Rejected |
| `invalid_return.miz` | present | 1 | 0 | Rejected control |
| `invalid_predicate_call.miz` | present | 2 | 2 | Rejected pending-extension control |
| `predicate_prefix.miz` | present | 0 | 0 | Clean syntax control |

The authored-file diagnostics are malformed formula/term expressions and cascading missing-semicolon diagnostics around unsupported predicate calls. The launcher rejects diagnostics even with no recovered nodes, as shown by the invalid-return control. Exit 0 for `reject` never means source acceptance.

For localization only, the temporary script changed ordinary predicate applications in **copies** to the pin's old prefix term-list form, retaining definition heads. The following command exited 0 with **zero diagnostics and zero recovered nodes for each file**, recorded in `/tmp/issue-6-prefix-syntax.log`:

```sh
/tmp/issue-3-upstream-pin/target/debug/fol03-syntax-probe /tmp/issue-6-prefix \
  clean formal/fol/semantics.miz \
  clean formal/fol/semantics_examples.miz \
  clean formal/fol/semantics_lemmas.miz
```

Those variants are not committed or proposed as a language rewrite. They localize the syntax blocker; they do not establish the pending extension's grammar, import closure, typing, mathematical validity or proof. The launcher supplies lexical summaries from direct imports only, with edition `2026`. No canonical core/library closure or whole-file checker invocation is configured. All three exact authored files remain rejected; their typing/checker/proof milestones are blocked/deferred.

`python3 /tmp/check_fol06_docs.py` passed 120 local/upstream documentation link targets, headings, reference labels, pinned citation paths/revisions, code fences and input-copy byte identity. Missing-file and floating-revision negative integrity controls were rejected. `git diff --check` and the staged whitespace check passed. The final commit/push is limited to the authorized topic branch. No mathematical judgement, source translation or semantic algorithm was run, and no ATP result was used.

## Owner findings and unresolved obligations

Recipient: **aabaa, language/processor owner and subsequent independent auditor**, through this branch report. This continues the existing owner findings without sending external messages or creating another task queue.

- **L2, unchanged:** [minimal parenthesized predicate control](../../tests/capabilities/invalid_predicate_call.miz) yields 2 diagnostics/2 recovered nodes, while its [prefix control](../../tests/capabilities/predicate_prefix.miz) is clean at the pin. [Pinned A.9][grammar] and [§9.1][predicates] use ordinary term-list predicates; the separately approved [PRED-ARG-PARENS direction][parens] is pending. New-file syntax observations and localization results are above. Owner action: finish upstream grammar/compatibility work and explicitly select a tool revision before claiming authored-source acceptance. No silent repin or extension implementation here.
- **O2/L3/L4, unchanged:** identify canonical core/set artifacts, reviewed library bindings and whole-file checking/dependency closure. #4's pair/tag/finite-ordinal/derivation facts and #5's `lib_nat_add`/lifting/substitution obligations remain dependencies. No new compiler defect is claimed from an unsubmitted type-checker run. See the existing [core finding](../../docs/parser-boundary.md#owner-handoff) and [library/checker handoff](../../tests/capabilities/README.md#owner-handoff).
- **Source correspondence:** supply explicit resolved identities, guard predicates/parameters, membership/core axioms, admissibility and coverage obligations, and prove correspondence to the intended source semantics. Inhabited-type assumptions, `object` guard erasure, total extensions of guarded source functors and foundation-model existence are not supplied by this issue. Ambiguities/unsupported features must be routed to the owner with minimal pinned examples, not guessed. No new semantic ambiguity beyond the recorded core/interface gaps was found here.
- **Mathematics:** all 54 examples and 12 theorem targets remain open. Prove table set existence, induction/derivation independence, evaluation totality/uniqueness, every independent Tarski clause, FV/context/ambient-stack invariance, lifting/push coherence, assignment pullback, substitution/opening lemmas, equality laws/congruence and consequence laws. Then separately address evidence soundness (#7), source correspondence and Tracer refinement. No consistency proof or claim about the set-theoretic foundation is included.

## Assurance dimensions

- **Drafted:** model-theoretic definitions, independent rules, 54 examples, 12 theorem targets, source guard/foundation boundaries and this self-review. The requested mathematical implementation is present.
- **Mechanically checked:** only the recorded blob/text/link/whitespace checks and syntax probes. **All three authored Mizar-evo files rejected; none accepted or type checked.** Temporary prefix variants are syntax-clean with unchecked imports.
- **Executed:** repository/API inspections, local build, integrity checks and syntax-probe software. No model evaluation, mathematical example, substitution operation, Algorithm, Tracer, runtime or ATP execution.
- **Proved:** nothing. All examples/targets are explicitly open. Informal explanations of tables, capture avoidance and guarded encodings are not mechanical proofs.

[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[parens]: https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md
