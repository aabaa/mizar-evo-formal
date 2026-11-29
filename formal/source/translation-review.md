# Issue #14 round 1 self-review and independent audit handoff

Scope: **SRC-06/v1**, PR [#42](https://github.com/aabaa/mizar-evo-formal/pull/42), branch `issue-14-source-fol-translation`. Fix input: the owner's [REQUEST CHANGES, B1/B2](https://github.com/aabaa/mizar-evo-formal/pull/42#issuecomment-7256558894) on **`f2aa9727d5634bf2675a38ef40f773260e289f42`**. The earlier audit/receipt applies to that old head only and is superseded for this revision. This document is an author self-review, not independent approval or proof.

Specification and syntax tool remain **`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. D2 remains the separate owner decision at **`589d2b234e858744c419ffa152bf45c3a57c0aa9`**, not a repin. Conditional definitions, new source syntax and unsupported proof strategies stay outside this milestone. No upstream changes, host semantic code, proof search, executable Tracer or acceptance producer is added.

## Review input and governing interfaces

Read AGENTS.md, README.md, docs/architecture.md, docs/roadmap.md and CONTRIBUTING.md before editing. Connected GitHub reads supplied Issue #14, its empty comment list, PR #42's body and exact owner comment, and the complete bodies/states of dependencies #5/#6/#8/#9/#11/#12 (all closed). Their reviewed draft interfaces and unproved obligations remain the dependency boundary; issue closure does not imply mechanical proof.

Reviewed the existing independent FOL, source, type/registration, definition and translation interfaces and the pinned specification. In particular, pinned **§7.8** requires full normalized mode-RHS inhabitation; **§17.3.4** requires evidence at the value-introducing/assuming point in item order, including attributed parameters and returns. Source order is measured at declaration, not a later use. The existing [authority table](translation.md#authority-and-fragment) and unchanged S0/SRC-03/SRC-04 support boundaries still govern.

## Changes against B1 and B2

| Owner finding | Revised mathematical specification and open cases |
| --- | --- |
| B1: arbitrary premises and staged sufficiency | New [staged_origins.miz](staged_origins.miz) defines finite event signatures, exact full lexical contexts, four premise origins, original provenance, exact premise/support projection, finite source-ordered origin derivation and extension schedule. Every earlier row is checked, and an earlier claim retains all applicable assumptions/guards and full support. `tr_staged_reference` checks every definition edge against introduction gates; schedule/ledger shape alone cannot license one. No future symbol, false-premise wrapper or context laundering is admitted by the complete judgment. |
| B1: explicit sufficiency hypotheses | `TrStagedObligationsSuffice` states authentication of the exact request/row graph and exact static receipts, justified core/import meanings, complete staged derivation, and independent sequent validity. It targets existence of a reduct-preserving model path and contextual claim truth on every such path. Closed/source-claim corollaries compose with independent source interpretation. Authentication and validity remain external hypotheses, not generated acceptance. |
| B1: fixtures | Open false existential-registration and false mode-goal fixtures use an explicit model: `false -> goal` is valid, but the false premise has no origin. A complete positive two-row staged dependency and a declaration/extension trace retain full support. Context-loss and lexical-origin negatives cover guards/assumptions. |
| B2: three availability boundaries | `TrDeclarationSite` freezes declaration event, original source origin, visible inputs and position map. Goal IDs bind the actual full declaration, old signature, snapshot, goal kind and original event provenance. Declaration-time type/static support precedes declaration; each introduction goal and its dependencies precede the extension; later use requires the exact existing edge and cannot mutate the snapshot. |
| B2: full-type keys and examples | `tr_definition_types` checks parameter/return/mode-RHS support at `L.declaration_event` with declaration visibility/order. Three isolated negative role gates refuse the only matching registration placed after declaration, even if before use. The positive earlier-registration case remains conditional with support `{0}`. Static direct claims require closed contexts; introduction rows retain exactly their type/static side support. |
| Consistency and boundaries | [translation.md](translation.md), [parser-free traces](translation-fixtures.md), examples/targets and current overview documents agree. Accepted registration activation/definition release, exact S0 proof leaves/citations/closure and the production-to-reference implication direction are unchanged. No source-to-record adapter, general theorem-export adapter or new syntax support is claimed. |

The whole-stage support policy deliberately carries all earlier extension supports, including unused definitions. This is exact relative to the chosen signature-stage dependency, not a minimal symbol slice. Equal formula premises can retain several distinct origin witnesses; their supports cannot disappear through set deduplication. Source authentication covers complete `(F,U,O)` data, including row coverage, source order, identities, contexts, direct side-condition selection and immutable snapshots. Static authentication asserts typing/definedness under exact prerequisite IDs, never pending correctness. These external boundaries do not replace the origin derivation now specified mathematically here.

## Actual commands and results

Checks on 2026-11-29. Review scripts, syntax copies and logs are temporary files under `/tmp`, not project infrastructure. No mathematical judgment or negative expectation was executed. The existing probe binary was reused; this round did not rebuild Cargo or change upstream files.

- `git status --short`, `git branch --show-current`, `git rev-parse HEAD`: clean starting tree on the requested branch at the exact reviewed head above.
- `python3 /tmp/check_src14_round1.py`: **765** local upstream specification/crate/manifest/lock blob matches against the pinned Git tree; **442** named definitions (including unchanged dependencies), **3,735** arity occurrences and **230** variable-token-coverage blocks pass. Self-reference, unknown-name, duplicate-definition and undeclared-variable corruptions are rejected. This is text integrity only, not scope/type/semantic checking.
- `python3 /tmp/probe_src14_round1.py`: byte-identical authored copies and separate prefix localization copies prepared. Probe dependency version/source/checksum identities match the pinned lock; only the existing probe package is additional.
- `python3 /tmp/check_src14_round1_docs.py`: local/upstream targets, heading anchors, reference labels and balanced fences pass, with missing-file/floating-pin negative controls. The seven authored syntax inputs are byte-identical to the repository. **47** examples and **18** theorem targets remain explicitly `open`.
- `git diff --check`: passed. Staged whitespace and exact commit checks are also required before handoff. These are repository-integrity checks only.

The reused syntax launcher is [tests/capabilities/parse.rs](../../tests/capabilities/parse.rs), using pinned `mizar-frontend`, `mizar-session` and `mizar-lexer`, edition `2026`, direct-import lexical summaries and no added implicit core. Commands:

```sh
/tmp/issue-3-upstream-pin/target/debug/src06-syntax-probe /tmp/issue-14-input \
  reject formal/source/translation.miz \
  reject formal/source/meaning.miz \
  reject formal/source/proof_obligations.miz \
  reject formal/source/staged_origins.miz \
  reject formal/source/conditional_obligations.miz \
  reject formal/source/translation_examples.miz \
  reject formal/source/translation_lemmas.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz
```

**Exit 0** means expected rejection/control observations matched, not source acceptance. Log: `/tmp/issue-14-round1-authored-syntax.log`.

| Authored input | AST | Diagnostics | Recovered nodes | Observation |
| --- | --- | --- | --- | --- |
| `translation.miz` | present | 24 | 24 | Rejected |
| `meaning.miz` | present | 15 | 14 | Rejected |
| `proof_obligations.miz` | present | 34 | 33 | Rejected |
| `staged_origins.miz` | present | 26 | 24 | Rejected |
| `conditional_obligations.miz` | present | 27 | 26 | Rejected |
| `translation_examples.miz` | present | 96 | 104 | Rejected; expectations open |
| `translation_lemmas.miz` | present | 65 | 60 | Rejected; targets open |
| Existing prefix control | present | 0 | 0 | Syntax-clean control |
| Existing invalid-call control | present | 2 | 2 | Rejection control |

For localization only, separate copies replace ordinary predicate calls with old prefix term lists; predicate definition heads and other syntax remain intact:

```sh
/tmp/issue-3-upstream-pin/target/debug/src06-syntax-probe /tmp/issue-14-prefix \
  clean formal/source/translation.miz \
  clean formal/source/meaning.miz \
  clean formal/source/proof_obligations.miz \
  clean formal/source/staged_origins.miz \
  clean formal/source/conditional_obligations.miz \
  clean formal/source/translation_examples.miz \
  clean formal/source/translation_lemmas.miz
```

**Exit 0**, all seven have zero diagnostics/recovered nodes. Log: `/tmp/issue-14-round1-prefix-syntax.log`. These are temporary localization copies with unchecked imports, not authored-source acceptance, a language extension, source typing or proof. The authored predicate-parentheses blocker remains unchanged.

## Status and fresh audit handoff

**Drafted:** the finite staged mathematical derivation, immutable declaration/introduction/use boundaries, sufficiency/meaning targets and positive/negative fixtures. **Mechanically checked:** only the recorded text/blob/link/whitespace integrity and bounded syntax observations. All seven authored sources reject at the unchanged parser pin. **Executed:** repository/GitHub reads, temporary integrity scripts and the external syntax probe only. **Proved:** nothing.

Foundation/model existence, FOL binding/model theory, SRC-03/SRC-04 soundness/model expansion, source/record fidelity, authenticated core/import/static receipts, conflict-complete conditional typing, executable Tracer/runtime and evidence/Kernel assurance remain open or blocked. #16/#17 implement/authenticate the mathematical interface; #20 supplies executable fixtures; #23/#24 prove sufficiency/refinement; #15 and #25/#26 retain source/evidence composition responsibilities. Unavailable execution does not prevent this draft.

The user explicitly requested a **fresh independent audit on the revised commit**. That audit must inspect the exact committed head against independent specification authority and the B1/B2 counterexamples, not inherit the old PASS. Its result and exact SHA will be recorded in PR #42 together with one owner re-review request. The author will push this topic branch only; no issue closure or merge is authorized.
