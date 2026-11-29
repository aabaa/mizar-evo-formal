# Issue #9 self-review and audit handoff

**Historical report:** commands/counts below describe the #10/#9 reviewed revisions, not #16. The owner E1 decision is resolved; Issue #16 now aligns SRC-02/v2 and its positive/negative expectations under the explicit task-contract overlay. See the [current self-review](../../tracer/resolution-typing-review.md) for changed bytes and checks. Old statements about an unchanged cross-role gate describe the historical interface only.

Scope: **SRC-02/v1**, environments/scope/import visibility/name resolution over **INIT-02/v1 S0**. Issue [#9](https://github.com/aabaa/mizar-evo-formal/issues/9); branch `issue-9-environments-scope-resolution`. Base `91eaea499b75deb18a02abe26815b3dca20f27e5` is the merged Issue #8/PR #33. Specification and syntax tool stay **`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. No upstream modification, repin, parser/adapter/host semantics, runtime or PR creation is part of this work.

## Self-review protocol and independent comparison

Read #9 in full before implementation, then the direct dependency #8 and its completion comment: closed after independent audit PASS, draft interface delivered, no proofs claimed. Read [AGENTS.md](../../AGENTS.md), README, architecture, roadmap, CONTRIBUTING, pin/inventory/parser records, SRC-01 source/fixtures/review and the FOL/LIB substrate. The repository's self-review protocol is the AGENTS/CONTRIBUTING requirement to compare with independent specification, report actual commands and distinguish assurance states; no additional checklist exists. This is the implementer's review, **not independent audit or acceptance**. Owner authorization is to finish and push for audit, without creating a PR, closing the issue or merging.

Reviewed pinned English Chapters 2/4/9/11/12/14/15/16/19/23 at the clauses cited in [environments.md](environments.md#authority-and-supported-constructs), with SRC-01's A.4/A.14–A.16 shape correspondence. Definitions and expected traces were derived from that specification and the independent AST, not from a production resolver, elaborated output or differential verdict.

| Issue scope / acceptance criterion | Independent review evidence and limit |
| --- | --- |
| Declaration identity, namespaces | Tagged local `(source bundle/unit, occurrence)` and external `(frozen module, key)` IDs. Namespace map is injective within the explicit snapshot, not a FQN-only identity or path resolver. Source export/externalization and path/identity authentication remain input obligations. |
| Scope and shadowing | Quantifier body scope, proof-step order and item order derive from AST child slots. Same-scope duplicates fail; nearest lexical variable wins; visible-label shadowing fails. The theorem formula and proof remain siblings. Compared with §4.6/§15.10/§16.4.2, including quantifier scope exit and nonleakage into justification (§16.5.1). |
| Namespaces versus spelling lookup | Query roles distinguish variable and `by`-label occurrences. Dotted syntax, aliases and overloads remain unsupported; no qualification or same-spelling fallback. E1 spelling sharing was blocked in the reviewed draft; the owner has since approved it (PR #34). #16 tracks alignment of the unchanged gate with that decision, preserving separate lookup and same-role rules. |
| Explicit environment; no implicit import widening | `SrcEnvironment` is a mandatory second input. Exact dependency closure, separate public/re-export reachability, snapshot equality and explicit core-role assignments. No package/filesystem/global-index lookup, inferred core, dependency-as-public-visibility or premise activation. |
| Validate dependency order | Exact duplicate-free module enumeration; each dependency strictly earlier. Missing endpoint, self-edge, cycle, wrong order, missing/repeated entry, duplicate namespace, unrelated closure module and undeclared export are negative cases. Multiple valid orders grant the same candidate identities; no tie-breaking by order. |
| Missing/ambiguous references | Exact reference-domain graph requires unique candidates. Missing, local-self, forward and out-of-proof references cannot be repaired. Distinct visible core providers remain ambiguous; the same identity reached twice is one candidate. A known earlier module theorem reference is unsupported by S0, not selected. |
| Independent judgments and examples | **36 named definitions and one record** in `environments.miz`; **15 fixture definitions and 48 open expectations** in `environment_examples.miz`. Concrete trace reuses SRC-01's full 38-node fixture with exactly 20 mapped reference rows. Separate nested-shadowing, scope-exit, visibility and invalid-input designs and source controls accompany it. All expectations remain unevaluated/unproved. |
| Explicit resolution/acceptance status | `env_resolution` specifies bindings only. Resolved local labels identify occurrences and do not admit premises or turn omitted justifications into proved facts. Successful resolution means typing/verification deferred and acceptance unset. No status receipt or process framework is added. |
| Separate implementation/mechanical milestones | Mathematical draft delivered independently of upstream runtime. Both authored sources reject at the unchanged syntax pin; temporary old-prefix variants parse clean with unchecked imports. No type checking, independent resolution execution or proof checking occurred. |

Review found and corrected local drafting errors: `step` is a reserved keyword, so the variable is `statement`; the initial hyphenated example filename was an invalid namespace component and is now `environment_examples.miz`. Prefix localization exposed these without changing upstream. Two availability expectations and the no-variable-to-label-fallback expectation were restricted to structurally valid S0 carriers, avoiding unsupported claims over arbitrary malformed graphs. Role assignments are explicitly finite and single-valued per declaration. None is a new compiler defect. Source control splitting isolates the observed duplicate-variable lexer diagnostic from externally clean resolution designs.

## Actual commands and results

Checks ran on 2026-11-29. All probe projects, unchanged-byte input copies, prefix variants and temporary standard-library review scripts are under `/tmp`; no project infrastructure was added. Tool versions are Rust `1.99.1 (58cf8f9c3 2026-10-13)` and Cargo `1.99.1 (5f94df478 2026-08-27)`, unchanged from the previous capability environment.

- `gh issue view 9 --repo aabaa/mizar-evo-formal`: initial sandbox network failure; scoped network escalation then succeeded and read the full scope/dependencies/acceptance text. `gh issue view 8 --repo aabaa/mizar-evo-formal --comments` read the completed dependency's owner/audit handoff; `--json state,closedAt,title` confirmed CLOSED.
- `git rev-parse HEAD origin/main`: both the base above; initial requested branch/worktree clean. `git ls-remote origin refs/heads/main refs/heads/issue-9-environments-scope-resolution` confirmed the remote main base and no existing remote topic branch. No other issue or upstream checkout was edited.
- `python3 /tmp/check_src09.py`: **765** upstream archive files matched the pinned cached Git tree's blob SHA-1s, including all present specification/crate/manifest/lock inputs. **236** named definitions including unchanged dependencies passed earlier-only/known-reference/unique-label/delimiter checks; **1,237** declared/call arity occurrences passed. All **48** new theorem expectations are explicitly open. Self-reference, unknown-reference and duplicate-definition negative text corruptions were rejected. Declared/quantified variable token coverage passed for **99** new definition/expectation blocks, with two undeclared-variable corruptions rejected. These are text integrity checks; the variable check does not establish lexical scoping or typing.
- `python3 /tmp/probe_src09.py`: copied repository formal/tests bytes unchanged to `/tmp/issue-9-input/src`, created separate prefix-localization copies in `/tmp/issue-9-prefix/src` and compared isolated probe lock identities with pinned Cargo.lock. Dependency version/source/checksum identities match; only probe package `src02-syntax-probe 0.0.0` is added, unused/dev dependencies omitted. The unchanged launcher is [tests/capabilities/parse.rs](../../tests/capabilities/parse.rs); its direct-import summaries grant no semantic dependency checks.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-9-probe/Cargo.toml`: exit 0. The manifest points to the unchanged launcher in this worktree and pinned `mizar-frontend`, `mizar-session`, `mizar-lexer` path dependencies. No parser code was patched.

The final unchanged-byte syntax command below exited 0 because its **rejection/clean-control expectations** matched; it did not accept the authored formal sources. Edition `2026`; no extra implicit core lexical summary; imported sources are not checked. Log: `/tmp/issue-9-authored-syntax.log`.

```sh
/tmp/issue-3-upstream-pin/target/debug/src02-syntax-probe /tmp/issue-9-input \
  reject formal/source/environments.miz \
  reject formal/source/environment_examples.miz \
  clean tests/source/resolution.miz \
  reject tests/source/resolution_duplicate_variable.miz \
  clean tests/source/s0.miz \
  clean tests/source/unsupported.miz \
  reject tests/source/invalid_iff.miz \
  reject tests/source/invalid_formula.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz
```

| Input | AST | Diagnostics | Recovered nodes | Observed scope |
| --- | --- | --- | --- | --- |
| Authored `environments.miz` | present | 78 | 70 | Syntax rejected, no acceptance |
| Authored `environment_examples.miz` | present | 134 | 135 | Syntax rejected; none of 48 expectations evaluated |
| `resolution.miz` | present | 0 | 0 | Syntax-clean including semantic negative designs; no independent resolution judgment observed |
| `resolution_duplicate_variable.miz` | present | 1 | 0 | Lexer `DuplicateBindingName` diagnostic, failed input despite AST and no recovery |
| Existing `s0.miz`, `unsupported.miz` | present | 0 each | 0 each | Clean syntax; the latter remains independently outside S0 |
| Existing `invalid_iff.miz` | present | 1 | 0 | Rejected diagnostic-only control |
| Existing `invalid_formula.miz` | present | 2 | 2 | Rejected/recovered control |
| Existing prefix / parenthesized predicate controls | present | 0 / 2 | 0 / 2 | Unchanged L2 contrast |

For localization only, ordinary predicate applications in **separate copies** were converted to old prefix term-list form, leaving definition heads and other syntax intact. The following exited 0: both files **zero diagnostics, zero recovered nodes**, `/tmp/issue-9-prefix-syntax.log`:

```sh
/tmp/issue-3-upstream-pin/target/debug/src02-syntax-probe /tmp/issue-9-prefix \
  clean formal/source/environments.miz \
  clean formal/source/environment_examples.miz
```

Prefix copies are not authored sources, a syntax extension, repin, dependency/type check or proof. Parser recovery may conceal additional errors in the authored inputs; clean localized syntax with unchecked imports does not resolve those concerns.

`python3 /tmp/check_src09_docs.py`: passed **113** local/upstream link targets and headings, pinned citation paths, reference labels/fences, exact input-copy bytes, SRC-01 fixture offsets and the new 20-entry trace's row/kind/spelling cross-references. Missing-file/floating-pin negative controls were rejected. These are document/table integrity checks, not evaluation of resolution predicates. `git diff --check` and `git diff --cached --check`: passed. Commit/push is restricted to the authorized topic branch, with no PR creation or merge.

## Owner handoff and obligations

Recipient: **aabaa, upstream language/processor owner**, through this branch's audit handoff. No upstream issue/comment, external message or upstream edit was sent. These findings stay within the existing issue; they do not create another task queue.

| Finding / minimal reproducer | Pinned authority, observed limit and disposition |
| --- | --- |
| **E1 — cross-role declaration collision** | `let A be object; assume A: A = A;` inside a proof (last item of [resolution.miz](../../tests/source/resolution.miz)). §2.6 uses identifiers for variables/types/labels, §15.10 states same-role uniqueness and visible label shadowing, and §16.5 supplies citation contexts, but no explicit cross-role collision rule was identified in these reviewed clauses. External syntax is clean; it establishes no semantic legality. The owner subsequently decided in PR #34 that a variable and proposition label may share spelling, including when both are visible. #16 tracks alignment with upstream RESOLVE-VARIABLE-LABEL-NAMESPACE, positive separate-identity and negative no-cross-role-fallback controls, and a selected interface revision. The old `env_cross_role_conflict` gate remains unsupported at this unchanged pin until that work; no owner decision is pending. Historical syntax observations above do not establish acceptance under a revised contract. |
| **O2/L3/L4 — actual core/artifact closure, unchanged** | `theorem EqRefl: for x being object holds x = x;` requires the actual object/equality provider identities, signatures/guards and authenticated dependency/checker invocation. `roles` and namespace bytes are explicit parameters; validating their carriers cannot certify their intended meaning or prove a foundation model. Owner must identify canonical inputs before a real run; #11–#14 retain source guards/typing/correspondence. Empty syntax or synthetic providers are not substitute foundations. |
| **L2 — authored predicate notation, unchanged** | Existing prefix vs parenthesized controls reproduce 0/0 vs 2/2; authored new files reject while temporary prefix variants are clean. Owner-approved pending [PRED-ARG-PARENS](https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md) still needs a selected grammar/tool revision. No extension or repin here. |
| **O3 / extended source environments, unchanged** | Dotted variable/namespace ambiguity, aliases, general symbols/overloads, source imports/exports and alternative-preserving parser export are outside S0. This artifact interface cannot certify a syntax-only adapter or implement those extensions. Preserve unsupported outcomes and route export sufficiency to #18. |

Open obligations: all 48 expectations; FOL/LIB ordinal/pair/finite-graph assumptions; tag injectivity/disjointness; tree/path/scope properties; exact dependency closure/order equivalence to a DAG; public re-export visibility and diamond deduplication; unique resolution and order invariance; future Algorithm refinement/termination. Authentication of fixed namespaces/core-role assignments and artifact/dependency completeness is separate from internal consistency checks. An incomplete external summary cannot be detected by inspecting only its supplied graph. Source-to-AST fidelity (#15), typing/core semantics (#11), registration/definitions (#12), source/FOL/proof-context correspondence (#14), Tracer (#16), runtime/wire/adapter (#10/#18), evidence checking and proofs remain deferred. E1 remains unsupported by the old draft interface, with the owner decision resolved and implementation/interface alignment assigned to #16.

- **Drafted:** environment/scoping/resolution definitions, 48 open expectations, concrete positive/negative traces and source control designs.
- **Mechanically checked:** recorded blob/text/table/link/whitespace integrity and bounded external syntax observations only. **Both authored formal files reject; neither has mechanical acceptance or type checking.**
- **Executed:** local review/build and external syntax-probe software only. No independent resolver, Tracer, mathematical expectation, Mizar-evo Algorithm/runtime, ATP or proof checker.
- **Proved:** nothing. No resolution, parsing-fidelity, type, source-to-FOL, soundness or verification theorem is discharged. No issue closure or accepted obligation is inferred from draft delivery.
