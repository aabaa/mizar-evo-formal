# Issue #15 implementer self-review and audit handoff

2026-12-01, branch `issue-15-source-ast-parsing`, clean requested base
`f1d311b03fbdb05f5bc97fa0d4a67ea8f6d4b7e9` (merged #24 ASSURE-02 work).
Scope: **TR-02/P0**, the strict closed-formula subset of unchanged S0.
Specification and parser source remain
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. No upstream or other worktree
source, existing formal definition, host implementation or pin is changed.

## Protocol and route review

Read Issue #15's complete body and all comments (none), including its
HOST-01 B1/N1 amendment. `gh issue view 15 --repo aabaa/mizar-evo-formal
--comments` failed sandbox networking; scoped invocation returned an empty
body. Connected GitHub `fetch_issue` and `fetch_issue_comments` supplied the
complete issue/empty thread. Read prerequisite #3/#8/#10 bodies and confirmed
all closed/completed. Read AGENTS.md, README.md, architecture, roadmap,
CONTRIBUTING.md, upstream pin, parser-boundary findings, independent SRC-01
contracts, HOST-01 code/tests/review and ASSURE-02 status.

Applied the repository self-review protocol in
[AGENTS.md](../../AGENTS.md) and [CONTRIBUTING.md](../../CONTRIBUTING.md):
review against the independent pinned specification, retain invalid controls,
report revisions/actual commands/results, and distinguish drafting, checking,
execution and proof. There is no additional repository checklist. This is
implementer self-review, **not independent audit or owner acceptance**.
Independent review of the route decision and this exact branch head follows
push. No sub-agent, PR creation/comment, issue update/closure, upstream message,
upstream modification or merge is part of this handoff.

Recorded [the route comparison and selection](../../docs/parsing-route.md)
**before writing the implementation**. Certificate checking reuses independent
AST fields plus an untrusted ordered yield map; it avoids independent parse
search, AST construction and error-recovery implementation. A bounded checker
can check the original bytes, exact grammar/grouping and every occurrence
without changing the external parser. No full-language cost advantage or
existing upstream certificate producer is asserted. The independent-parser
alternative remains documented. The selected implementation is three pure
Mizar-evo Algorithms, not host semantic code.

Reviewed pinned Chapter 2 §§2.1–2.6/2.9–2.10, Chapter 14's connective and
§14.6 precedence rules, Chapter 16 §§16.1–16.2, Appendix A compilation units/
A.14/A.16 and Appendix B's formula/parenthesis rules, using the retained
read-only pin archive. Authority links are in the route decision; production
output is only comparison evidence. Uppercase-initial labels, layout
restrictions and fully parenthesized binaries are **support restrictions**,
not new language rules. Existing Chapter 2/20 string conflict and notation
ambiguities are retained outside P0. No semantic core is invented.

## Changes and independent review

| Boundary | Implementer review / limit |
| --- | --- |
| Original bytes / lexical soundness | `src_tokens` supplies exact partition/slices; `pc_lexical_token` independently checks every class and spelling plus original-byte word continuation. No exported comment/layout flag is trusted. The hidden-all-as-Space and `notcontradiction` candidates are structurally plausible but fail lexical checks. P0 has identity coordinates only; wider maps remain hypotheses. |
| Grammar / intended grouping | Exact ordered yields for every row, byte endpoints and direct binary-parenthesis constraint implement the selected grammar. Negation cannot capture a bare binary. The injected HOST-01 mutation actually preserves byte equality/complete consumption while changing grouping. P0's rejection is drafted, not executed. |
| Occurrence and punctuation coverage | Root equals the complete strictly ordered code inventory. Item rules retain colon/semicolon use despite omitted AST anchors; child yields concatenate with multiplicity. Structural unique-parent/connectedness and local rules jointly address missing/duplicated written items and children. Checking root coverage alone would be insufficient. |
| Export completeness / sharing | The mathematical development states separate source-to-export and export-to-AST legs; occurrence paths retain child slots. Inventory edges and transparent wrappers require explicit justification, shared internal graphs unfold to occurrences, and unrelated cache rows need an irrelevance argument. No blanket ban on sharing or range-as-consumption shortcut. All general completeness/refinement remains open. |
| Authenticity / execution | Caller-frozen bytes/ID/environment are checked. P0's profile code is an external authentic-profile premise, not a trusted flag minted by the adapter. Full invocation/codec/build association remains external. Executed binary digest and observed local source digest are reported separately. |
| Unsupported / diagnostics | P0 excludes imports/notation/alternatives, comments/BOM/CRLF/Unicode, lower-initial labels, proofs, terms/quantifiers and unparenthesized binaries. Unknown rule, non-P0 class or bad witness refuses; diagnostics/recovery and malformed graph/domain refuse. Refusal establishes no source-invalidity theorem. |
| Refinement / proofs | Mathematical `pc_rule` and Algorithm branches compared independently against pinned grammar. Local helper promises success soundness; valid-global-certificate checking completeness is separate. Five auxiliary targets and P1–P9 remain open. No ATP result, differential agreement or syntax observation discharges them. |

Self-review corrected reserved-word local variables (`left`/`right`) exposed
by the first probe, changed an overstrong local iff contract to success
soundness (a local helper does not assume already-correct child certificates),
and made arithmetic/sequence projections/concatenation explicitly total with
malformed defaults. Exact structural/map/sequence gates prevent these defaults
from granting public success. Reviewed all normal-result branches, item
semicolon/Missing association, root layout bounds, empty source, source and
environment binding, all child-sort/anchor gates inherited from SRC-01, and
all loop/data requirements. Existence/refinement of finite primitives and
loop invariants/variants are proof obligations, not assumed runtime features.

## Actual commands and observations

Temporary manifests, integrity scripts, verbatim source copies, separate
prefix-localization variants and logs are under `/tmp`. No new repository
build system, interpreter, parser, runtime codec or acceptance runner is added.

- `python3 /tmp/issue15_checks.py`: **765 pinned crate/spec/build-input blobs**
  match read-only `git -C /home/nakasho/mizar-evo ls-tree -rz PIN` Git object
  IDs. Five new Mizar files pass known-name/direct-import/delimiter and
  **2,812 call-arity text checks**. Verbatim authored copies are refreshed under
  `/tmp/issue-15-input/src`; separate prefix copies under
  `/tmp/issue-15-prefix/src` change predicate *applications* only. These text
  checks are not parsing/type checking or Algorithm execution.
- External syntax probe uses unchanged `tests/capabilities/parse.rs`, with
  path dependencies frontend/session/lexer under `/tmp/issue-3-upstream-pin`.
  `/tmp/issue-15-probe/Cargo.lock` was seeded from the pin; the first offline
  build adds only `tr02-syntax-probe 0.0.0`, with retained dependency identities
  unchanged. `CARGO_TARGET_DIR=/tmp/issue-15-target cargo build --offline
  --manifest-path /tmp/issue-15-probe/Cargo.toml` and subsequent `--locked`
  build: **exit 0**.
- The old HOST-01 manifest points to the removed issue-18 worktree; attempting
  its documented build failed `can't find bin host01-syntax`. Created a fresh
  `/tmp/issue-15-host-build/Cargo.toml` pointing to this worktree's unchanged
  `host/parser/main.rs`, seeded the existing pinned launcher lock, and ran
  `CARGO_TARGET_DIR=/tmp/issue-15-target cargo build --offline --locked
  --manifest-path /tmp/issue-15-host-build/Cargo.toml`: **exit 0**. No upstream
  source or dependency version changed.
- Ran the actual `/tmp/issue-15-target/debug/tr02-syntax-probe` on all five
  authored files (`observe`) plus the four capability controls, for both
  source-copy roots. Both commands **exit 0** because `observe` is not an
  acceptance oracle. Exact final syntax observations are below; imports,
  core/dependency closure, typing, proofs and executable bindings are unchecked.

| File | Authored diagnostics / recovered | Separate prefix diagnostics / recovered |
| --- | --- | --- |
| `formal/source/parsing.miz` | 45 / 44 (reject) | 0 / 0 |
| `formal/source/parsing_lemmas.miz` | 22 / 18 (reject) | 0 / 0 |
| `tracer/parsing.miz` | 54 / 34 (reject) | 3 / 0 (reject) |
| `tests/parsing/fixtures.miz` | 0 / 0 | 0 / 0 |
| `tests/parsing/checking.miz` | 11 / 12 (reject) | 0 / 0 |

The checker prefix diagnostics are two lexical `ScopeSkeleton(MissingEnd)`
and one consequent `DuplicateBindingName`, at quantified contract headers.
The unchanged minimal `quantified_contract.miz` reproduces `MissingEnd` at
310..310 (1/0), independently of pending predicate parentheses. The unchanged
valid prefix control is 0/0; invalid predicate call is 2/2; invalid return is
1/0. No temporary variant is committed or promoted to authored acceptance.
Logs: `/tmp/issue15-{input,prefix}-syntax.log`. The first draft's reserved-name
errors were corrected and the exact final bytes rerun; they are not blamed on
upstream. Authored acceptance remains blocked by the known notation/header
capabilities and may hide further type/proof errors.

- With `HOST01_LAUNCHER=/tmp/issue-15-target/debug/host01-syntax`, its actual
  SHA-256 in `HOST01_LAUNCHER_SHA256`, and `PYTHONDONTWRITEBYTECODE=1`:
  `python3 -m unittest discover -s tests/host -v`: **25 pass, no skips**;
  `python3 -m unittest discover -s tests/parsing -v`: **4 pass, no skips**.
  Logs `/tmp/issue15-{host,candidate}-tests.log`. New tests cover exact full
  hand tables, invalid source, wider supported-by-host/outside-P0 cases and
  injected wrong grouping. The corruption is an injected export, **not an
  observed upstream misparse**. No Python certificate checker is supplied.
- `python3 /tmp/issue15_docs_checks.py`: **12 documents / 224 local
  link/anchor checks**, pinned upstream links, fences/whitespace, both seeded
  lock identities and the three checker/two test/six control/five target
  inventory checks pass. `git diff --check` and `git diff --cached --check`
  pass. Final staged delta reviewed against the independent grammar/contracts;
  no existing semantic or host implementation was changed. Default staging
  could not create the linked Git index lock outside this writable worktree;
  scoped sandbox access staged the reviewed files successfully.
- Tool versions: Python `3.12.3`, rustc `1.99.1 (58cf8f9c3 2026-10-13)`,
  Cargo `1.99.1 (5f94df478 2026-08-27)`, Linux/POSIX.

| Artifact | Actual SHA-256 identity |
| --- | --- |
| Executed fresh launcher binary | `aca33b75c81e1b0557d95cc91de00a7af630bdf88c15ba70811d2b583aa3c396` |
| Observed unchanged local `host/parser/main.rs` | `7a1cb39c34d0d290d7705eda86147f9f06d7c3a49d7714c0009e33dae6c349dd` |
| Unchanged `host/syntax_adapter.py` | `b6c1ea47990099baea5e36c5630c3365ffcc43ae7c63acd46b24b4e335a94f4a` |

The source digest identifies only the local file read. Recorded build commands
are local observations, not authenticated/reproducible toolchain provenance;
a binary digest does not establish compiler/source correspondence.

## Status and remaining gates

**Drafted:** reviewed-by-implementer route decision, P0 certificate relations,
three checker Algorithms/contracts, five open auxiliary targets, two test
Algorithms/19 comparisons, six open controls, and precise HOST-01
source/export/AST correspondence/trust hypotheses.

**Mechanically checked:** text/blob/link/lock/whitespace integrity, pinned
launcher compilation, syntax observations above, and the Python tests. Four
of five authored Mizar files reject; the fixture file is syntax-clean with
unchecked imports. No definition, contract or proof is mechanically accepted.

**Executed:** external frontend/parser, syntax adapter, OS test processes and
integrity tooling only. No certificate Algorithm, Tracer, Translation Checker,
VC generator, semantic test or proof was executed.

**Proved:** nothing. All P1–P9 targets, auxiliary lemmas and test expectations
remain open. Predicate-parentheses/quantified-header capability, executable
finite byte/collection/library bindings, checked dependency/core/type closure,
normal-return refinement, runtime/codec/authentication, general notation/maps/
alternatives/export correspondence and producer completeness remain blocked,
open or outside the supported fragment as specified. The existing parser,
exporter and adapter remain explicitly trusted. Issue #15's verification and
independent route-review milestones are incomplete; no issue closure or
source-text/end-to-end assurance is claimed. Push is an audit handoff only.
