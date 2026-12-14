# Reviewed upstream specification

This is the Issue #2 pin, selected after the scope review recorded here on 2026-11-29. Dependency [#1](https://github.com/aabaa/mizar-evo-formal/issues/1) is completed; this branch starts at its merged bootstrap, `7a9374fa9db3aa563facf85dd1662442b716332a`.

| Input | Revision / authority |
| --- | --- |
| Repository | [aabaa/mizar-evo](https://github.com/aabaa/mizar-evo) |
| Specification commit | [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](https://github.com/aabaa/mizar-evo/commit/22d63fd0673b9b00e589ef4c363f67ca350277ec) |
| Commit date / subject | 2026-11-27; Merge pull request #4: Plan SMT theory integration and Oirase performance follow-ups |
| Commit root tree | `66a834ce653e86ebf4b8a3555feba0e67c6519fb` |
| Canonical specification directory | [`doc/spec/en/`][s00]; tree `f0f69cd0c10b9e5506a8ab85a8e58b53eb71be38` |
| Fragment / support matrix revision | [INIT-02/v1](supported-fragments.md), versioned with this repository's Git history |
| External parser inspection candidate | Same upstream commit, inspected as source only; no installed or executed toolchain selected |
| Independent reference implementation | None at this issue; no implementation revision or compiler-internal dependency introduced |

The [upstream language policy](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/README.md) makes English canonical and Japanese a companion. [Appendix A][aa] normalizes cross-chapter **grammar**; main chapters govern semantics, well-formedness, visibility, typing and verification. [Appendix B][ab] summarizes precedence; Chapters 10, 13 and 14 remain its normative definitions. Production source and design audits are capability evidence, never replacements for these authorities. Conflicts remain findings until the owner resolves them.

This review inventories all 24 chapters and Appendices A–E by topic and grammar correspondence. It examines the selected fragment's rules, the pre-elaboration API and documented runtime blockers. It is not a line-by-line specification consistency audit, an upstream conformance certification, or a claim that any mathematical definition has been checked.

## Reproducing the reference

Every upstream citation in this inventory contains the full commit ID. No floating branch or tag is an input. To obtain a separate, read-only review copy, use a new temporary directory (these are reproduction instructions, not commands executed in this review):

```sh
review_dir=$(mktemp -d /tmp/mizar-evo-spec.XXXXXX)
git -C "$review_dir" init
git -C "$review_dir" remote add origin https://github.com/aabaa/mizar-evo.git
git -C "$review_dir" fetch --depth=1 origin 22d63fd0673b9b00e589ef4c363f67ca350277ec
git -C "$review_dir" rev-parse 'FETCH_HEAD^{commit}'
git -C "$review_dir" rev-parse 'FETCH_HEAD:doc/spec/en'
git -C "$review_dir" show FETCH_HEAD:doc/spec/en/00.index.md
```

Expected commit and specification tree are in the table above. No upstream build or checkout modification is needed to review the documents. The GitHub commits, recursive Git tree and file-content APIs at that commit provide an alternative; that is the route actually used here.

## Versioning and change discipline

The [Issue #60 migration design](migration-assurance.md#authority-and-evidence)
distinguishes this pin, the frozen comparison baseline, processor #32's
correction and the reviewed delivery plan. The approved processor #33 draft
is a review input only. Adoption requires a separately authorized specification
and fragment revision. See [migration status](../README.md#migration) for
integration and admission.

A specification update changes this pin and the matrix revision together. Review changed grammar, semantic rules, exclusions and owner findings against the previous specification; identify which independent definitions and theorem obligations would change. Do not infer a language change from new production behavior.

A parser, adapter, checker or runtime update records its own commit/version and checks, even if the specification pin stays fixed. Future runs must identify exact source bytes, syntax-environment inputs, parser/adapter revisions and the independent implementation revision. The current parser candidate does not imply installation, adoption of its internal schema, or coverage of the whole language. Future changes follow the owning GitHub issues, not a second task queue in these documents.

## Actual review and checks

- `gh issue view 2 --repo aabaa/mizar-evo-formal`: failed to connect to api.github.com in the sandbox. Connected GitHub `fetch_issue` then read #2 in full, with no comments, and confirmed #1 closed as completed.
- `cat AGENTS.md README.md docs/architecture.md docs/roadmap.md` and the layout/contribution documents: read. `git rev-parse HEAD origin/main` returned the same bootstrap commit shown above; the starting worktree was clean on `issue-2-upstream-spec`.
- Connected GitHub GETs read the pinned commit, complete recursive tree (`truncated=false`), English specification files and selected parser/frontend/syntax source and design files. Temporary review copies live under `/tmp/issue-2-upstream-review`; no owner checkout was accessed.
- `python3 /tmp/issue-2-upstream-review/check_inventory.py`: passed. All 47 retrieved review files matched the pinned tree's Git blob SHA-1 values; all 24 chapter rows and five appendix entries were present. Six changed documents passed 79 link-target checks (local paths/headings and upstream blob paths/pins), reference-label checks and code-fence balance. Missing-file and floating-revision negative integrity controls were rejected. This temporary standard-library checker is review tooling, not project infrastructure or a language test.
- `git diff --check` and `git diff --cached --check`: passed after removing extra EOF blank lines found when the new files were first staged. Initial staging needed scoped sandbox escalation because this linked worktree's Git index is outside the writable worktree. These checks concern document integrity and traceability, not language acceptance; no external HTTP link crawl or upstream compilation was performed.

## Assurance and obligations

**Drafted:** the pin, chapter matrix, fragment boundaries, parser export proposal and owner handoff. No formal definitions, Tracer algorithms or host semantics changed.

**Mechanically checked:** only the document/blob/link integrity checks recorded above. No Mizar-evo artifact was submitted to a checker.

**Executed:** read-only repository/API inspection and local documentation validation commands only. No external parser, Tracer, MVM, extraction route, interpreter or ATP run.

**Proved:** nothing in this issue. No source-to-FOL correspondence, VC soundness, algorithm refinement or source-to-AST theorem is claimed.

The [parser boundary and owner findings](parser-boundary.md) record remaining ambiguities and upstream capability gates. They block the stated extensions or execution, not mathematical drafting against explicit assumptions. Foundation and binder definitions remain #4–#7; source judgments and soundness remain #8–#14; implementation, transport and source assurance remain their existing roadmap issues.

[s00]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/00.index.md
[aa]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[ab]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_b.operator_precedence.md
