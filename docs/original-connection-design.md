# Connecting the three admitted comparison definitions to Formal sources

Draft design for [Issue #60, owner R7][r7], 2026-12-18. This proposes a
later integration of `PcAddDef`, `PcLengthDef` and `PcConcatDef` in
`formal/source/parsing.miz`. This PR changes documentation only. Source
integration and processor adoption each require a separate owner decision;
neither is performed here. Proof assets, processor code, pins and acceptance
criteria are unchanged.

## Authority, inputs and reused evidence

The mathematical contract comes from the [Formal specification pin O][pin],
especially [§§10.3.2–3][means], [§10.6][clauses] and [§16.6.1][obligations].
Existence and typed uniqueness cover **all set inputs**, including defaults,
in the signature before the pending functor. Its pending equation cannot
justify its own obligations. [§16.5][citations] requires checked evidence;
an ATP success alone does not establish a proof. Ordinary predicate-call
syntax in these assets follows the [migration comparison][migration]; this
design makes no claim of their parsing or acceptance at O.

| Input | Fixed identity and role |
| --- | --- |
| Formal design base / actual launcher baseline | `45532d0bb79f4c220402fb2a7cc690cdb42e73d3`, tree `a7ed03afa919d5f950ce2cd3e77f05bd94cace47` (#118 merge) |
| Frozen comparison input reference | `ee847da5223de616b3cf008236d0e5589ee7c085`, tree `67f7429bff13a57007be18d0afa767ed775824f7` (#117 merge) |
| Adopted specification / initial parser candidate O | `22d63fd0673b9b00e589ef4c363f67ca350277ec`, INIT-02/v1; unchanged |
| Strict capture E | `9a1ca42bbf29c1658fd166f067527a658d2b3b9e`; historical capture provenance, not the D3 processor |
| Historical six-mode comparison processor | `555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4`; still selected by the baseline launcher |
| D3 tested candidate | `1a7294c3694dd9b6d28cae041202f892eed347b4`, tree `077fd32c4bb1bc1272068f0feb1137435047ec0b` |
| D3 merged processor / first adoption candidate | `cfa83548dc72d28801ecbad4877794fb18fc4a76`; same tree as the tested candidate, per [owner disposition][r7] |

The [D3 final report][d3] and R7 supply the following reused observations.
They were read, not re-executed in this design task.

| Comparison copy: exact original body plus proof clauses | Local | Linked | Separate result |
| --- | --- | --- | --- |
| PcAddDef | accepted | accepted | downstream use passed |
| PcLengthDef | accepted | accepted | actual length and downstream use passed |
| PcConcatDef | accepted | accepted | actual `pc_length` bridge and downstream use passed |

These are comparison-copy results, **not acceptance of the repository's
original import graph**. The four other bodies (Left, Right, Get, GetLastIndex)
were rejected at their own existence obligation; uniqueness and downstream
use were not reached. On the bare length/concat chain, Length stops first.
Keep that result separate from the successful evidence-bearing chain.
Merged D3 tree equality supports reuse at the recorded scope, not a claim
of a new merged-commit run.

Preserve historical construction in [#111 / addition][addition],
[#113 / length][length-evidence] and [#117 / concat][concat-evidence], including
their audits and receipts. [#118's receipt][launcher-evidence] covers launcher
equivalence, not a fresh proof run. Never amend signed records with new results.

## Source placement and import structure

Use an initial **in-place integration** in `formal/source/parsing.miz`.
Retain its existing imports of `fol.syntax as FolSyntax`,
`foundation.{integers,collections,data}` and `source.syntax`. Insert necessary
checked support declarations before their consumers. Preserve each original
functor's name, argument/result types, complete `means` formula and fallback;
add its explicit existence and uniqueness clauses. Retain the relative order
of existing declarations.

This keeps private proof definitions and their users in one scope, as in the
successful constructors, without introducing an exported support interface.

- Do not import `tests.parsing.subsettrans` modules into Formal. Complete test
  files contain unrelated definitions, Algorithms and open targets. Transplant
  only the predecessor closure selected by the frozen constructors below,
  with attribution and an old-to-new declaration map.
- Do not import `source.parsing_lemmas` as support: it already imports
  `source.parsing`, creating a cycle. Open collection plans, including
  `PlanNaturalAddition`, cannot supply premises.
- Reuse imported FOL, integer, collection and source definitions; do not copy
  their scratch flattened declarations. Keep `PcSequenceDef` in this module,
  at its original position before the length proofs.
- Deduplicate shared arithmetic, pair and graph helpers once. Use a consistent
  `PcSupport...` / `pc_support_...` rename map for transplanted helper labels
  and notations where needed to avoid collisions with clients' existing
  `Pilot...` imports. Preserve binder scope, visibility and formulas under
  that map; retain the final obligation lemma names below. Renamed source
  requires new checks; historical checks do not certify the transplant.

Factoring a mathematical support module can follow a measured need. It would
require a reviewed public interface and fresh linked checks: private
`LengthTotalDef`, `ConcatLengthDef`, `ConcatResultDef` and `ConcatTotalDef`
cannot silently become cross-module exports. Reconcile shared mathematical
ownership with Base before factoring. No new Base dependency is proposed.

## Dependency and declaration order

The frozen [nat-add][nat-constructor], [length][length-constructor] and
[concat][concat-constructor] constructors specify the selected blocks and
their order. Their line ranges refer to **ee847da5**, not future edited files.
A later implementation must map declarations/ranges for its own revision
while preserving the historical constructors.

| Step in the proposed source | Assets and required dependency |
| --- | --- |
| 1. Before PcAddDef | Nat-add constructor's selected `append.miz` and `singleton.miz` helpers, then `comparison/nat_add.miz`. Trace existence for arbitrary natural operands, endpoint agreement across independent traces, guard coverage/exclusion and zero fallback precede any `pc_add` or later parsing functor. |
| 2. PcAddDef, then existing consumers | Insert `existence by PcAddExistence;` and `uniqueness by PcAddUniqueness;` before its `end;`. Constants and word definitions then use admitted `pc_add`. |
| 3. Existing Left, Right, Get, then PcSequenceDef | Owner R3 must supply matching separate obligations for Left/Right/Get before the complete original prefix can pass. Joint comparison lemmas alone are insufficient. |
| 4. Before PcLengthDef | Remaining exact-domain/key and singleton helpers selected by the length constructor, then `comparison/pc_length.miz`, sharing helpers from step 1. `PcSequenceKeys` and `PcSequenceLengthUnique` precede `PcLengthExistence` and `PcLengthUniqueness`. Neither proof uses `pc_length`. |
| 5. PcLengthDef | Insert `existence by PcLengthExistence;` and `uniqueness by PcLengthUniqueness;`. Admission precedes every use of its actual result. |
| 6. Existing PcGetLastIndexDef | Owner R4 must connect measured length to admitted `pc_length` and its exact separate obligations. This remains a full-prefix barrier until accepted. |
| 7. Before PcConcatDef | Remaining deduplicated prerequisites selected by the concat constructor, then `comparison/pc_concat.miz` and `comparison/pc_concat_at_length.miz`. Generic measured-length results precede the actual-functor bridge. |
| 8. PcConcatDef, then existing consumers | Insert `existence by PcConcatAtLengthExistence;` and `uniqueness by PcConcatAtLengthUniqueness;`. Both bridge proofs must pass before functor admission. |

The mathematical dependencies are
`addition traces → measured concatenation` and
`sequence exact domain → unique length → PcLengthDef → actual-length bridge → PcConcatDef`.
The literal [bridge][bridge] obtains `concat_length(A, pc_length(A))` and
its B counterpart using admitted `PcLengthDef` and `ConcatLengthDef`, then
uses `ConcatTotal` and `PcConcatUniqueness` for the original full formulas.
Arbitrary measured lengths or a zero substitute do not establish this edge.

Reduced chains may isolate the three targets while R3/R4 remain open; they
cannot establish complete original-module loading. Do not reorder the three
successful definitions ahead of unresolved ones or move their public
identities under this proposal. Any later reordering needs explicit
source-event, visibility and identity review in an authorized PR.

## Frozen inputs and actual launcher revision

Keep ee847da5 retrievable through Git history, its full tree and existing
#117 evidence. Materialize that tree in a fresh input directory for a new
run. Do not feed edited sources into old positional constructors and call
the result frozen. Preserve referenced historical Git objects too: a tip-only
archive cannot reproduce `git show` / `git archive` of #106–108 and other
historical inputs. Missing objects or attachments are reproduction blockers.

For durable preservation, attach a self-contained Git bundle (or equivalent
object archive) containing ee847da5 and every referenced historical object to
the existing evidence, plus an input manifest and the generated per-case
source/package bytes. Verify the bundle in a fresh clone without access to
the author's checkout; compare ordered paths and hashes before execution.
Keep that archive immutable and store integrated sources as a new input set.

Record the following separate identities in existing Issue/PR evidence:

| Record | Required content |
| --- | --- |
| Inputs | Formal commit/tree, source/dependency paths and hashes, original/comparison/integration lane, declaration IDs, exact construction and patch bytes |
| Launcher | Actual commit/tree, hashes of `proof-checks.sh`, `comparison/imports.sh`, sourced constructors and Rust probes; local patches, argv, ordered cases and selected processor SHA |
| Build | Processor commit/tree, parser/probe revisions, manifests/locks, Rust/Cargo versions, offline dependencies and build commands |
| Results | Per-case input hashes, independently fixed expected stage/reason, exit/stdout/stderr, first declaration/obligation stop, downstream result, resource limits and unavailable stages |

Use Git or immutable retrievable artifacts for missing bytes, linked from
#60 and the implementation PR under [audit evidence][audit]. A digest or
temporary path alone is insufficient. Reuse existing evidence where complete;
create no second task queue or research log.

The baseline launcher is #118 at 45532d0b (candidate
`ceabd8eb425cb7f7b003913517e6ed460cb6b035` has the same tree). Its six modes
still select **555ad256**; some constructors enforce that SHA and historical
refusals. Pointing `UPSTREAM` at a repository whose HEAD is D3 does not change
the selection. The [D3 run][d3] records a mixed launcher: ceabd8eb hit-inputs
plus an inherited b1004027 comparison body, with saved local diffs. Cite that
recipe for those results, not an unmodified 45532d0b launcher.
R7 inspected the reports, not all raw D3 artifacts. If the mixed recipe's
saved patch/input bytes cannot be retrieved, record a custody blocker before
attempting reproduction; neither a local evidence path nor a guessed recipe
repairs it. This does not retract the owner's accepted bounded observations.

A later authorized D3 replay needs a separately recorded recipe binding input
root, launcher and processor independently. Preserve historical modes and
expectations. For a new mode, update both dispatch layers and run
`bash tests/parsing/subsettrans/test-launcher.sh`; cover unknown/empty/case-variant
modes, missing/extra arguments and rejection before setup. Capture every stage
before assessing changed outcomes. R7 adds no mode or script change.

Keep these evidence populations separate:

- Fixed #106/#107/#108: **38 + 66 + 72 = 176**, retaining each historical graph
  and hash. D3 records **55/176 → 55/176** accepted, parent to candidate, with
  identical process streams. These are selected probes, not 55 original
  declarations accepted.
- #111 additional **17** D3 controls: **5 accepted / 12 intended refusals**.
- Seven-definition D3 comparisons: **14 local/linked rows**, each with separate
  obligation and downstream records.
- #118 constructor equivalence: **208 ordered stages** over six modes
  (54/30/26/30/30/38). Replayed or synthetic responses give launcher evidence,
  no new processor verdict.

## Processor candidate and update conditions

The first bounded candidate is merged D3 cfa83548, backed by the tested tree
above. It is a candidate, not an adopted Formal processor. Later merged
processors, including planned #173 work, require a full SHA/tree, reviewed
diff and relevant replay. Sequence position or timing improvement is insufficient.

A separate adoption PR must provide an owner-selected specification/fragment
scope; reconciliation of O, migration syntax/overlays and the candidate's
specification; reproducible parser/probe/build/lock identities; release-policy
checks of both obligations and dependency bodies; the acceptance matrix below;
explanations of changed fixed-input verdicts; and an independent audit/receipt
of the exact proposed tree. Record compiler/export/runtime/codec limitations
without changing acceptance criteria. Processor comparison does not repin
the specification or parser. Specification changes follow the existing
[pin and fragment-matrix discipline][pin].

R3/R4 need not delay a bounded D3 comparison or its upstream merge. They do
block adoption claims requiring the complete original parsing graph to load.
If the owner selects narrower adoption, record its scope and the still-blocked
route explicitly; do not call that full source integration.

## Acceptance matrix for a later implementation

Freeze expectations and permitted assumptions from the independent definitions
and pinned specification before consulting processor results. Apply applicable
rows to all three targets on both local and linked paths, under release policy.

| Check | Positive requirement and adverse/boundary controls |
| --- | --- |
| Source identity | Compare original headers, guards, result types and full bodies to ee847da5; account separately for clauses, renamed helpers, proofs and shifted spans. Refuse missing guards, altered defaults/types, pending-functor premises or cycles. |
| Local proof/admission | Recheck the complete selected predecessors, E, U and definition individually. Save actual goals and first failure. Omit each clause/citation separately, swap E/U references and damage a required proof step. A pre-target parse/load failure earns no intended-Kernel rejection credit. |
| Linked proof/admission | Use original module identities and complete transitive dependency bodies, without zero substitutes or fake receipts. Check producer proofs and E/U, not reference resolution alone. Corrupt an imported proof and remove a required dependency. A reduced prefix passing remains a prefix result if the original graph blocks earlier. |
| Addition use | Cover arbitrary natural operands and independent traces, right operand zero, zero results and either/both nonnatural inputs. Retain wrong-start/step/trace/fallback and missing-second-trace controls. Clients must use actual `pc_add`, including original constants/words. |
| Length use | Cover empty sequence (valid length zero), arbitrary valid sequences, uniqueness from exact keys and nonsequence `{fol_zero}` default. Retain missing-exact-domain/second-keys, wrong-length/default and false empty/junk claims. Clients use actual `pc_length`, not only a relational witness. |
| Concat bridge/use | Report admitted PcLengthDef, both actual-length bridge proofs, PcConcatDef E/U and actual `pc_concat` client separately. Cover empty operands, valid nonempty sequences with correct offset/length and invalid left/right/both defaults. Retain no-measurement/alignment, wrong-step/length/default, missing-copy/coverage and unequal-result controls from #117. |
| Original downstream route | Retry unchanged #106–108 consumers in a frozen lane, then current original `terms`, `read`, `reference`, `check` through actual imports in a distinct integration lane. Preserve the shared child, both sites, tag equality and same-state selection/write. Keep reassignment, swapped-serial, missing-premise and broken-producer controls. Map shifted spans by exact statement bytes and declaration ID, never a stale offset. |

For each target/lane record E, U, bridge (or not applicable), admission and
downstream use separately: accepted, rejected, not reached, unsupported,
not run or blocked, with the first diagnostic. Include denominators even at
zero. Distinguish false mutations from true but insufficiently justified
goals. If an adverse case passes, check whether it is another valid proof
before reporting a soundness defect. Preserve a minimal reproducer and
cross-link any upstream report/fix with the same input and both revisions.

The [independent audit procedure][audit] applies to the exact later head:
fresh read-only rebuild, independent expectations and raw-result assessment,
signed receipt after a pass, then owner review. Shared constructors/probes
can mask extraction or expectation errors; independently compare source
bytes, goals, scopes and dependency order. R7 author checks are not that audit.

## Original-source counts and rollback

Track definition admission separately from the **18 historical original
theorem statements**, pilot helpers and Algorithm assertions. Key a future
admission row by original module/declaration ID, body identity, integration
head, processor and prerequisite closure. Increment only after the
proof-bearing definition at its actual repository site and its original
public import route pass applicable local, linked and downstream checks,
with independent audit and owner acceptance. Local and linked are dimensions
of one row, not two additions. Comparison copies and generic relations earn
no original-source increment. Prefix results retain their exact boundary
and imply no whole-file acceptance.

R7 adds **zero** original-source admissions or theorem closures. It inherits
the owner's **1/4 original assertions, 0/3 loops, 0/2 normal returns** without
retesting. Only release acceptance of unchanged original `PilotMatchedBinding`
at its mapped site can change assertions to 2/4. Separate syntax acceptance,
mechanical proof, Algorithm execution, independent R and integrated P ⇒ R.
No import/proof result supplies strict execution, source-to-AST correspondence,
M1c or G3 credit. Host code supplies no semantics.

Keep future source integration and pin adoption in separate reviewable commits/PRs
under #60. Before each, save the accepted source/pin tuple and retrievable
rebuild evidence. If a positive fails, a required negative passes, identity
drifts or the pin cannot be rebuilt, stop promotion and record the first
affected stage. Before merge, revise the candidate. After merge, propose a
normal revert of the affected integration/adoption commit for owner action,
restoring the recorded tuple and dependent imports together. Preserve history
and signed evidence. Recheck affected dependencies/controls at the restored
tuple. Append withdrawal of any invalid current count claim in #60/README
while retaining the dated observation and receipt. Do not claim a rollback
run when tools are unavailable.

## Checks and outstanding decisions for this draft

The author read the required repository documents, #60/R7, relevant frozen
constructors/proofs, D3 final evidence, #118 author/audit/receipt records and
applicable pinned specification sections. The [research agenda][agenda]
supplies the input-identity, separate-stage and no-double-counting requirements
already reflected above; no backfill or additional infrastructure is proposed.

Actual local checks for this documentation PR:

- `git rev-parse HEAD` at start: specified 45532d0b base, clean on
  `work/r7-original-connection-design-20261218`.
- `git diff --name-status ee847da5223de616b3cf008236d0e5589ee7c085 45532d0bb79f4c220402fb2a7cc690cdb42e73d3`:
  only the two launcher scripts and `test-launcher.sh`; proof assets unchanged.
- `bash tests/parsing/subsettrans/test-launcher.sh`, shell syntax and local
  document-link checks, and `git diff --check`: results recorded in the PR.
  These author consistency checks invoke no processor.

**Drafted:** this placement, custody, adoption, acceptance and rollback design.
**Mechanically checked:** document/repository consistency only, as reported
in the PR. **Executed:** inspection and local checks only. **Proved:** no new
mathematical result. Reused D3 observations retain their original scope.
The transplant, rename map, complete original graph, new replay recipe and
adoption matrix are unimplemented/unexecuted. R3/R4, source/AST assurance,
runtime/export/codec, independent R and integrated P ⇒ R remain separate
obligations. Independent design review and both owner decisions remain
outstanding. #60 stays open; the agent does not merge.

[r7]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7840060565
[pin]: upstream-spec.md
[migration]: migration-assurance.md
[means]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#1032-implicit-definition-means
[clauses]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#106-correctness-conditions
[obligations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#1661-existence-and-uniqueness
[citations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#165-proof-justification-by
[d3]: https://github.com/aabaa/mizar-evo/pull/167#issuecomment-7838728462
[addition]: ../tests/parsing/subsettrans/addition.md
[length-evidence]: https://github.com/aabaa/mizar-evo-formal/pull/113#issuecomment-7829301364
[concat-evidence]: https://github.com/aabaa/mizar-evo-formal/pull/117#issuecomment-7835405190
[launcher-evidence]: https://github.com/aabaa/mizar-evo-formal/pull/118#issuecomment-7835791856
[nat-constructor]: https://github.com/aabaa/mizar-evo-formal/blob/ee847da5223de616b3cf008236d0e5589ee7c085/tests/parsing/subsettrans/comparison/nat-add.sh
[length-constructor]: https://github.com/aabaa/mizar-evo-formal/blob/ee847da5223de616b3cf008236d0e5589ee7c085/tests/parsing/subsettrans/comparison/pc-length.sh
[concat-constructor]: https://github.com/aabaa/mizar-evo-formal/blob/ee847da5223de616b3cf008236d0e5589ee7c085/tests/parsing/subsettrans/comparison/pc-concat.sh
[bridge]: ../tests/parsing/subsettrans/comparison/pc_concat_at_length.miz
[audit]: ../CONTRIBUTING.md#independent-audits
[agenda]: https://github.com/aabaa/mizar-evo-research/blob/main/research-agenda.md#e1

## Seven original definitions on the comparison candidate

[Owner decision, 19 December 2026](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7849264627)
extends R7 to a Draft PR. The design above records the earlier decision
point. The [seven separate comparison inputs](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7845522256)
supply predictions. The processor remains a comparison target. O §§10.3.2–3,
10.6 and 16.6.1 still require both obligations for all sets before use.
No admission is added to the project counts pending independent audit and
owner review.

### S0. Source identity and proof dependencies

Formal base `5cf772304bf5f58153b8389f906139a5cc044fca`, tree
`7b3e49e3483f2a2d1e843acbfd0f0c794103b915`. The
[transplant table](../tests/parsing/subsettrans/comparison/original.tsv)
is in insertion order. Each target identifies a declaration in
`source.parsing`. The first row hashes the UTF-8 bytes after the newline
following `means` through the semicolon inclusive, including indentation
and internal newlines. Paths and inclusive source lines are relative to
`tests/parsing/subsettrans` at the Formal base. The last column uses
source labels for direct support references, including uses of notation.
Imports and original declarations are outside that column.

| Insert before | New rows | Reuse and order |
| --- | ---: | --- |
| PcAddDef | 61 | Successor, singleton and push laws, trace construction and two-trace agreement, totality with fallback |
| PcLeftDef | 18 | Pair fields use the earlier pair code. Joint results lead to separate obligations. |
| PcRightDef | 6 | Reuse the entire shared pair argument. Keep the second coordinate's own result and uniqueness. |
| PcGetDef | 20 | Use the membership helper. Account for missing, functional and conflicting keys. |
| PcLengthDef | 12 | Keep PcSequenceDef after Get. Recover exact keys from the earlier row and pair codes. |
| PcGetLastIndexDef | 8 | Use the predecessor construction, then #119 with the actual length. |
| PcConcatDef | 28 | Reuse addition and push. Construct both segments, prove uniqueness and specialize to both actual lengths. |

Start at the fourteen clause lemmas and follow citations and symbol uses
backwards, retaining each predecessor once. This selects 153 of 176
support declarations considered in the constructors, unrelated to the
176 historical Algorithm probes. Omit the other comparison theorems and
predicates, including boundary examples, generic final results and the
alternative relational bridge. The 68 support predicates and functors
are private. The 85 theorem labels are ordinary theorems. Replace
`Pilot` and `pilot_` by `PcSupport` and `pc_support_` throughout those
blocks to avoid collisions with importing clients. Other names stay
unchanged. Keep the original imports, with no test modules,
`source.addition`, `parsing_lemmas`, axiom or open theorem as support.

### Reproduction and scope

Use a full Formal checkout. Set UPSTREAM to the separate processor clone
containing #183 `53d49bb51143d03f3f692177904b2c00d81f3b2e`, tree
`9fcdbb89005f3d79fee5376e82c4e9dc618cc8da`. Run
`bash tests/parsing/subsettrans/test-launcher.sh` and
`bash tests/parsing/subsettrans/proof-checks.sh --pilot-original`.
The first output line names the scratch directory. Its probe and unit
locks follow the existing offline recipe. The local release probe
flattens all five dependencies in order (FOL, integers, collections,
data, source syntax), removing import lines. The linked probe uses
the actual module paths and full dependency files. It checks the
Kernel sequence and release registration views. Both use edition 2026.
The fixture snapshot is unauthenticated. The checks issue no receipts.

At S0 the frozen first declaration and entire source collected 191 and
235 items respectively on each path. Both stopped at
`kernel.definition.existence` for PcAddDef. No uniqueness, admission or
use reached. Historical launchers retain their own comparison processors
and the parsing source at ee847da5. The new mode records per-case inputs,
status and streams in the scratch directory. A changed adverse result
or a source mismatch stops promotion. Results are unsigned observations.

### S1. Addition

On both paths the E and U prefixes checked 250 and 251 items. PcAddDef
passed at 252, the full application law at 253 (linked citation 251),
and the six constants, twelve words and environment through 271.
The next cut including bare PcLeftDef stopped at existence (272 collected).
The launcher uses the current source, with the exact mapped insertions
removed for a byte comparison to ee847da5. Use CARGO_PROFILE_DEV_OPT_LEVEL=2
for the repeated runs. Processor, probe and unit locks have SHA-256
`5dc4c5c8116a5b9124fbfe3b1020203e73b6c25d34c11a7c1ca003c1e1c768ab`,
`26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9` and
`5b3493e83999804ed865c7da428b0bdb24fde49ef666a9cef7a0f7872b0f8c9f`.

Each path ran 14 cases. Removing or replacing either citation alone
stopped at that obligation. A wrong fallback witness, broken SrcTokenSource
proof, unguarded sum and changed application default each stopped at
`kernel.theorem.unproved`. The first two stop before admission.
The latter claims fail for nonnatural input. A bare declaration failure
does not test its uses.

### S2. Coordinates and lookup

Counts on each path (local and linked independently) are checked
prefixes. The successful use is a zero-or-result disjunction.

| Target | E | Predicate U | Law + UniqueDef admission | Use | Linked citation |
| --- | ---: | ---: | ---: | ---: | ---: |
| PcLeft | 288 | 289 | 290 | 291 | 289 |
| PcRight | 295 | 296 | 297 | 298 | 296 |
| PcGet | 316 | 317 | 318 | 319 | 317 |

Each direct opaque U citation still stops at uniqueness. After admission
the full #121 application and the seven separate positive attempts
(pair active/default for each coordinate, functional/missing/conflicting
lookup) reach `kernel.theorem.unproved`. Compare the single appended
theorem in `split` against `full`, `active`, `default` and Get's
`conflict`. The disjunction alone permits always returning zero.
No sensitivity credit from a failed positive. Omitting the split citation
or reversing its zero test stops at the theorem. The unguarded result
fails for a non-pair or conflicting key. Witness, dependency and four
clause controls stop as in S1. The next cut retains PcSequenceDef and
stops at bare PcLengthDef existence (320 collected). Total 17 + 17 + 19
cases on each path.

### S3. Actual length

On each path, E/U/admission checked 330/331/332 items. The full law,
the equality to n for every fol_sequence(S,n), and zero for every
nonsequence each checked at 333. A named PcSequenceLengthUnique
instance closes the equality. The scratch #113 examples check through
335, establishing the empty graph at length zero and rejecting
{fol_zero} as a sequence. These are separate facts and universal uses.
An additional direct ground conjunction of the two output equalities
was unproved locally. A scratch block for that conjunction stopped
at intake. Neither supplies positive or negative credit. The next
bare GetLastIndex cut stops at existence (333 collected).
All 17 final cases per path matched, including the false constant
length for arbitrary sequence graphs, unguarded graph, wrong default,
wrong witness, four citation mutations and broken dependency.

### S4. Last index at the admitted length

The two #119 bridge theorems reuse LastAtLength and predecessor
uniqueness. Both paths checked 339/340/341 items through E/U/admission.
The full law, successor for every nonempty sequence, and zero for either
empty input or a nonsequence each passed at 342. Removing the guard
would demand a predecessor of zero. This, replacing the measured length
by zero, changing the fallback and corrupting the dependency stopped
at the theorem. The four citation controls stopped at E or U. The
next 342-item cut stops at bare PcConcatDef existence. All 15 cases
per path matched.

### S5. Concatenation

Both paths passed the two bridge proofs and PcConcatDef at 368,
369 and 370 items. The full law and seven separate uses checked at
371. These instantiate LibConcatDef at both actual lengths for valid
sequences, including an empty left or right operand and two nonempty
operands. Invalid left, right and both force zero. LibConcatDef includes
the sum length, left rows and right rows at the offset. These are
relational properties, without an executable representation claim.
Omitting either copy premise or using the old offset as its own
successor stops at the theorem. So do the exchanged length witness,
damaged dependency, unguarded use and changed fallback. Citation
controls stop at the respective obligations. All 22 cases per path
matched.
