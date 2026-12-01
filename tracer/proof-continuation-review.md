# Issue #56 capability check and self-review

2026-12-01, branch `issue-56-assure-proof-continuation`, base
`f1d311b03fbdb05f5bc97fa0d4a67ea8f6d4b7e9` (merged PR #55).
**The requested mechanical refinement milestone is blocked and incomplete.**
This report records the attempted entry into proof checking and corrects the
current documentation's stale ownership references. It adds no contracts,
proof statements, proof bodies, definitions or implementation infrastructure.
The 55 contracts and two derivations remain unaccepted drafts.

## Scope, authority and dependency check

Read [Issue #56](https://github.com/aabaa/mizar-evo-formal/issues/56) in full
(zero comments), dependency bodies #17/#19/#22/#23/#24, all five #24 comments,
and the #37/#39/#40 prerequisite issues. #17/#19/#22 closed their draft
deliveries; #23/#39/#40 remain open. The owner-directed closure of #24 transfers
its original proof criteria to #56; it supplies no checked prerequisite.
Read AGENTS.md, README.md, architecture, roadmap, CONTRIBUTING.md, the
[reviewed refinement plan](refinement.md), [round-2 controls](../tests/tracer/refinement.md)
and historical [self-review](refinement-review.md).

The fragment remains ASSURE-02/v1 over TR-03–06: unresolved S0 ASTs,
reviewed resolved registration/definition records, initialized scalar blocks
and the conservative identity-aligned Checker. The specification and selected
tool source pin remain `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
Reviewed pinned [Chapter 16 §§16.1–2][proofs] (proof/status dependencies),
[Chapter 20 §§20.1/20.4/20.5][algorithms] (contracts and invariants), and
[Appendix A][grammar] against the existing independent judgments. Production
behavior is capability evidence, not the specification.

The S0 logical-rule entry was inspected first: `TvGoalRuleSound` and
`TvLocalRuleSound` depend on the independent semantic tables and whole-sequent
closure. `ModelValueExistsUnique` and `TrSequentClosureCorrect` remain open;
the Boolean equations must relate actual semantic traces, not assume a
syntactic conjunction has its intended meaning. The finite-data entry likewise
needs #39's open `PlanPairInjective`, `PlanGraphLookup` and sequence lemmas.
#40's closure targets remain open and are reused rather than duplicated.
The actual prerequisite files also reject syntax, as measured below.
No supported checked slice of these existing interfaces was established.
This finding concerns their current acceptance and dependencies; it is not a
claim that mathematical proof checking requires MVM or that no smaller
upstream theorem can be checked.

## Actual checks

The initial sandboxed `gh issue view 56 --repo aabaa/mizar-evo-formal
--comments` failed to connect. Its scoped-network retry exited 0 without
output; connected GitHub `fetch_issue` and `fetch_issue_comments` supplied
the complete body and confirmed zero comments. Connected GitHub read current
upstream main at `72436f8a808a9f03924b5f41506a5bba4ae4156f`.
That commit changes only `doc/design/todo.md` and records
FORMAL-QUANTIFIED-CONTRACT-SCOPE; it contains no frontend fix.

Compared retained review archives under `/tmp/issue-3-upstream-pin` and
`/tmp/issue24-round2-current-upstream`: all 765 crate/specification/manifest/lock
blobs checked against the Issue #2 Git-tree metadata match the historical pin
and are byte-identical in the current archive. The launcher remains this
worktree's unchanged `tests/capabilities/parse.rs`. Fresh isolated manifests
under `/tmp/issue56-{pin,current}-probe` use package
`assure02-syntax-probe 0.0.0` and the three respective path dependencies
`mizar-frontend`, `mizar-session`, `mizar-lexer`. Locks are copied from the
previous pinned probe; dependency identities/checksums are checked against the
upstream lock: all 31 dependency name/version/source/checksum identities match;
only the launcher identity is added. No upstream source is edited or
specification repinned.
Tools: `rustc 1.99.1 (58cf8f9c3 2026-10-13)`,
`cargo 1.99.1 (5f94df478 2026-08-27)`.

```sh
CARGO_TARGET_DIR=/tmp/issue56-pin-target cargo build --offline --locked --manifest-path /tmp/issue56-pin-probe/Cargo.toml
CARGO_TARGET_DIR=/tmp/issue56-current-target cargo build --offline --locked --manifest-path /tmp/issue56-current-probe/Cargo.toml
```

Both builds exit 0. The manifest/lock preparation follows the existing
[capability reproduction instructions](../tests/capabilities/README.md#reproduce-the-checks),
with the paths and package name above. Verbatim `formal/`, `tracer/`, `tests/`
copies are under `/tmp/issue56-input/src`; all 28 submitted files' SHA-256
values match the worktree (`/tmp/issue56-syntax-inputs.json`). No prefix
transformation, extra `end`, suppressed diagnostics or elaborated AST is used.
The following is the submitted file selection and invocation, run from the
worktree root after preparing those copies and builds:

```python
from pathlib import Path
import subprocess

files = sorted(str(p) for p in Path('tracer').glob('*.miz')) + [
    'formal/refinement_lemmas.miz', 'formal/validation_lemmas.miz',
    'tests/tracer/refinement.miz', 'formal/foundation/collections.miz',
    'formal/foundation/collection_lemmas.miz', 'formal/fol/syntax.miz',
    'formal/fol/semantics.miz', 'formal/fol/semantics_lemmas.miz',
    'formal/source/type_registration_lemmas.miz',
]
for profile in ('pin', 'current'):
    cmd = [f'/tmp/issue56-{profile}-target/debug/assure02-syntax-probe',
           '/tmp/issue56-input']
    for name in files:
        cmd += ['reject', name]
    cmd += ['clean', 'tests/capabilities/predicate_prefix.miz']
    for name in ('invalid_predicate_call', 'invalid_return', 'quantified_contract'):
        cmd += ['reject', f'tests/capabilities/{name}.miz']
    result = subprocess.run(cmd, text=True, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT)
    Path(f'/tmp/issue56-{profile}-syntax.log').write_text(result.stdout)
    assert result.returncode == 0
```

Both invocations exit 0 **because the rejection expectations were met**.
Full diagnostic output is identical across profiles. Every file has an AST;
none of the following rejections is acceptance despite that AST.

| Authored inputs (same results on both profiles) | Diagnostics / recovered nodes |
| --- | --- |
| All 15 `tracer/*.miz` plus the three refinement/validation/control files | All 18 reject; no checked contract or proof |
| `formal/refinement_lemmas.miz` | 27 / 23 |
| `formal/validation_lemmas.miz` | 58 / 56 |
| `formal/foundation/collections.miz` | 24 / 24 |
| `formal/foundation/collection_lemmas.miz` | 66 / 57 |
| `formal/fol/syntax.miz` | 38 / 36 |
| `formal/fol/semantics.miz` | 61 / 57 |
| `formal/fol/semantics_lemmas.miz` | 40 / 39 |
| `formal/source/type_registration_lemmas.miz` | 87 / 78 |
| Valid prefix control | 0 / 0 |
| Predicate-call extension control | 2 / 2 |
| Invalid return control | 1 / 0 |
| Specification-permitted quantified-contract reproducer | 1 / 0 |

The last diagnostic is exactly `Lexing(ScopeSkeleton(MissingEnd))`, byte range
`310..310`, message ``missing `end` for lexical scope block``. The unchanged
[fixture](../tests/capabilities/quantified_contract.miz) SHA-256 is
`ce6c76f059b05f7df8bc5d2dc83f1cfa52a53367b0f257e733d499fdc7909d6c`.
It is a capability failure distinct from predicate parentheses and the two
invalid syntax controls. The existing upstream triage already carries it;
no duplicate upstream task or upstream modification is made.

These are syntax-only observations with lexical import summaries. Actual
dependency/core/library/type/proof acceptance was not reached. The existing
two derivations' dependencies cannot be promoted from `open` by citing them:
Chapter 16's status rules retain that distinction. A clean transformed copy,
an ATP answer or passing upstream corpus would not discharge these proofs.

## Self-review and remaining obligations

Followed AGENTS.md/CONTRIBUTING.md's implementer self-review against the
independent specification. The documentation delta corrects only current
proof ownership/status; the historical PR #55 review remains historical.
Compared all 106 tracked `.miz` files' bytes with the base, including all 55 Algorithm
bodies, both derivations and all existing controls: unchanged. Checked changed
Markdown links (five documents, 145 links), pinned citations, fences and
whitespace, and `git diff --check`.
There is no independent audit or acceptance receipt for this branch yet.

All #56 obligations remain open, including recursive forest/prefix and exact
node/derivation/VC correspondence, fresh-ID history and immutable snapshots,
actual S0/resolved generation input/output correspondence, exact staged request
and P/R invocation association, success/fatal refinement and stage-local
transfer. The [reviewed plan](refinement.md) and #56 remain their authoritative
scope; #26's substantive refinement requirement is preserved. No new task
queue, dispatch gate, optimization or repeated contract milestone is added.

The immediate mechanical blockers are authored grammar and the unchecked
foundation/FOL/library/proof prerequisites. Runtime/codec, finite executable
bindings, record/set correspondence, authentication, genuine complete P export,
actual P stage validity and faithful source-to-AST (#15) remain separate.
No unavailable runtime is used as a reason to defer mathematical proof.
Upstream fixes and an explicitly reviewed tool/library profile are required
before claiming actual acceptance; upstream changes are outside this task's
authorization. The proof milestone is not closed by this report.

**Drafted:** the inherited contracts and derivations only; no new formal work.
**Mechanically checked:** blob/input integrity, probe builds, syntax rejection
and documentation integrity only. **Executed:** those commands, with valid
and invalid syntax controls; no semantic Tracer/Checker run. **Proved:** nothing.
Branch push is the handoff for independent audit; no PR, owner comment or merge.

[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[algorithms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
