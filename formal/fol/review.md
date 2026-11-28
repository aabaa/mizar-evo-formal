# Issue #4 self-review and handoff

Scope: FOL-01/v1, the syntax portion of INIT-02/v1 F0. Base: `e78cbda6ca18de711907b00712e5254e275abd54` (merged #1 and #2); branch `issue-4-fol-abstract-syntax`. Upstream specification remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. No upstream checkout or implementation was changed. No parser, checker, runtime, ATP or library revision has been selected for acceptance of these drafts.

## Self-review against independent rules

The repository's [AGENTS.md](../../AGENTS.md) requires review against the independent specification. Its [contribution rules](../../CONTRIBUTING.md) require scope, pin, actual checks, proof status and blockers. There is no additional self-review checklist in this checkout. This record applies those requirements before the requested push; it is not the subsequent independent audit or a PR. No PR creation or merge is authorized by this record.

| Issue criterion / review question | Evidence and result |
| --- | --- |
| First-order signatures and symbol identity/arity | `FolSignature` and `fol_signature` require finite, kind-tagged identities and exact-domain natural-valued arity graphs. Empty signatures and arity zero are permitted. Missing, conflicting, extra and non-natural arities have negative draft examples. |
| Variables, terms, atoms, equality, falsum, all connectives and both quantifiers | The [independent formation table](README.md#constructors-and-independent-formation-rules) was compared clause by clause with `fol_term_step`/`fol_formula_step`. Equality has two term operands; connectives have formula operands; quantifiers have one formula body. Each constructor has an example. |
| Independent mathematical AST | Only explicit set codes and an original four-field record are used. No reflected/elaborated syntax, compiler IDs, imports from production, parser or host semantics. |
| Binder representation and invariants | Free natural IDs plus de Bruijn indices. Bound indices are strictly below ambient depth; a quantifier's premise has exactly successor depth; all other premises retain depth. The explicit three-row witness was traced manually. Nested/vacuous binders and free variables under binders are covered. |
| Finite well-formedness without higher-order inference | Finite sequences of judgement codes; premises must occur earlier with exact sort, depth and node. Checked that no local rule invokes a well-formedness predicate recursively and no definition depends on a later one. Graphs have no missing, ambiguous or extraneous entries. |
| Invalid candidates | Negative expectations cover symbol kind/registration, arity, graph shape, term/formula separation, binding, context/depth, unknown tags, malformed falsum and forged witnesses. These are drafted mathematical expectations, not observed rejection by a language tool. |
| Pinned authoring grammar | Manually compared with A.5/A.9/A.10/A.12–A.14 and Chapters 5/9/10/12/13/14/16. Used set enumerations, not unbounded comprehensions or invented inductive syntax. `open theorem` records expectations without marking them proved. Mechanical source acceptance remains unattempted. |
| Source-to-FOL boundary | No source translation or guard erasure. Source typing, resolution, core guards and provenance remain their owning issues. AST validity alone would not prove faithful parsing. |
| Status and scope discipline | Both `.miz` files are marked draft. No accepted manifest, proof badge, runtime adapter, CI framework or host-language semantic checker was added. #4 implementation and language acceptance remain separate milestones. |

One representation error was found during self-review and fixed: reusing variable-node tags as symbol-kind tags would make a variable code coincide with a registered head. Symbol identities now have two tags distinct from every AST tag. `VariableHeadInvalid` records that regression expectation. This was a manual finding, not a mechanically detected rejection. Ordinary pair/tag injectivity is still a proof obligation.

## Actual commands and results

Checks were performed on 2026-11-29. The temporary Python script below is local text-integrity review tooling, not project infrastructure or a substitute implementation of the mathematical semantics.

- `gh issue view 4 --repo aabaa/mizar-evo-formal --json number,title,body,state,url`: failed to connect to api.github.com in the sandbox. Connected GitHub `fetch_issue` read #4 in full; `fetch_issue_comments` returned no comments. `fetch_issue` confirmed prerequisite #2 closed as completed.
- `cat AGENTS.md README.md docs/architecture.md docs/roadmap.md docs/upstream-spec.md` and the contribution/layout/fragment/parser documents: read. `git log -5 --oneline` and `git rev-parse HEAD origin/main`: both refs were the base above; the worktree started clean on the requested branch.
- Read the pinned English chapters and Appendix A from the prior read-only review cache under `/tmp/issue-2-upstream-review`. A Python standard-library blob check compared nine relevant documents with the pinned tree's Git SHA-1 identities: all matched. No new upstream implementation behavior was used as an authority.
- `command -v mizar-evo mizar mizar-checker cargo` and a Python `shutil.which` check: none of the three Mizar names was found; only Cargo was present. No Mizar-evo acceptance command was run. A tool outside `PATH` has not been ruled out; no checker build or runtime capability probe was undertaken in this issue.
- `python3 /tmp/check_fol04.py`: text-integrity checks cover named definitions, earlier-only `fol_` references, unique labels, delimiter balance, 57 explicitly open expectations (37 beginning with negation), and documentation links/pinned blob identities. Passed for 74 named functor/predicate definitions (plus one record declaration), 57 assertions and all six changed documents, including 76 link targets. The first run exposed an overly strict whitespace pattern in this temporary script after line wrapping; that script was corrected and rerun successfully. This was not a language-tool failure. Four corruption controls exercise self-reference, unknown names, duplicate definitions and unmatched delimiters. This does not parse/type-check Mizar-evo or evaluate any of the 57 mathematical judgements.
- `git ls-remote origin refs/heads/main refs/heads/issue-4-fol-abstract-syntax`: remote main matched the base above; the topic branch did not exist.
- `git diff --check` and `git diff --cached --check`: passed; whitespace checks only. Staging/commit/push use the linked worktree's external Git metadata and the authorized topic branch; no main-branch update, PR creation or merge is part of the work.

## Owner handoff and unresolved obligations

Recipient: **aabaa, upstream language/processor owner**, through this branch's review report. No upstream issue/comment or other external message was sent. This extends #2's existing O2/core-input question; it is not a demonstrated upstream compiler defect and does not create a second task queue.

A minimal authoring probe for future mechanical acceptance is:

```mizar
definition
  let x, y be set;
  func PairProbe: pair_probe(x, y) -> set equals {{x}, {x, y}};
end;
```

Expected authority: [§10.3.1][functors] and [§13.4.1][terms] permit the nonrecursive functor and finite set enumerations. Actual observation: no pinned checker command/core dependency closure is configured here, so the probe and full files were **not submitted**; there is no observed accept/reject verdict. The owner needs to identify the canonical core artifact/assumptions for `set`, equality, membership, pairing and structure fields, and the checker revision/invocation that will check these files against that core. Do not guess module names or add assumptions to force acceptance. This blocks an acceptance claim, not mathematical drafting; an execution runtime is not a prerequisite for writing or checking these definitions.

Remaining mathematical obligations are finite-ordinal characterization and successor properties, graph/sequence and finite-range facts, pair/tag/constructor injectivity and disjointness, and equivalence of finite derivations with the independent inductive rules. All 57 open example assertions await mechanical checking/proof. Later binding/substitution (#5), semantics (#6), equality evidence (#7) and source correspondence are outside this change. No issue should be closed by treating these obligations as discharged.

## Assurance dimensions

- **Drafted:** `syntax.miz`, `examples.miz`, the independent formation rules and this review record. The definitions and examples requested by #4 exist.
- **Mechanically checked:** local text/dependency/blob/link/whitespace integrity only, at the scope described above. **No mechanically accepted Mizar-evo file.**
- **Executed:** repository inspection and local review commands only. No parser, Tracer, MVM, extraction, independent interpreter or ATP run; no example judgement was executed.
- **Proved:** nothing. The finite-witness argument is informal and relative to the stated mathematical background; no soundness, substitution, semantic or source theorem is claimed.

[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[terms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
