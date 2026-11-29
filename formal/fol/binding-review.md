# Issue #5 self-review and audit handoff

Scope: FOL-02/v1, the binding/substitution portion of INIT-02/v1 F0. Base: `d5e9407a94f84120e113ab1d25c22094685b0665` (merged #1–#4); branch `issue-5-binding-substitution`. Direct dependency #4 is closed/completed; #3's revised interface was reviewed and merged by the owner in PR #30. Language/tool pin remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. No upstream checkout, foundation contract or FOL-01 constructor/formation definition was modified.

## Self-review protocol and findings

[AGENTS.md](../../AGENTS.md) requires review against the independent specification and explicit scope, pin, commands, unresolved obligations and blockers; [CONTRIBUTING.md](../../CONTRIBUTING.md) supplies the contribution/handoff requirements. No further self-review checklist is present in this checkout. This report applies those requirements before the authorized push. It is not the subsequent independent audit, a PR, an issue closure or a merge. The owner requested push only; no PR or merge was performed.

| Acceptance criterion / review question | Evidence and result |
| --- | --- |
| Scope and binding identity | `fol_wf_node` delegates to unchanged #4 scoping; `fol_alpha` is equality restricted to well-formed nodes of one sort/context/depth. The [independent rules](binding.md) distinguish stable free IDs, nearest-binder indices and local versus ambient scope. No source-name resolution theorem is assumed. |
| FV and freshness | Finite downward paths inspect AST children, excluding symbol IDs, graph keys and index payloads. Exact FV and natural-ID freshness are guarded by well-formedness. FV under quantifiers retains free IDs. Existence/uniqueness/finite fresh supply are open lemmas, not consequences silently assumed from guards. |
| Capture avoidance | Traced the leaf rules independently: bound indices are unchanged in the original tree; replacement ambient indices are raised by the number of intervening quantifiers. Under two binders, root `Bound(0)` becomes `Bound(2)`. Free IDs remain free nodes. Silent-capture outputs have explicit negative expectations. |
| Simultaneous substitution and map validity | Exact finite natural domain, unique term image per key, target-context guard and identity outside the domain. Images are inserted once. The chain `0↦Free(1),1↦constant` returns `Free(1)` from `Free(0)`. Extra, missing, conflicting, non-natural, formula, unknown-symbol and dangling images are negative expectations. |
| Renaming | Images must be free leaves and the identity-extended map must be injective on all source-context IDs, including untouched IDs. A collision with an untouched variable fails; bound spelling changes are represented by canonical identity instead. |
| Structural traversal | Each AST constructor was compared with the independent reconstruction table. Heads, tags, sorts, argument lengths/order and local depths match. Each child row must occur strictly earlier. All leaf-map entries are constrained by the public operation; `fol_rebuild` alone is explicitly auxiliary. Wrong-cutoff, missing-leaf and changed-connective cases are negative expectations. |
| Opening/closing | Manually traced index `<c`, `=c`, `>c` cases at nested quantifiers, lifting the opening image and decrementing external references. Closing deliberately binds one free ID and raises external references. The reverse inverse law includes freshness; a counterexample without it is drafted. |
| Theorem statements | 19 `open theorem` declarations cover identity, FV, fresh supply, shift, substitution, renaming, composition and opening/closing. Existence is separate from output guards; the well-formedness projection is explicitly labeled as such. All proofs remain open. |
| Nested/shadowed examples and invalid candidates | 47 open examples, including 22 beginning with negation; terms/formulas, all constructors, nested and vacuous binders, a shadowed mathematical reading, ambient references and malformed substitution inputs. Expectations were manually traced against the documented rules; no mathematical example was executed. |
| Independent source authority | Reviewed pinned Chapters 4/9/10/12/13/14/15/16 and Appendix A. Source §15.2.2 says multiple `set` assignments are introduced left-to-right and preserve definition-site resolved IDs; the simultaneous AST operation does not redefine that source sequencing. Typed source guards are retained as later correspondence obligations. |
| Authoring and status | Nonrecursive definitions and finite witnesses; no invented inductive syntax, accepted axioms, semantic host evaluator, runtime dependency, CI framework or upstream patch. Parenthesized predicates retain the approved pending extension and observed rejection at the unchanged pin. |

Self-review found and corrected two presentation errors: initial `.miz` filenames with hyphens were rejected by the source loader (`InvalidNamespaceComponent`), so the final files use underscores; an example comment initially mentioned an index absent from its chosen tree, so that freshness example now uses the nested tree containing `Bound(1)`. The initial theorem-count draft was corrected from 20 to the actual 19. None was a proved theorem or observed semantic result.

## Actual commands and results

Checks performed on 2026-11-29 in this worktree:

- `gh issue view 5`: failed to connect to `api.github.com` in the sandbox. Connected GitHub `fetch_issue` read #5 in full and #3/#4 in full; `fetch_issue_comments` found no #5 comments and read the owner completion/merge records for #3/#4. The first comments call used the wrong repository-argument field and returned a schema error; retry with `repo_full_name` succeeded. No external message was sent.
- Read `AGENTS.md`, `README.md`, `docs/architecture.md`, `docs/roadmap.md`, contribution, upstream pin, fragment and FOL/foundation/capability documents. `git rev-parse HEAD origin/main` returned the base above for both; worktree initially clean. `git ls-remote origin refs/heads/main refs/heads/issue-5-binding-substitution` confirmed that base remotely and no existing topic branch.
- Read the pinned specification from the existing isolated archive `/tmp/issue-3-upstream-pin`. A Python Git-blob SHA-1 check against #2's cached complete tree metadata matched **765 blobs**: all archived `crates/`, `doc/spec/`, `Cargo.toml` and `Cargo.lock` inputs. This validates source provenance for the syntax probe and specification review, not language semantics.
- Built the unchanged [#3 syntax launcher](../../tests/capabilities/parse.rs) in `/tmp/issue-5-probe`, with pinned path dependencies, a lock seeded from the upstream pin and `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target`. Initial `cargo build --offline --manifest-path /tmp/issue-5-probe/Cargo.toml` succeeded. Subsequent `cargo build --offline --locked --manifest-path /tmp/issue-5-probe/Cargo.toml` succeeded. A lock comparison confirmed the only new package is `fol02-syntax-probe 0.0.0`; dependency versions/sources remain from the pinned lock. No project build system was added.
- `python3 /tmp/check_fol05.py`: passed earlier-only definition references, known names, unique labels, delimiter balance, and explicit open-statement counts across the FOL syntax, natural-arithmetic dependency and new files: **100 definitions**, 47 examples (22 leading negative), 19 lemmas. Temporary text-integrity controls reject unknown references, self-reference, duplicate names and unmatched delimiters. This is local text review tooling, not a Mizar-evo parser/type checker or host semantic implementation.

Unchanged byte copies were placed under `/tmp/issue-5-input/src/`. The final authored-source/control command exited 0 because all declared syntax expectations were met:

```sh
/tmp/issue-3-upstream-pin/target/debug/fol02-syntax-probe /tmp/issue-5-input \
  reject formal/fol/binding.miz \
  reject formal/fol/binding_examples.miz \
  reject formal/fol/binding_lemmas.miz \
  reject tests/capabilities/invalid_return.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  clean tests/capabilities/predicate_prefix.miz
```

| Exact source | AST | Diagnostics | Recovered nodes | Observed syntax status |
| --- | --- | --- | --- | --- |
| `binding.miz` | present | 59 | 54 | Rejected |
| `binding_examples.miz` | present | 69 | 94 | Rejected |
| `binding_lemmas.miz` | present | 71 | 66 | Rejected |
| `invalid_return.miz` | present | 1 | 0 | Rejected control |
| `invalid_predicate_call.miz` | present | 2 | 2 | Rejected pending-extension control |
| `predicate_prefix.miz` | present | 0 | 0 | Clean syntax control |

Diagnostics in the new files are malformed formula/term expressions and cascading missing semicolons around the unsupported predicate applications. Launcher success for `reject` confirms **rejection**, never source acceptance. The invalid-return control checks that diagnostics alone suffice to reject even without recovered nodes.

For localization only, the temporary script changes ordinary predicate applications to the pin's old prefix term-list form in copies under `/tmp/issue-5-prefix/src/`. It leaves definition heads and mathematical expressions unchanged. This command exited 0 with **0 diagnostics/0 recovered nodes for each file**:

```sh
/tmp/issue-3-upstream-pin/target/debug/fol02-syntax-probe /tmp/issue-5-prefix \
  clean formal/fol/binding.miz \
  clean formal/fol/binding_examples.miz \
  clean formal/fol/binding_lemmas.miz
```

These variants are not committed or proposed as a rewrite. A clean temporary variant localizes syntax failures; it does not establish extension grammar, import closure, typing, definition correctness or mathematical validity. The launcher supplies lexical summaries from direct imports only, with edition `2026`; it performs no import elaboration or semantic checking. No core/library closure is configured. The actual three authored files remain rejected.

Local Markdown links, reference labels, pinned upstream citation paths, code fences and source-byte copies were checked. `git diff --check` and the staged whitespace check passed after removing one extra EOF blank line reported by the initial staged check. These checks concern artifact integrity only. The final commit and push target only the authorized topic branch; no main update, PR creation, issue closure or merge is part of this work.

## Owner findings and remaining obligations

Recipient: **aabaa, language/processor owner and subsequent independent auditor**, through this branch report. This reuses the existing [O2](../../docs/parser-boundary.md#owner-handoff) and [L2/L3/L4 handoff](../../tests/capabilities/README.md#owner-handoff), without creating an external message or a second task queue.

**L2, unchanged:** the minimal existing [parenthesized predicate control](../../tests/capabilities/invalid_predicate_call.miz) gives 2 diagnostics/2 recovered nodes; its [prefix control](../../tests/capabilities/predicate_prefix.miz) is clean at `22d63fd`. Pinned A.9/§9.1 uses ordinary predicate term lists, while the separately owner-approved [PRED-ARG-PARENS direction](https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md) remains pending. The new-file and prefix-localization observations are above. Owner action: complete upstream grammar/compatibility work and select an explicit tool revision before claiming authored-source acceptance. No local language extension or silent repin was made.

**O2/L3/L4, unchanged:** identify canonical set/core axioms/artifacts, MML-compatible natural arithmetic bindings and the general checker invocation/dependency closure. The pair, graph, finite-ordinal and `lib_nat_add` dependencies remain provisional reviewed contracts. No whole-file type/checker run was submitted, so there is no claimed checker acceptance or demonstrated new compiler defect. Runtime unavailability is not used to prevent mathematical drafts.

**Source correspondence boundary:** pinned §4.6 and §15.2.2 specify lexical shadowing and definition-time binding identity; they do not supply a canonical map into this independent FOL representation. The future owner of source translation must provide that map, preserve typed guards and closure identity, and handle left-to-right abbreviation definitions. No source expansion, shadowing diagnosis or parse-fidelity claim is made here.

**Mathematical obligations:** all 47 examples and 19 theorem statements are open. In addition to #4/#3 background obligations, discharge equivalence of path/reconstruction witnesses to the independent structural rules; exact FV/finite fresh supply; shift existence/uniqueness and arithmetic laws; substitution totality/uniqueness, exact FV and lifting commutation; composition; renaming injectivity properties; and opening/closing inverses with freshness. Source semantic substitution and model assignments belong to #6 and later correspondence work. No issue should be closed by converting these into fake accepted statuses.

## Assurance dimensions

- **Drafted:** binding/substitution definitions, independent rules, 47 examples, 19 lemma statements and this review. Implementation of the requested mathematical draft is present.
- **Mechanically checked:** text/blob/link/whitespace integrity and the stated syntax probes only. **All three authored Mizar-evo files rejected; none mechanically accepted or type checked.** Temporary prefix variants are syntax-clean with unchecked imports.
- **Executed:** repository inspections, build, local integrity tooling and syntax-probe software. No mathematical substitution, example judgement, Algorithm, Tracer, runtime or ATP was executed.
- **Proved:** nothing. All lemmas and examples remain explicitly open. Informal capture-avoidance and finite-witness arguments are not mechanical proofs.
