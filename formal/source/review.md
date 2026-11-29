# Issue #8 self-review and audit handoff

Scope: **SRC-01/v1**, source syntax for **INIT-02/v1 S0**, Issue [#8](https://github.com/aabaa/mizar-evo-formal/issues/8). Branch: `issue-8-source-abstract-syntax`. Base: `f385fcff9cea258b6af2af192f8968ed5a0646fa`, merged #1–#6. Upstream specification and syntax-probe tool source stay **`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. No upstream source was changed or new language/tool revision selected. No core artifact, runtime, semantic adapter or verifier is selected by this work.

## Self-review protocol

[AGENTS.md](../../AGENTS.md) requires review against the independent specification, actual commands/results, fragment/revisions, obligations and blockers; [CONTRIBUTING.md](../../CONTRIBUTING.md) supplies the contribution/handoff requirements. No additional self-review checklist exists in this checkout. This is the implementer's self-review, **not the independent audit or an acceptance receipt**. The user authorizes a branch push followed by independent audit; no PR creation, issue closure or merge is part of this work.

Before implementation, read Issue #8 in full, dependencies #2 and #4 (both closed), repo instructions, README, architecture, roadmap, pin/inventory/parser records and the reviewed FOL/foundation interfaces. #4's owner comment confirms the merged draft interface and independent audit without proof claims. Read the pinned English specification, particularly A.2/A.3/A.4/A.13–A.16 and Chapters 2/3/4/13/14/15/16; Appendix B supplies the precedence cross-check. Production AST layout and successful parse grouping were not used as an oracle.

| Issue criterion / review question | Independent evidence and finding |
| --- | --- |
| Raw tokens and original source spans | `src_span`, `src_token`, `src_range`, `src_slice`, `src_tokens`: explicit source identity, natural half-open original byte offsets, exact token-byte partition, trivia/BOM preservation. Compared with Chapter 2/A.2. Classification, UTF-8 correctness and longest match remain source-correspondence obligations. |
| Initial fragment with chapter/grammar correspondence | [Formation table](README.md#occurrence-rows-and-formation-table) compared clause by clause with `src_core_shape` and `src_row`, and with A.4/A.13–A.16. `object`, single-variable explicit segments, all selected formula constructors, unmodified theorem/lemma roles, flat proof steps and justifications are represented. S0 deliberately requires parentheses around `iff`; upstream allows a single unparenthesized `iff`. |
| Binding and source identity | Ordered binder lists, explicit binder occurrences, theorem/body/proof distinction, written names, declaration and reference occurrences, and proof-step order retained. Manually traced distinct binder rows 2 and 13 in the complete proof fixture; no binder/name/premise resolution is performed. Same-scope/visibility checks remain #9/#16 obligations. |
| Independent stable unresolved input | Versioned `SrcInput`, independent set tags, occurrence rows, raw token references, parser-free origin and external revision provenance. No reflected `expr`, elaborated IDs or compiler schema is imported. Wire encoding and real syntax-environment snapshot validation remain #10/#18; byte strings are not falsely presented as authenticated core inputs. |
| Unsupported and ambiguity preservation | `Unsupported`, `Notation` and `Alternatives` have explicit sorts/details/children; the carrier retains them, the S0 subset refuses all of them. Alternatives permit overlapping spans but never shared child rows. Generic `is_assertion` is retained without type/attribute selection. Unknown kinds/versions and malformed structure are invalid, not implicit extensions. Lost alternatives require an unsupported/export failure. |
| Source/resolved/FOL boundary | The contract separates unresolved surface spelling and occurrences from later resolution/type identities and FOL variables/symbols. Neither inequality nor quantifiers are rewritten here. Guard/core assumptions from §14.7.5/§15.11 remain explicit. |
| Structural validation versus faithful parsing | `src_input`/`src_s0_input` are declarative structural predicates only; `Faithful` is a separately described, unimplemented/unproved research target, not an axiom or empty stub predicate. The deliberately unrelated NUL-byte/empty-tree fixture shows why structure does not certify a source parse. |
| Parser-independent positive/negative examples | Two complete hand-authored source/AST tables, four formal fixture constructors and **66 explicitly open expectations** cover positive shapes, spans/tokens, invalid carriers, rejected recovery/diagnostics/unknown versions, unsupported notation/alternatives and the assurance boundary. No parser is needed to write or consume the mathematical fixtures. Source controls independently exercise clean, invalid and excluded syntax. |
| Scope/status discipline | **81 named definitions plus one record** in `syntax.miz`; four fixture definitions in `examples.miz`. No host semantics, Tracer implementation, parser adapter, proof acceptance manifest, new CI/framework, upstream modification or runtime requirement. All mathematical examples remain open. |

Self-review/probing found and corrected two authoring problems: `snapshot` is reserved by A.2, so the local variable is now `snapshot_bytes`; the example file needed an explicit direct FOL import for the syntax launcher's lexical provider (it does not resolve re-exports). Temporary prefix-localization copies then became clean. These were local drafting/import errors, not new upstream gaps. Review also made source-length naturalness explicit, retained unsupported carriers in restricted justification slots, excluded opaque raw chunks from S0, added malformed anchor/orphan/sort examples and documented the deliberate narrower `iff` selection.

## Actual commands and results

Checks ran on 2026-11-29, separately from implementation. Tools: Rust `1.99.1 (58cf8f9c3 2026-10-13)`, Cargo `1.99.1 (5f94df478 2026-08-27)` as in the existing capability environment. All builds, copied inputs and temporary review scripts/variants remain under `/tmp`; no project build infrastructure was introduced.

- `gh issue view 8 --repo aabaa/mizar-evo-formal` initially failed to connect in the sandbox; the read with scoped network escalation succeeded, as did reads of #2/#4 and #4's comment. Issue #8 had no comments. Read repository instructions and reference files as listed above.
- `git rev-parse HEAD origin/main`: both were the base above. Starting worktree was clean on the requested branch. `git ls-remote origin refs/heads/main refs/heads/issue-8-source-abstract-syntax` confirmed the remote main base and no prior remote topic branch.
- Read the pinned specification from the existing isolated `/tmp/issue-3-upstream-pin` archive. `python3 /tmp/check_src08.py` matched **765 pinned Git blobs** against #2's cached tree, covering all present `crates/`, `doc/spec/`, `Cargo.toml` and `Cargo.lock` inputs. No owner/upstream checkout was edited.
- The same temporary standard-library script passed earlier-only/known-definition references, unique labels, balanced delimiters and **829 declared/call arity occurrences** across FOL, library and source dependencies: **185 named definitions** including dependencies; **66 open source expectations**. Deliberate self-reference, unknown-reference and duplicate-definition text corruptions were rejected. These are text-integrity tests, not language typing or evaluations of mathematical predicates.
- Built the unchanged [syntax launcher](../../tests/capabilities/parse.rs) through `/tmp/issue-8-probe/Cargo.toml`, depending on pinned `mizar-frontend`, `mizar-session`, `mizar-lexer`. `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-8-probe/Cargo.toml`: exit 0. Dependency version/source/checksum identities match the pinned lock; unused/dev dependencies are omitted. Only isolated package `src01-syntax-probe 0.0.0` is added. No parser source was patched.

The final unchanged-byte input command exited 0 because its **rejection and clean-control expectations** were met, not because formal sources were accepted. `/tmp/issue-8-input/src/` contains byte-identical copies of `formal/` and `tests/`; edition is `2026`, direct-import lexical summaries use the existing launcher, no additional implicit core summary is supplied. Imported source acceptance is not checked. Output is in `/tmp/issue-8-authored-syntax.log`.

```sh
/tmp/issue-3-upstream-pin/target/debug/src01-syntax-probe /tmp/issue-8-input \
  reject formal/source/syntax.miz \
  reject formal/source/examples.miz \
  clean tests/source/s0.miz \
  clean tests/source/unsupported.miz \
  reject tests/source/invalid_iff.miz \
  reject tests/source/invalid_formula.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz
```

| Input | AST | Diagnostics | Recovered nodes | Result |
| --- | --- | --- | --- | --- |
| Authored `formal/source/syntax.miz` | present | 49 | 46 | Rejected; no source acceptance |
| Authored `formal/source/examples.miz` | present | 153 | 165 | Rejected; none of 66 expectations evaluated |
| `tests/source/s0.miz` | present | 0 | 0 | External syntax-clean candidates only |
| `tests/source/unsupported.miz` | present | 0 | 0 | External syntax-clean; still outside independent S0 scope |
| `tests/source/invalid_iff.miz` | present | 1 | 0 | Syntax rejected; diagnostics alone must block translation |
| `tests/source/invalid_formula.miz` | present | 2 | 2 | Syntax rejected with recovery |
| Existing prefix-predicate control | present | 0 | 0 | Clean control |
| Existing parenthesized-predicate control | present | 2 | 2 | Rejected control, unchanged L2 |

For **localization only**, `/tmp/check_src08.py` changed ordinary predicate applications in separate copies to the old prefix term-list form, retaining definition heads and all other syntax. This command exited 0, with **zero diagnostics/zero recovered nodes for both files**, in `/tmp/issue-8-prefix-syntax.log`:

```sh
/tmp/issue-3-upstream-pin/target/debug/src01-syntax-probe /tmp/issue-8-prefix \
  clean formal/source/syntax.miz \
  clean formal/source/examples.miz
```

These copies are not the authored sources or a repin. Clean parsing with unchecked imports is not typing, execution or proof. No Algorithm, mathematical expectation, resolver, translator, runtime, VC generator or ATP was run. Syntax diagnostics alone do not rule out errors hidden by recovery or unresolved dependencies.

`python3 /tmp/check_src08_docs.py` passed **142** local/upstream link targets and heading anchors, fixed-revision citations, reference labels, fences, hand-authored fixture byte offsets (7/84 raw chunks and 5/38 node-table rows) and exact input-copy checks; missing-file/floating-pin negative integrity controls are included. `git diff --check` and staged whitespace checks cover the change. These checks validate document/text integrity only; they do not evaluate the AST predicates. Final commit/push is restricted to the authorized topic branch.

## Owner handoff and remaining obligations

Recipient: **aabaa, upstream language/processor owner**, through this branch's audit report. No upstream issue/comment or external message was sent. No new compiler defect is claimed. Existing GitHub issues remain the sole task queue.

| Finding / minimal case | Authority, observation and owner disposition |
| --- | --- |
| **L2, unchanged: authored predicate notation** | Existing [prefix](../../tests/capabilities/predicate_prefix.miz) versus [parenthesized](../../tests/capabilities/invalid_predicate_call.miz) controls reproduce clean 0/0 versus rejected 2/2 at the pin. [A.9][grammar] has the old term-list notation; the owner-approved [PRED-ARG-PARENS direction][parens] remains planned, with grammar/compatibility review pending. Both new files reject; temporary prefix copies are clean. Owner must finish/select the grammar/tool revision before mechanical authored-source acceptance; no extension or repin is implemented here. |
| **O2/L3/L4, unchanged: actual core/dependency closure** | `theorem T: contradiction;` is legal syntax and an unproved obligation; `theorem EqRefl: for x being object holds x = x;` additionally needs explicit core/type/equality inputs under §14.7.5 and §3.7. Hand fixtures identify syntax inputs without inventing a semantic core. Owner to identify canonical core/artifacts and whole-file checker/dependency invocation. No type-check attempt is disguised as unavailable runtime. |
| **O3, unchanged: export sufficiency** | `x is A` and a shadowable dotted surface need generic notation or all required syntax alternatives (A.14/§14.2, §2.5.3). The independent carriers are drafted, but no adapter export was implemented or alternative-preservation claim tested. Owner/#18 must select a public pre-elaboration route; unavailable alternatives must yield unsupported/export failure. No elaborated output may fill the gap. |

Open mathematical obligations: all 66 expectations; the FOL/LIB substrate's ordinal, pair/tag, byte/addition and finite-sequence facts; injectivity/disjointness of source constructors; rooted-tree/unique-ownership consequences; span and byte-partition properties; future validator refinement. The source-to-AST `Faithful` relation remains unimplemented/unproved (#15); initial external trust stays explicit (#18). Name resolution, scope/type/core checks (#9), source interpretation and FOL/proof-context correspondence (#11–#14), Tracer (#16), wire/runtime selection (#10/#18) and execution are outside this change. No issue should be closed by treating these obligations as discharged.

- **Drafted:** independent source definitions/input contract, chapter/grammar mapping, parser-free fixtures, 66 open expectations and source control designs.
- **Mechanically checked:** recorded blob/text/link/whitespace checks and bounded syntax observations only. **Both authored formal files reject; neither is mechanically accepted/type checked.**
- **Executed:** local review/build and pinned external syntax-probe software only. No independent AST validator, Tracer or Mizar-evo Algorithm/runtime execution.
- **Proved:** nothing. No AST well-formedness example, source-to-AST relation, translation, semantic theorem or soundness result is proved.

[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[parens]: https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md
