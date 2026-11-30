# ASSURE-03/v1 self-review and audit handoff

Issue [#25](https://github.com/aabaa/mizar-evo-formal/issues/25), branch
`issue-25-fol-evidence-checker`, base
`6a5a9d75f1ab2798c4a74c1091955a1486a661c0` (merged #23).
Language/tool pin remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`; PERF-D07 owner direction remains
`f1aaa67e41e720f82bd3c0f74f05e32be1cba87c`. The fragment is the reviewed
FOL-04/v1 F0 replay and strict ordered-hint RUP subset, with exactly
FullTruthTableTseitin/v1. [Checker scope/contracts](README.md) and
[regressions](../tests/evidence/README.md) detail the implementation boundary.

The initial and round-1 records below are historical. The final
[owner contract-correction round](#owner-contract-correction-round-2026-12-01)
records the current scope and authorization, including one PR comment.

## Protocol and scope review

Read Issue #25 **in full before editing**, including N1/N2/N3 and its formal
composition target. Read closed prerequisite #7 and its reviewed local rules,
relations, byte contract, 52 hand groups, nine open targets and review. Read
AGENTS.md, README.md, CONTRIBUTING.md, docs/architecture.md, docs/roadmap.md,
the upstream pin and existing capability/review records. The repository
self-review protocol is independent-specification review with actual commands,
fragment/revisions, changed definitions, unresolved obligations and blockers;
no additional checklist was found. This is the implementer's self-review,
**not the independent audit or a proof/acceptance receipt**. No sub-agents
were used. No PR, issue comment, owner message, merge or upstream edit is
part of this handoff. Commit/push is limited to the authorized topic branch.

Reviewed against the fixed independent FOL-04 rule tables and relations,
FOL-02 binding/FOL-03 semantics, pinned Chapter 20/Appendix A authoring rules
and §21.7.1/21.7.5 evidence boundary. Production behavior is not an oracle.
No production Kernel acceptance, solver output or differential agreement
was used to choose expected outcomes.

| Issue requirement / review question | Finding |
| --- | --- |
| RUP-first independent implementation | `ec_ordered` and `ec_rup` reconstruct U, active maps, high and E/Z from exact C0 and decoded records. Candidate negation is fresh per addition. Ordered active hints, satisfied-hint rejection, final conflict, strict high-water IDs, exact nonempty deletion, final empty and suffix consumption match `rup.miz`. |
| All FOL rules / explicit premises | `ec_rule` dispatches all 24 reviewed alternatives. Exact payload reconstruction and `ev_at` check earlier parents; `ec_replay` checks every row, including unused rows, formation, exact lengths and endpoint. Weak subset direction, exact discharge, shared contexts and whole-sequent simultaneous substitution are preserved. Quantifier freshness includes original body, all undischarged premises and ExE conclusion. |
| ExE opening | The reviewed payload contains no opened q. The implementation scans the finite child context and checks `fol_open` and exact union for each candidate. It does not use set difference, which would lose q if q already belongs to A. Unavailable opening/substitution decision bindings remain L4, not native trusted oracles. |
| N1 equality | D has exactly F's domain and every member replays under exact Delta. Reflexivity and replacement use ordinary replay; no schema-name or alleged-proof bypass, compact equality rule or unchecked theory reflection is added. Tests include equality transport, wrong term/template/constructor and equality-with-missing-D. |
| N2 witness/state refinement | Baseline U/E/Z are reconstructed and compared exactly; supplied states/conflict claims cannot create transitions. Physical copying optimization is deferred. An active-map/trail implementation and shared contexts would require separate extensional/normal-return refinement. No whole-state storage/retention or new runtime primitive is mandated. |
| N3 exact encoding | Independent occurrence graph/order, atom/aux bijections, coordinates, complete truth rows, canonicalization/tautology omission, ordered block boundaries and root units are mathematical definitions. The recursive Algorithm independently constructs the same profile and compares the entire maps/V/C0. Repeated equal subtrees get distinct occurrence auxiliaries. Implication tests distinguish operand order. Unsupported sharing/polarity/preprocessing profiles receive no credit. |
| Formal composition | `sat_instances`, `sat_encoding`, `sat_evidence` make the former prose route explicit. Five new mathematical targets separate instance truth, deterministic encoding, model extension, countermodel-to-C0 and consequence. `EcLogicalSound` is a sixth target. The essential direction is from a same-assignment Delta model to a Boolean model of exact C0; SAT UNSAT alone is insufficient. |
| Normal-return refinement | Algorithm `ensures` clauses state open success-to-relation obligations; `ec_encode_node` additionally needs structural traversal/work invariants. No `terminating` promotion, invented execution predicate, certified primitive, solver-success flag or assumed soundness receipt is used. The intended induction arguments are labeled informal in README. |
| Complete request / actual bytes | Public entry compares entire independently frozen expected Q, and returns entire payload plus witness. External origin admissibility, full immutable request/payload/actual-returned-byte/invocation/revision/runtime/codec association and normal completion remain separate blocked gates. A caller echoing its own candidate is no authentication. |
| Invalid / unsupported / resources | Decoded malformed graphs, missing rows, wrong contexts, stale expected request, unsupported tags/profiles, hint/state/CNF mutations and conservative structural limits are regression drafts. Byte parsing, duplicate serialized keys/literals, numeric overflow and truncated token/newline streams are **not implemented or tested as byte cases**. Missing runtime/codec forbids consuming any current result; no partial-prefix/exception/timeout fallback is added. |
| Independence / production | Imports reuse only independent mathematical data helpers, not #19 validation or the production encoder/Kernel. #19 gains no rule or replay dependency. Source/admission/coverage, #23/#24/#26 composition and actual production evidence correspondence remain separate. No claim that checker existence proves the Rust Kernel. |

Self-review found and fixed drafting errors in reserved identifiers/module
spellings, `else if` nesting and assignment annotations. The pin's `as T`
syntax annotates a new binding; temporary typed bindings now precede updates.
An encoder import filename originally collided with its predicate spelling;
the mathematical module is now `formal/fol/encoding.miz`. An initial probe
incorrectly expected the mutation helper to reject; it is actually syntax-clean.
These were drafting/probe-expectation corrections, not new upstream defects.
Self-review also made empty-F signature/context formation explicit, added
clause-width/deletion bounds, and added distinct-operand implication, False
premise and wrong equality-constructor negatives.

## Actual commands and results

- `gh issue view 25 --repo aabaa/mizar-evo-formal`: initial sandbox network
  connection failed; scoped network escalation succeeded and read the entire
  open issue. `gh issue view 7 --repo aabaa/mizar-evo-formal` succeeded with
  the same scoped access and confirmed the prerequisite closed. No remote
  message or issue update was sent.
- The initial branch/HEAD inspection returned the authorized branch and base
  above with a clean worktree. Read the retained independent pinned upstream
  Chapter 20 and §21.7.1 plus separately pinned PERF-D07. No upstream source
  was modified. `command -v cadical`, `varisat`, `drat-trim`, `lrat-check`
  found no executable. No SAT/ATP/converter/workload run or measurement.
- `python3 /tmp/issue25_checks.py`: exit 0. **765** retained upstream blobs
  (specification/crates/manifests/lock) matched the pinned Git blob hashes;
  **2,524** calls across all **12 new Mizar files** passed text arity,
  direct-import/name/label and delimiter checks. Authored byte copies and
  separate old-prefix copies were prepared under `/tmp/issue-25-input` and
  `/tmp/issue-25-prefix`. The temporary launcher dependency identities,
  versions, sources and checksums match the upstream lock; only its isolated
  `assure03-syntax-probe 0.0.0` package is added, with no unrelated project
  infrastructure. An initial overbroad text inventory encountered deliberately
  duplicate names in existing capability controls; limiting it to semantic
  modules and their tests corrected the inventory, without changing controls.
- Built unchanged `tests/capabilities/parse.rs` with the pinned external path
  dependencies: `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build
  --offline --locked --manifest-path /tmp/issue-25-probe/Cargo.toml`: exit 0.
  Probe bytes are the checked-in launcher, not a semantic interpreter.
- `python3 /tmp/issue25_probe.py`: both final probe invocations exit 0. Logs
  `/tmp/issue-25-input-syntax.log`, `/tmp/issue-25-prefix-syntax.log`.
  Exact-authored input uses `observe`, explicitly recording mixed outcomes;
  separate prefix copies use `clean`. Both include rejected invalid-return
  and pending-predicate controls and a clean old-prefix control.

| Exact authored input | AST | Diagnostics | Recovered | Outcome |
| --- | --- | --- | --- | --- |
| checker/check.miz | present | 24 | 18 | Rejected |
| checker/encoding.miz | present | 23 | 16 | Rejected |
| checker/lemmas.miz | present | 3 | 3 | Rejected |
| checker/replay.miz | present | 18 | 12 | Rejected |
| checker/rup.miz | present | 30 | 22 | Rejected |
| formal/fol/encoding.miz | present | 38 | 37 | Rejected |
| formal/fol/sat_evidence_lemmas.miz | present | 28 | 24 | Rejected |
| tests/evidence/composition.miz | present | 0 | 0 | Syntax-clean only |
| tests/evidence/fixtures.miz | present | 0 | 0 | Syntax-clean only |
| tests/evidence/mutations.miz | present | 0 | 0 | Syntax-clean only |
| tests/evidence/replay.miz | present | 0 | 0 | Syntax-clean only |
| tests/evidence/rup.miz | present | 0 | 0 | Syntax-clean only |
| tests/capabilities/invalid_return.miz | present | 1 | 0 | Rejected control |
| tests/capabilities/invalid_predicate_call.miz | present | 2 | 2 | Rejected control |
| tests/capabilities/predicate_prefix.miz | present | 0 | 0 | Clean control |

All **12 separate prefix copies** have an AST, **zero diagnostics and zero
recovered nodes**. These copies change ordinary predicate application notation
only, preserving definition heads. The launcher supplies lexical summaries
from direct imports, edition 2026, without canonical core/dependency/type/proof
checking. Clean syntax in either mode proves none of the contracts, imported
bindings, source fidelity, evidence validity or Algorithm executability.
The two exact final launcher commands are reproducible from the file lists:

```sh
/tmp/issue-3-upstream-pin/target/debug/assure03-syntax-probe /tmp/issue-25-input \
  observe checker/check.miz observe checker/encoding.miz observe checker/lemmas.miz \
  observe checker/replay.miz observe checker/rup.miz \
  observe formal/fol/encoding.miz observe formal/fol/sat_evidence_lemmas.miz \
  observe tests/evidence/composition.miz observe tests/evidence/fixtures.miz \
  observe tests/evidence/mutations.miz observe tests/evidence/replay.miz observe tests/evidence/rup.miz \
  reject tests/capabilities/invalid_return.miz reject tests/capabilities/invalid_predicate_call.miz \
  clean tests/capabilities/predicate_prefix.miz
```

The second command uses `/tmp/issue-25-prefix` and `clean` for each of the
12 new files, retaining the same three control arguments.

- `PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tests/host -v`:
  exit 0, 25 tests, **seven passed / 18 skipped** (no real Host01 launcher/hash
  configured). Existing transport tests executed; no new evidence test did.
- `PYTHONDONTWRITEBYTECODE=1 python3 tests/corpus/run.py --report
  /tmp/issue-25-corpus.json`: exit 0, 103 tests, **seven passed / 96 skipped**.
  Those seven are the same transport checks, not seven additional logical
  tests. Semantic/source-export comparisons remain skipped/blocked; no corpus
  or frozen fixture/manifest/layer was edited.
- `python3 /tmp/issue25_review_checks.py`: text/document integrity and retained
  baseline checks passed: **46 protected files** unchanged, **215** documentation
  targets, all 24 rule dispatch/test tags, **828** acyclic mathematical
  definitions and missing-link/floating-pin negative controls. The first cycle
  inventory accidentally included following open theorem text in a definition;
  stopping at its `end` corrected that text-tool false positive without changing
  formal inputs. `git diff --check` and
  staged whitespace checks passed. These are integrity checks, not formal
  verification. Commit/push finishes this handoff without a PR.

## Unresolved obligations and acceptance status

**Drafted:** eight pure implementation routines, exact encoding/instance/
evidence and result relations, six new open mathematical targets and five
regression entry Algorithms. Original nine FOL-04 targets and 52 case groups
are unchanged, with no promoted status.

**Mechanically checked:** pinned blob, text/import/arity, documentation and
whitespace integrity; recorded syntax-only observations. Seven exact authored
files reject; five fixture/test files are syntax-clean with unchecked imports.
All 12 temporary old-prefix copies are syntax-clean with unchecked imports.
No dependency/type/proof check accepted an implementation or theorem.

**Executed:** inspection/build/probe/integrity commands and the seven existing
transport tests only. No FOL/RUP rule, encoder, regression entry, solver or
converter executed. There are **no recorded accepted/rejected evidence
examples**, workload coverage or performance measurements.

**Proved:** nothing. The informal induction/composition arguments, definitions,
contracts and open targets are not proofs. No production validity, Kernel
soundness, original theorem or end-to-end source claim follows.

Remaining blockers/targets:

- **L2 unchanged:** ordinary predicate parentheses reject at the fixed tool
  pin. Existing minimal reproducer
  [invalid_predicate_call.miz](../tests/capabilities/invalid_predicate_call.miz)
  and clean old-prefix control reproduce it. The pending owner-approved
  PRED-ARG-PARENS direction is linked in README; no upstream patch or repin.
- **O2/L3/L4 unchanged:** canonical core/set artifacts, record/data embeddings,
  executable finite collection/formation/FV/open/simultaneous-substitution
  decisions and dependency/type/proof checking remain unbound. This includes
  the representation of named request/work/payload records at set-valued
  interfaces. Do not interpret unchecked record construction as a proved
  set-subtype or lossless-codec result.
- **Proof:** all original nine replay/RUP targets and foundation/FOL-02/03
  lemmas remain open. Prove exact occurrence closure/postorder/bijection/
  concatenation, truth-row and model-extension lemmas, the five composition
  targets and EcLogicalSound. Separately discharge each Algorithm contract,
  traversal/loop invariant, resource-failure and normal-return refinement.
  There is no invented operational theorem predicate to hide that gap.
- **Execution/bytes:** demonstrate #18 runtime and lossless payload codec,
  strict complete decoder including duplicate-wire/overflow/truncation cases,
  safe arithmetic/allocation/stack/gas failure and actual immutable invocation
  association. Until then, neither implementation execution nor the accepted
  valid/rejected invalid example criterion is fulfilled. Known blockers do
  not prevent mathematical drafting, and do not waive acceptance criteria.
- **Production/measurement:** obtain genuine proof-producing solver evidence
  for exact original CNF when available. Converters/trimmers stay untrusted.
  Measure actual bytes, active clauses/literals, hint visits, allocation/peak
  memory, generation/conversion/check/replay costs and coverage; no synthetic
  timing or full RAT/alternative encoding is substituted. Actual production
  profile/transformation/ID correspondence still needs its own review/proof.
- **#23/#24/#26:** keep local logical consequence separate from stage-local
  premise/guard admissibility, complete coverage, source correspondence,
  translation sufficiency and production validity. No mandatory bridge replay
  or new dependency was added. This draft handoff does not close #25 or claim
  that the production Rust Kernel is sound.

## Round 1 audit fix (2026-11-30)

Reviewed the blocking R17 finding from audit
`2026-11-30-i25-fol-evidence-checker-audit` against audited head
`4d8ecb5f5be3fedeecf80bb183fd00d492a29523`. Re-read Issue #25 in full and
confirmed prerequisite #7 closed through connected GitHub reads, with no
remote messages or updates. Read the repository instructions and required
README/architecture/roadmap documents. Self-review used the independent
`rup_initial`, `rup_ordered`, `rup_transition` and `rup_refutes` relations and
the ordered-propagation specification, rather than production acceptance.
The fragment, upstream specification/tool revision and PERF-D07 revision
listed above are unchanged. No mathematical definition, checker Algorithm,
upstream source or original FOL-04 example/target changed.

The finding is correct: compact records do not freeze U/Z. For
`C0=[{-a},{a,b},{-b}]`, Add(4,{b},[2,1]) has assignment sequence
`[{-b},{-b,a},{-b,a}]`. Delete({2}) leaves IDs {1,3,4};
Add(5,{},[4,3]) has assignments `[{}, {b}, {b}]`. High-water IDs are
3,4,4,5 and the final step adds empty with all hints consumed. The old
rejection expectation would flag conforming behavior.

`ec_test_rup` now expects this permutation to succeed and also expects
`C0=[{a,b},{-b},{-a}]` with the same records to refuse: the initial
assignment is {-b}, so first hint 2 is satisfied, which the strict profile
rejects. The regression README records both hand calculations and separates
local RUP validity from frozen-problem binding. Existing C07/C11 composition
controls retain exact encoding/request checks and blocked external invocation
authentication. These calculations are **informal review**, not Mizar
execution or a checked proof.

Actual fix-round checks, all exit 0:

- `python3 /tmp/issue25_checks.py`: 765 retained upstream blobs match the pin;
  direct-import/name/label/delimiter and 2,549 call-arity checks pass across
  12 Mizar files. Refreshed exact authored copies and separate prefix copies.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
  --locked --manifest-path /tmp/issue-25-probe/Cargo.toml`: rebuilt the
  unchanged syntax launcher against the pinned dependencies.
- `python3 /tmp/issue25_probe.py`: both invocations exit 0. Seven authored
  implementation/specification files still reject with the same diagnostic
  counts recorded above. All five fixture/test files, including revised
  `tests/evidence/rup.miz`, have zero diagnostics/recovered nodes. All 12
  separate prefix copies remain syntax-clean. In both invocations the two
  invalid controls reject and the old-prefix control is clean. Logs remain
  `/tmp/issue-25-input-syntax.log` and `/tmp/issue-25-prefix-syntax.log`;
  the exact launcher commands above still apply.
- A temporary inline Python text inspection confirmed 25 distinct failure
  IDs covering 0..24 and the positive/negative R17 comparison operators.
  This checked regression structure only, not RUP behavior.
- `python3 /tmp/issue25_review_checks.py`: all 46 protected files, original
  52 groups/nine targets and six new open targets retained; 216 documentation
  targets, the 24-rule inventory, 828 acyclic definition checks and invalid
  link/pin controls pass. `git diff --check` passes. Host/corpus tests were
  not rerun for this fixture/documentation change; earlier transport results
  are historical and do not validate evidence.

Self-review found no further issue in this scoped fix. **Drafted:** corrected
positive and added negative regression expectations. **Mechanically checked:**
syntax-only and text/blob/document integrity as recorded; imports, types,
contracts and proofs remain unchecked. **Executed:** review/build/syntax/text
commands only, with no evidence Algorithm execution. **Proved:** nothing.
All L2/O2/L3/L4, runtime/codec/authentication, normal-return refinement,
composition/soundness and production-correspondence obligations above remain
open or blocked. Issue #25's acceptance criteria remain unmet. Commit/push
targets only the authorized branch; no PR, PR comment or merge is authorized.

## Owner contract-correction round (2026-12-01)

Reviewed the owner's [F1/F2 and N1–N4 comment](https://github.com/aabaa/mizar-evo-formal/pull/53#issuecomment-7283153327)
on `9cb5b66f936e8890e358a521a606f3e2ae875900`. Read the complete open #25
and closed prerequisite #7 through connected GitHub reads, inspected PR #53,
and reread AGENTS/README/architecture/roadmap and CONTRIBUTING. Self-review
followed the independent-specification protocol above, including pinned
Chapter 5 structure/type boundaries, Chapter 20 contracts/partial recursion,
Appendix A, actual LIB-01 constructors and Tracer projections. The reviewed
FOL-04/v1 replay/RUP fragment, FullTruthTableTseitin/v1, language/tool pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec` and PERF-D07 revision
`f1aaa67e41e720f82bd3c0f74f05e32be1cba87c` are unchanged.

Changed definitions: new `ec_replay_result` replaces the one-tuple antecedent
with an arbitrary-witness implication requiring exact input tuple and
`ev_derives`; `ec_rup_result` now requires existential tuple shape and
`rup_refutes` for every Ok witness; `ec_encoding_result` now requires an
actual equal work value, seen/auxiliary/variable/clause field correspondence
and `sat_encoding`. New `ec_encode_node_result` gives a limited local
pair/work shape, exact atomic frame and nonatom high/current-entry contract.
No Algorithm body or independent mathematical rule changed.

The [eight-routine contract audit](contracts.md) records each call-site's
consumed facts, the informal tag-to-Ok argument, intended success witnesses
and malformed/wrong-shape/wrong-tuple counterexamples. It explicitly leaves
exact recursive subtree/state extension statements and their hypotheses open
for #25; the new local predicate cannot establish the global encoding result
by itself. Record-to-set construction/recovery remains O2/L3/L4, not an
assumed theorem that makes successful paths realizable. All strengthened
clauses reflect the intended return constructors/fields; positive hand
controls check their mathematical compatibility subject to that unresolved
representation. They are not executed regression tests or proved contracts.

Actual checks and results:

- `python3 /tmp/issue25_checks.py`: exit 0; 765 retained upstream blobs match
  the pinned Git hashes; direct-import/name/label/delimiter and **2,564**
  call-arity checks pass across all 12 Mizar files. Refreshed exact byte
  copies and separate prefix copies; no upstream edit or repin.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
  --locked --manifest-path /tmp/issue-25-probe/Cargo.toml`: exit 0; unchanged
  checked-in syntax launcher and pinned dependencies.
- `python3 /tmp/issue25_probe.py`: both final launcher invocations exit 0.
  Seven exact authored files reject; five fixture/test files have zero
  diagnostics/recovered nodes. All 12 separate prefix copies have zero
  diagnostics/recovered nodes. Both invalid controls reject; the old-prefix
  control is clean. Exact commands/file lists remain those recorded above.
  Final logs are `/tmp/issue-25-input-syntax.log` and
  `/tmp/issue-25-prefix-syntax.log`. Revised authored diagnostic/recovery
  counts are encoding **31/22**, replay **23/16**, rup **30/22**; other counts
  remain those in the original table. An initial direct quantified replay
  `ensures` produced a lexical scope `MissingEnd` in the prefix probe
  (exit 101); placing the same formula in the named result predicate, as
  with the other contracts, resolved that additional syntax failure.
- `python3 /tmp/issue25_owner_delta_checks.py`: exit 0; **179** other tracked
  files byte-identical to the owner-reviewed head, and all **eight Algorithm
  bodies byte-identical**. This includes every evidence fixture/R17 control,
  original independent rules, encoding/composition definitions, all theorem
  targets and pins. This temporary text check does not evaluate contracts.
- `python3 /tmp/issue25_review_checks.py`: exit 0; all **46** protected inputs,
  original **52** groups/**nine** open targets and **six** additional open
  targets retained; all **24** rule dispatch/test tags, **830** acyclic
  mathematical definitions, documentation links/pins/anchors and negative
  missing-link/floating-pin controls pass. `git diff --check` and the staged
  whitespace check pass. No new project test/process infrastructure was added.

Host/corpus tests were not rerun for this contract/documentation-only round;
their historical transport results do not validate evidence. No FOL/RUP
Algorithm, encoder, solver, converter or performance workload executed.

**Drafted:** repaired success specifications, partial recursive shape/frame
contract and explicit remaining local refinement statements/hypotheses with
hand-reasoned controls. **Mechanically checked:** text/blob/import/document
integrity and syntax-only observations above; authored rejection and unchecked
imports/types remain explicit. **Executed:** inspection/build/syntax/text
commands only. **Proved:** nothing. All original acceptance gaps remain:
foundation and representation, modular/recursive/loop refinement and
termination, semantic soundness/model correspondence, executable bindings,
runtime/codec, exact byte/invocation authentication and production evidence
correspondence. Resource failure and mere normal return confer no logical
success. The #25/#37/#38/#24 follow-up ownership is recorded in contracts.md;
no new dependency, mandatory #19 replay or performance threshold was added.

This is implementer self-review, with no sub-agents. The earlier independent
PASS/receipt covers the old head only. This round is authorized to commit,
push and post **one** PR #53 summary comment. Focused independent delta
re-audit, any refreshed head-bound receipt and owner re-review follow
separately; no receipt is signed/refreshed here and no merge is authorized.
Issue #25 remains open with its executable-evidence and proof criteria unmet.
