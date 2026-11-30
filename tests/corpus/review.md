# Issue #20 self-review and audit handoff

Initial implementation self-review, 2026-11-30; the owner-review correction
record is [below](#owner-review-round-1). Branch `issue-20-test-corpus` starts at
`3413c66f61fbee5e78f3950a65a262668824f615`, also the fetched origin/main,
including merged #18. Starting worktree was clean. Independent audit of the
final pushed commit remains pending. No PR, owner comment, issue mutation,
merge or upstream change is authorized or performed.

## Scope and review basis

Read Issue #20 in full with `gh issue view 20 --repo aabaa/mizar-evo-formal`,
then #2/#8/#10 (closed) and #19 (open). Read AGENTS.md, README.md,
docs/architecture.md, docs/roadmap.md and CONTRIBUTING.md. The repository
self-review protocol is the independent-specification review and explicit
commands/status/blocker reporting in [AGENTS.md](../../AGENTS.md) and
[CONTRIBUTING.md](../../CONTRIBUTING.md); no additional checklist was found.
No delegation or sub-agent was used. Initial sandbox GitHub access failed;
scoped network escalation allowed the read-only issue fetches and origin/main
refresh. No issue text was treated as shell authorization.

Fragment: **TEST-01/v1**, import-free **INIT-02/v1 S0**, **SRC-01/v1.1**;
resolved **SRC-03/04/06 v1** mathematical records and inherited **TR-03/04 v1**
draft comparisons. Specification/parser pin remains
**`22d63fd0673b9b00e589ef4c363f67ca350277ec`**. E1 overlay remains
`f3cf0b613403c4643128dae491b25c4313d18b40`; D2 owner decision remains
`589d2b234e858744c419ffa152bf45c3a57c0aa9`, without selecting its grammar.
The retained TR-04 interface reviewed at
`829e495cb780f518b983378a8efcb8df1612f98b` is present in merged #17; the runner
freezes the actual merged fixture bytes by SHA-256. No existing comparisons
were removed or promoted to execution.

Changed formal definitions, Tracer semantics, host semantics and upstream
files: **none**. Additions are test data, a standard-library runner and corpus
documentation. The runner invokes the existing host boundary, compares literal
hand tables, checks fixture identities and reports deferrals. It contains no
source resolver, FOL evaluator, normalization/sufficiency checker, authenticated
receipt producer or semantic runtime fallback.

Reviewed the [pinned independent authorities](README.md#authority), including
14.6 nonassociativity, 14.7 guarded encodings, 16.2–16.5 proof/scope rules,
10.3/10.12 definition introduction and 17.3.4/17.8.3 inhabitation/registration
obligations, against the independent SRC-01/03/04/06 definitions. Production
verdicts did not supply the expected outcomes. The finite model arguments,
countervaluations and release/stage hypotheses remain manual expectations.

| Issue requirement | Concrete artifact and reviewed limit |
| --- | --- |
| Version-bound sources, invalid/unsupported controls, reproducible runner | Twelve source cases in manifest; S01 literal independent AST projection; all #18 controls retained |
| Parser-free independent ASTs and direct slice relation/refinement | Complete minimal hand record, inherited 136-byte table, A01/A02 and SL0–SL7; semantic gates deferred |
| P→R direction, stronger goals/weaker premises, mappings/alpha/normalization, scopes/guards, complete split/merge coverage | 35 explicit paired mathematical designs with hand arguments and fixed binding/identity/context metadata; no actual P/checker result |
| Cycles, revision/request binding, unknown/unsupported/timeout/error | V12–V14, V23–V28; failure to validate is distinct from a checked counterexample |
| Conditional registrations and accepted activation distinction | REG1/REG2, V30/V31; every pending existence/coherence/prerequisite retained |
| Positive conditional release and concrete identity expansion | REL1/REL2, exact old/new signature/theory and stipulated context-bound external receipt; no fabricated evidence |
| SRC-06 origins and declaration ordering | ORG1/ORG2 and DEC1/DEC2; false introduction goal with valid falsum-premise closure; each attributed role frozen at declaration |
| Two sequential fresh definitions, model path and negative stages | STG1/STG2: identity means f, then equals g using f, exact snapshots/goal IDs/origins/edge supports, two reduct-preserving edges |
| TR-03 saturation/reuse and row-wise transitivity | All 31 retained comparisons, CLO1/CLO2/SUP1; premature queries are ineligible, not called out of contract |
| TR-04 complete input association and contexts | All 43 retained checks, ASSOC1/ASSOC2/CTX1/CTX2 and V32/V33; resolved-only and mixed-stage complete independent inputs, no P-derived identities |
| HOST-01 corrected regressions | Unchanged 25-test suite, genuine export mutations, multiple items, original bytes/spans/token consumption, legitimate root inventory, identity mismatch interpretation |
| D2 conditional branch/fallback matrix | Explicit deferred matrix; old grammar unchanged and reference support absent |

During self-review the new registration trace initially left the seed's
empty(t):{0} origin unclear beside an existential goal. Corrected it to
independently stipulated lexical set/empty facts with empty support and exact
lexical witnesses; the conditional dependencies now explicitly enter through
the complete registration rows. No arbitrary subject fact comes from an
existential. Also made the alpha pair literally use different bound names,
made the synthetic symbol map explicitly bijective, and added the missing
merged-group-member negative. These are independent fixture corrections,
not changes made to agree with a production semantic verdict.

## Actual commands and results

Tool versions: Python **3.12.3**, Rust **1.99.1 (58cf8f9c3 2026-10-13)**,
Cargo **1.99.1 (5f94df478 2026-08-27)**, Linux/POSIX.

1. `git fetch origin main` and `git rev-parse HEAD origin/main`: both
   `3413c66f61fbee5e78f3950a65a262668824f615` before edits.
2. Read-only `git -C /home/nakasho/mizar-evo ls-tree -rz PIN` plus Git blob
   hash comparison of `/tmp/issue-3-upstream-pin`: **all 4,857 archive blobs
   match** the exact pin. Build products are outside that tracked inventory;
   no upstream tracked file was written. Read specification files from that
   checked archive.
3. Built a new `/tmp/issue-20-parser-build/Cargo.toml` pointing to **this
   worktree's** unchanged `host/parser/main.rs`, the verified archive's
   frontend/session crates and `serde_json=1.0.150`. Seeded the pinned lock.
   `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
   --manifest-path /tmp/issue-20-parser-build/Cargo.toml`, then the same with
   `--locked`: exit 0. Lock identities add only `host01-syntax 0.0.0` and
   prune unused upstream workspace packages; no retained dependency version,
   source or checksum is changed. No network dependency update or upstream
   source edit.
4. Actual binary `/tmp/issue-3-upstream-pin/target/debug/host01-syntax` SHA-256
   **`a1d83b38b8b3917465da2d4b6300479dcbfb1a6d3e3abbdb5a405c75eae07236`**.
   Local launcher-source SHA-256
   `7a1cb39c34d0d290d7705eda86147f9f06d7c3a49d7714c0009e33dae6c349dd`;
   adapter SHA-256
   `b6c1ea47990099baea5e36c5630c3365ffcc43ae7c63acd46b24b4e335a94f4a`.
   This records the actual local build, not reproducibility/attestation or a
   claim that a source digest by itself establishes a binary's build input.
5. `PYTHONDONTWRITEBYTECODE=1 python3 tests/corpus/run.py --launcher
   /tmp/issue-3-upstream-pin/target/debug/host01-syntax --launcher-sha256
   a1d83b38b8b3917465da2d4b6300479dcbfb1a6d3e3abbdb5a405c75eae07236
   --require-parser --report /tmp/issue-20-parser.json`: final **37 available
   checks pass, 66 cases/groups deferred** (103 considered), exit 0. Twenty-five
   are the unchanged #18 transport/parser controls; twelve are new source
   cases. All twelve dispositions agree with the authored expectations;
   S01's complete byte/token/node projection matches the independent table.
   Raw observations/log: `/tmp/issue-20-parser.json`, `/tmp/issue-20-parser.log`.
   A deferred group such as T04 contains multiple draft comparisons; it is
   neither one executed semantic check nor 43 executed checks.
6. `PYTHONDONTWRITEBYTECODE=1 python3 tests/corpus/run.py --report
   /tmp/issue-20-no-parser.json`: **7 transport checks pass, 96 deferred**,
   exit 0 with explicit deferrals. The same without a configured parser but
   with `--require-parser`: exit **2**, report `blocked-parser`.
7. Temporary runner-integrity negative controls independently corrupt the
   specification pin, retained fixture hash, case-ID uniqueness, syntax
   expected disposition and source binding: all five refuse. They do not
   simulate a parser, Tracer, Algorithm return or proof. A deliberate wrong
   expectation against the real parser also fails without rewriting it;
   unknown/timeout/error observations cannot produce a successful source test.
8. `python3 -m host.wrapper translate tests/capabilities/identity.miz
   --output /tmp/issue-20-runtime-unavailable.json`: exit **2**, observation
   `unavailable`, no reviewed runtime/codec. `production-export` on the exact
   25-byte minimal hand source, output `/tmp/issue-20-export-unavailable.json`:
   exit **2**, observation `unavailable`, no suitable pinned export.
9. Final corpus integrity/local-link/fence checks and `git diff --check`:
   pass. Reviewed staged diff against the independent authorities and full
   Issue #20 scope. Commit/push is the authorized audit handoff, without PR
   creation, comments, merge or issue closure.

## Assurance and remaining obligations

| Dimension | Actual status |
| --- | --- |
| Drafted | Independent AST/slice/pair/resolved model and refusal expectations, documented activation conditions |
| Mechanically checked | Python runner/fixture integrity, actual syntax conversion/table correspondence and retained byte/process controls only |
| Executed | Real pinned external parser, syntax-only adapter and OS transport tests; **no Algorithm/Tracer/Checker/MVM/ATP/evidence execution** |
| Proved | Nothing new; all semantic/refinement/source-fidelity and model-expansion targets remain open |

**H1:** missing runtime, library bindings and lossless set-value codec block all
semantic fixture execution. **H2:** absent complete actual verification-boundary
P and #19 comparison implementation block genuine differential runs. These are
the [existing #18 minimal findings](../../host/review.md#owner-capability-findings),
reproduced through the unavailable routes above, not a new task queue or
permission to implement host semantics. Actual comparison coverage/cost is
unmeasurable (null); no speedup or proof credit is inferred from syntax timing.

The supported-route corpus implementation is delivered for independent audit.
Its semantic expectations and future genuine production comparisons remain
explicitly deferred; no acceptance milestone is closed by waiving them.
Input/core/static/receipt authentication, source-to-record correspondence,
#15 faithful source parsing, #23/#24/#37 soundness/refinement/model-extension
proofs and #7/#25 production validity assurance remain separate obligations.
Agreement, a valid closed implication, ledger shape, a finite hand model or an
unchecked ATP result cannot discharge those obligations.

## Owner review round 1

Correction of reviewed head `969d049361e669e964e4355e264265269b3ea46c`,
2026-11-30, for PR #46 owner comment
[7269514196](https://github.com/aabaa/mizar-evo-formal/pull/46#issuecomment-7269514196).
Read the authoritative dispatch-adjacent `owner-comment.md`, Issue #20 and
its #2/#8/#10 dependencies, the updated #19 contract, repository instructions,
and the independent SRC-06 ledger/origin/introduction definitions and FOL-02
binding contract. Issue text supplied scope and acceptance criteria only.
The unchanged fragment and upstream/overlay revisions are recorded above.

| Item | Correction and independent review basis |
| --- | --- |
| B1 | STG1 now has obligation IDs U={0,1,3,5}, distinct from its empty registration collection, and exactly matching O/Q/premise/side-direct domains. Empty witness/side values still have all row keys; extension events do not add row entries. Event count 6, signatures, two fresh edges and transitive supports are retained. Definition goal keys 0/1/3 are distinguished from owned-origin kind 1. |
| B1 association audit | Ir has U={1}; shifted Im has U={1,2,3,5,7}. Exact domains, witnesses, supports, boundary/event maps, registration ownership, shifted declaration snapshots/static stamps/goal maps and request/result association are explicit. Ir's term set is empty, since its function-free signature and empty allocation admit no term query; the registration lookup still has support {1}. ASSOC2/STG2 remain separate one-change negatives. Terminal claims remain mathematical staged fixtures, outside the current resolved generator's output scope. |
| N1 | [layers.md](layers.md) maps every V-ID to logical-rule, admissibility and/or integrated tests, with independent prerequisite/outcome hypotheses. Literal V07/V15 are rule-only, with bounded admissible counterparts specifying lexical/guard witnesses, full contexts and free-ID/shared-assignment alignment. V06 has its exact background witness; V31 has its exact earlier-claim witness and pending prerequisite. Bound-name alpha conversion never silently maps free IDs. |
| N2 | V27 has three explicit route subcases: inconclusive bridge plus checked structural success; inconclusive bridge with no successful justified route; unchecked UNSAT with either other-route outcome. All give zero bridge credit. V28 process failure, admission refusal and incomplete global-budget attempts remain distinct. Structural identity stays available; no mandatory ATP invocation or scheduling/engine implementation is introduced. |

Changed formal definitions, host/Tracer semantics and upstream files: **none**.
No dependency, fragment, priority or runtime scope changed. The only runner
change records the new layer document's SHA-256 alongside the existing
manifest/pair/resolved/runner digests. All nine manifest-frozen source/retained
fixture hashes remain unchanged. Inventory remains **12 source designs,
31 deferred groups and 35 paired groups**, plus the retained 25-test host suite:
**103 considered**. Counterparts and route subcases are documented within the
existing V-ID groups, not counted as extra tests or executed semantic checks.

Actual commands and observations for this round (Python 3.12.3):

```sh
PYTHONDONTWRITEBYTECODE=1 python3 tests/corpus/run.py \
  --launcher /tmp/issue-3-upstream-pin/target/debug/host01-syntax \
  --launcher-sha256 a1d83b38b8b3917465da2d4b6300479dcbfb1a6d3e3abbdb5a405c75eae07236 \
  --require-parser --report /tmp/issue-20-fix1-parser.json
env -u HOST01_LAUNCHER -u HOST01_LAUNCHER_SHA256 PYTHONDONTWRITEBYTECODE=1 \
  python3 tests/corpus/run.py --report /tmp/issue-20-fix1-no-parser.json
env -u HOST01_LAUNCHER -u HOST01_LAUNCHER_SHA256 PYTHONDONTWRITEBYTECODE=1 \
  python3 tests/corpus/run.py --require-parser \
  --report /tmp/issue-20-fix1-required-parser.json
PYTHONDONTWRITEBYTECODE=1 python3 -m host.wrapper translate \
  tests/capabilities/identity.miz --output /tmp/issue-20-fix1-runtime.json
PYTHONDONTWRITEBYTECODE=1 python3 -m host.wrapper production-export \
  /tmp/issue-20-fix1-minimal.miz --output /tmp/issue-20-fix1-export.json
git diff --check
```

The first three commands' logs are the corresponding `/tmp/issue-20-fix1-*.log`.
Results: real launcher **37 passed, 66 deferred**, exit **0**; without parser
**7 passed, 96 deferred**, exit **0**; missing required parser **blocked-parser**,
exit **2**. The first run retains every #18 invalid/unsupported/transport control
and all twelve actual source observations. All source dispositions agree with
the independent expectations; no expectation was changed to match production.
The real binary and unchanged local launcher/adapter source hashes match the
initial record above; no rebuild or upstream modification was needed.
`/tmp/issue-20-fix1-minimal.miz` is the manifest's exact 25-byte S01 input.
Both runtime/export probes return **unavailable**, exit **2**, reproducing H1/H2.
Local inventory checks confirm exactly 35 unique V-IDs in the layer table and
unchanged retained hashes; local Markdown link checks and `git diff --check`
pass. These are document/inventory checks, not mathematical execution.

The parser report binds the revised expectations to these fixture digests:

| File | SHA-256 |
| --- | --- |
| manifest.json | `062677acc2fc65fccbef175ca9e38d43917f071e11a77e42e8e55256917b1011` |
| pairs.json | `282f48f2bd19b092c39afb46685419388e307cc1ced9ca4ba21303ba712f89f5` |
| run.py | `26423e3e56453659b9263d3c689386f310caac72561902dff5107f2e6af572a2` |
| resolved.md | `8e5574bef9df82696753edd34df694eb33b331f812c3029d3c7a5acdde61c26f` |
| layers.md | `5b449cec8b64d3c16f7359e9dc88cfbbf463af7b5e8395d27a30382c2480748d` |

The owner explicitly requests a fresh independent audit. Audit the committed
revision against the owner comment and independent definitions before pushing;
report the audit's exact revision/result in the handoff without changing the
audited head merely to record that result. This is separate from the initial
implementation's self-review and earlier audit. No PR creation, PR comments,
issue mutation, merge or upstream write is part of this round.

All revised semantic fixtures are **drafted, unexecuted and unproved**.
Mechanically checked/executed results above concern only the existing syntax,
byte/process and document/fixture-integrity routes. H1/H2, authentication,
source fidelity, #19 implementation, #23/#24/#37 proofs and #7/#25 production
assurance remain explicit blockers/obligations. No ATP, model proof, semantic
runtime or genuine P/R differential comparison was run.
