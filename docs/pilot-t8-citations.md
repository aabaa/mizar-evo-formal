# T8 — Citation eligibility after selected-assertion type checking

12/19 第3回・T8 · TR-02/P0 · unsigned author investigation ·
[Formal #60][formal-directive] · [processor #30][processor-directive]

**The post-type-check first stops of the 17 original assertions remain
unmeasured.** All 17 still encounter the selected-assertion type restriction
on both #194 revisions and both input versions. The new measurements below
isolate citation eligibility with different, type-valid goals; they do not
turn S2's predictions into observed stops of the original assertions.
No original assertion gains proof credit.

The isolated controls preserve all original citation occurrences, their order,
and their byte positions. All 17 controls on each #194/input combination
return `checker.definition.citation` before collecting a candidate. On the
pre-integration #194/388 controls, GDB source breakpoints locate each first return:
13 same-module refusals, three imported Functors, and one imported predicate
on the named-goal route. All 17 reach the citation loop after the selected
`check_references` call returns successfully. This is a bounded assertion
profile check, not successful typing of the whole Algorithm.

## Authority, inputs and shared evidence

| Role | Commit | Git tree |
|---|---|---|
| T8 base, after #126 and T1 | `f2dd6638ea5171d968801f2c93148df7f1315ccf` | `7f9a8113cd9c913cd64dafc005dc991e6826c69c` |
| #125 input | `e9c91ba79614befdf6c6377a54612ccd5848b903` | `66b007b30d77c607e6ec24947b65343a3bed2ec1` |
| #183 | `53d49bb51143d03f3f692177904b2c00d81f3b2e` | `9fcdbb89005f3d79fee5376e82c4e9dc618cc8da` |
| #194 pre-integration | `cc91e16f3d1763c7cc6a31c94e0a48940d32efcd` | `1930ccd4c6728783d5913162a040ebbd4e8ee4c1` |
| #194 updated candidate | `9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07` | `6317645c3356c4d41dbc3bb317177b25c4745551` |
| Formal specification pin | `22d63fd0673b9b00e589ef4c363f67ca350277ec` | `66a834ce653e86ebf4b8a3555feba0e67c6519fb` |

Edition 2026. The reconstructed packages contain 31 Mizar sources plus
Cargo.toml, Cargo.lock and an empty src/lib.rs. The parsing entry has 388
items in the #125 input and 417 in the #126-integrated input. Package manifests
are sorted SHA-256 lines, `digest  ./relative/path` plus LF, over those 34 files.

| Input identity | SHA-256 |
|---|---|
| #125 / 388 package manifest, same as S2/S6 | `7febb48779a34832314bc9a8ca9c877ac878717d3ddfeb4fa2b4557bccffb7f9` |
| #126-integrated / 417 package manifest | `f4648c90438dc1d79007a20aa5e6a97cfa489dabe59553688276a28dd197d67e` |
| terms.miz, identical in both packages | `5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384` |
| Shared application probe source | `c4b7fce370548704353220b930b882a56ef8919327cae1a9ccd1eecf415901b4` |
| Resolved probe Cargo.lock, all three processors | `26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9` |

Reuse [S2's signed inventory][s2], [S6 PR #130][s6-pr], its
[investigation at b269ca09][s6-doc] and its [N1 audit][s6-audit]. S6's five
observed #194 citation stops are **11378, 11589, 15360, 19886 and 30403**.
Four were list stops on #183; 19886 was a role stop on both. They are outside
T8's 17-site set and were not rerun here. Do not add 17 predicted original
failures to those five measured failures. The S2/S6 #125 measurements are
reused below; their 115-site census, S6 controls and head-module experiments
are not repeated or copied into this PR.

The #183 and pre-integration #194 application/debug binaries and resolved
reference inventory were reused from the S6 N1 reconstruction. The updated
#194 application was built separately from its unchanged archive. Shared
loader, parser, dependencies and capture conventions can share errors;
source-byte and occurrence checks do not prove source/AST fidelity. These
are author observations, not a new independent audit or signed receipt.

## Original sites: first stops and the outstanding measurement

The three stages count collection success, successful prerequisite replay,
and successful selected-assertion proof. Unreached is not a failed proof.

| Processor | Input | Evidence | First stops | Collected | Prerequisites passed / reached | Selected proved / reached |
|---|---|---|---|---:|---:|---:|
| 183 | 388 | S2/S6 reused | 15 list, 2 type | 0/17 | 0/0 | 0/0 |
| 194pre | 388 | S2/S6 reused | 17 type | 0/17 | 0/0 | 0/0 |
| 194updated | 388 | T8 measured | 17 type | 0/17 | 0/0 | 0/0 |
| 183 | 417 | T8 measured | 15 list, 2 type | 0/17 | 0/0 | 0/0 |
| 194pre | 417 | T8 measured | 17 type | 0/17 | 0/0 | 0/0 |
| 194updated | 417 | T8 measured | 17 type | 0/17 | 0/0 | 0/0 |

In the #183 417 series the two type stops are 15728 and 21853; the other 15
stop at the list reader before type checking. The corresponding #125 results
come from S2. A fresh input version never inherits a prior series' verdict.
The new #194 runs return `checker.operand-type` for every original selection.
Whole-module references return `Ok(1245)` in all new original runs; that is
not the assertion-specific type check.

S2 locates the 15728 type stop in the earlier 12599
`pilot_nodes I, C, K`, not the selected predicate. The new original calls
reproduce the terminal type diagnostic without another expression-level trace. T3 owns that excess scan;
T2 owns direct Structure applications. None of the three tested processor
revisions removes these barriers. This PR neither edits upstream nor
forces a successful type return in GDB. Until an authorized collector reaches
citation checking on each original, **all 17 original post-type-check first
stops and all recovered-original-proof counts remain open**. A passing
auxiliary theorem or a changed goal cannot discharge this obligation.

## Type-valid citation controls

For the 16 quantified selections, replace only the formula before `by` with
`for T8x being set holds T8x = T8x`, padding with spaces. The complete original
`by` clause, including each separator and label, stays byte-identical and at
its original offsets. Start, end, other statements and declarations stay fixed.
This removes the Structure application from the selected goal; it establishes
nothing about that application's semantics or the original conclusion.

For 15728 retain the named-goal route with `(pilot_exact L)`, keep the exact
`PilotUnambiguousDef` occurrence, and blank 11204..15728 in this control only,
preserving LF bytes. This removes the independent preceding-statement barrier;
it is not a fix or acceptance test for T3. Earlier assertions supply no premises.

All ranges below are half-open UTF-8 byte offsets in terms.miz; list positions
are one-based. `local` means same module, `func` imported Functor, and `pred`
imported predicate on the named-goal route. Full original assertion hashes and baseline classifications
are in [the 17-row inventory](pilot-t8-citations.tsv). **The measured first
return in this table is on the changed control, never the original.**

| Original line / span | Original risk class | Control first refused occurrence | Kind / cause |
|---|---|---|---|
| [262](../tests/parsing/subsettrans/terms.miz#L262) · 12599..13067 | local | 1 · PilotNodesDef · 12719..12732 | Predicate / same-module |
| [275](../tests/parsing/subsettrans/terms.miz#L275) · 13570..13848 | local | 1 · PilotProviderNodesDef · 13759..13780 | Functor / same-module |
| [278](../tests/parsing/subsettrans/terms.miz#L278) · 13853..14133 | local | 1 · PilotClientNodesDef · 14052..14071 | Functor / same-module |
| [282](../tests/parsing/subsettrans/terms.miz#L282) · 14238..14960 | func | 4 · PilotTakeDef · 14815..14827 | Functor / role |
| [300](../tests/parsing/subsettrans/terms.miz#L300) · 15728..15799 | pred | 1 · PilotUnambiguousDef · 15779..15798 | Predicate / role |
| [318](../tests/parsing/subsettrans/terms.miz#L318) · 17031..17300 | local | 1 · PilotLayoutDef · 17177..17191 | Predicate / same-module |
| [322](../tests/parsing/subsettrans/terms.miz#L322) · 17305..17637 | func | 2 · PilotFirstDef · 17558..17571 | Functor / role |
| [369](../tests/parsing/subsettrans/terms.miz#L369) · 20470..20682 | local | 1 · PilotLayoutDef · 20648..20662 | Predicate / same-module |
| [374](../tests/parsing/subsettrans/terms.miz#L374) · 20843..21099 | local | 1 · PilotCandidateAtDef · 21002..21021 | Predicate / same-module |
| [377](../tests/parsing/subsettrans/terms.miz#L377) · 21108..21498 | local | 1 · PilotCandidateAtDef · 21357..21376 | Predicate / same-module |
| [384](../tests/parsing/subsettrans/terms.miz#L384) · 21667..21844 | local | 1 · PilotSinglePositionDef · 21749..21771 | Predicate / same-module |
| [386](../tests/parsing/subsettrans/terms.miz#L386) · 21853..22084 | local | 1 · PilotTargetDef · 22069..22083 | Predicate / same-module |
| [447](../tests/parsing/subsettrans/terms.miz#L447) · 26232..26502 | local | 2 · PilotLayoutDef · 26434..26448 | Predicate / same-module |
| [475](../tests/parsing/subsettrans/terms.miz#L475) · 28158..28321 | local | 2 · PilotLayoutDef · 28306..28320 | Predicate / same-module |
| [480](../tests/parsing/subsettrans/terms.miz#L480) · 28569..28706 | local | 2 · PilotCandidateAtDef · 28686..28705 | Predicate / same-module |
| [496](../tests/parsing/subsettrans/terms.miz#L496) · 29765..30086 | func | 3 · PilotChildrenDef · 30054..30070 | Functor / role |
| [580](../tests/parsing/subsettrans/terms.miz#L580) · 35559..35709 | local | 3 · PilotTermTableDef · 35671..35688 | Predicate / same-module |

Every refused declaration was public. The 13 local labels comprise **11
predicate definitions and two Functor definitions**. Moving all 13 to another
module would therefore not by itself make all 13 eligible on this route.
The named predicate and the two local Functors illustrate why “public,”
“resolved,” “definition,” and “eligible citation” must remain separate.

| Processor | Input | Calls | First terminal result | Collected | Prerequisites passed / reached | Selected proved / reached |
|---|---|---:|---|---:|---:|---:|
| 194pre | 388 | 17 | 17 citation refusals | 0/17 | 0/0 | 0/0 |
| 194updated | 388 | 17 | 17 citation refusals | 0/17 | 0/0 | 0/0 |
| 194pre | 417 | 17 | 17 citation refusals | 0/17 | 0/0 | 0/0 |
| 194updated | 417 | 17 | 17 citation refusals | 0/17 | 0/0 | 0/0 |

Each row is one processor/input combination, with 17 changed goals. No
candidate is collected; prerequisite checks and selected proofs are unreached
for these controls. The exact failing occurrence was traced on pre-integration
#194/388 only. The other three combinations separately reproduce the
terminal citation diagnostic; they do not supply independent internal traces.

## Positive and negative controls

The following call counts apply separately to each of the four #194/input
combinations. No call proves a new auxiliary theorem or an original assertion.
“Prefix passed” is established by terminal release success or a breakpoint
at `mizar_kernel::checker::definitions::assertion`, after the complete
`check_definitions` loop. A candidate alone earns no prerequisite credit.

| Control family | Calls | Collected | Prefix passed | Prefix failed | Selected proved | Selected refused |
|---|---:|---:|---:|---:|---:|---:|
| Replace the whole list with eligible PilotExactDomain; keep the type-valid goals | 17 | 17 | 17 | 0 | 1 | 16 |
| Exact matching PilotExactDomain goal at 12599, 14238 and named 15728 | 3 | 3 | 3 | 0 | 3 | 0 |
| Six boundary mutations plus open and damaged producers | 8 | 3 | 2 | 1 | 1 | 1 |

The matching named 15728 call repeats the first family's passing input;
these are calls, not independent targets or new theorem counts. The sixteen
unrelated-citation refusals have eligible citations and successful prefixes;
they show no proof of the changed goals on this bounded replay path. No
mathematical counterexample is inferred from a failed replay.

At 12599 the six boundary mutations are:

- Replace the goal by `for T8x being set holds T8x <> T8x` and use
  PilotExactDomain: prefix passes, selected assertion is unproved.
- Add PilotNodesDef after PilotExactDomain, or put it first: both stop at
  `checker.definition.citation`. A useful extra theorem cannot launder an
  ineligible occurrence; neither order silently ignores it.
- Repeat PilotExactDomain on the same reflexive control goal: release accepts. A repeated
  eligible citation is not the same test as an ineligible additional citation.
- Use T8Absent: `name.unresolved: T8Absent`, before collection succeeds.
- Omit `by`: `subset.source.unsupported_or_inconsistent`, before collection
  succeeds on this quantified path. This is not a proof of the tautology.

Two further cases use the matching positive goal. Marking PilotExactDomain
`open` gives `checker.definition.citation`, with no candidate. Separately,
change only its final proof citation from PilotExactDef to FolPairDef:
collection succeeds, but prerequisite replay returns `kernel.theorem.unproved`
without entering the selected-assertion function. The latter is **not** a
selected-proof refusal. Negative controls fail at the reported stage;
pre-target stops receive no intended-Kernel-rejection credit.

For the newly measured input/processor combinations, the unchanged tracked
four each give collection 4/4, prerequisites 4/4, selected proofs 1/4 and
selected refusals 3/4. Only **31790..31813** passes, after its actual write.
The other original positions are 11838..11958, 18210..18258 and 32207..32316.
The #125/#183 and #125/pre-integration-#194 scores remain the existing 1/4.
Do not add control passes to that score or use an unproved preceding assertion.

## Countermeasure candidates, with eligibility intact

The pinned [§§16.5–16.5.1][citation-spec] assigns meaning to module-local
results and defining axioms, including Functor labels. The measured refusals
are restrictions of these comparison collectors, not a claim that the
specification bans those citations. [§20.4.2][assertion-spec] still requires
the full assertion at its actual program point.

1. **Same-module labels (13).** A future bounded collector could admit the
   original earlier declaration from its own environment, with its exact
   defining formulas, checked declaration/proof prerequisites, source order,
   original identities and type/state guards. This needs separately authorized
   upstream work. A new mathematical dependency module is another candidate,
   but moving definitions changes identities and may create a cyclic import;
   a checked correspondence and an acyclic dependency plan are required.
   The two local Functors would still need the next remedy. No “make public”
   edit solves these already-public refusals.
2. **Functor defining labels (three imported, two hidden behind locality).**
   Prefer a genuinely proved, explicit public theorem exporting the exact
   result clause needed from pilot_take, pilot_first, pilot_children or the
   local node enumerators. Retain all Structure, set-result, witness and
   semantic guards and all existence/uniqueness obligations. Replacing a label
   by an unproved/open theorem or by an arbitrary existing theorem does not
   provide that clause. Extending the collector to checked defining formulas
   is a separate candidate, not permission to classify every definition as a
   theorem or change the Kernel.
3. **Named predicate at 15728.** An imported explicit public theorem proving
   the exact guarded predicate instance would satisfy this route's theorem
   role, if its prerequisites can be checked. A separately proved universal
   closure and a checked specialization are another candidate; merely adding
   a quantifier changes the requested goal and supplies no original proof.
   Preserve the original state/binding and resolve the independent T3 scan.

These are proposals, not measured repairs. Test every occurrence, both orders,
missing and ineligible additions, damaged producers, wrong owner/type, old
state and capture. Those Structure/state controls remain with T2/T3; they
are not duplicated here. Existing #126 auxiliary proofs cannot be counted
as success at a T8 program position without that actual selected check.

## Reproduction and custody

[Capture recipe](pilot-t8-citations.py) · [raw CLI outputs and stage records](pilot-t8-results.jsonl)
· [site inventory](pilot-t8-citations.tsv). The recipe constructs exact inputs
from Git objects, records the full input-manifest and changed-producer hashes,
selects complete statements by start, saves stdout/stderr/status, and optionally
localizes Kernel refusals without altering the checked path.
It asserts the 17-site partition, unique site identities, original hashes,
unchanged citation bytes and unchanged statement lengths. Artifacts from the
aborted development invocations are excluded from the retained results. The
four open-status captures were rechecked after making producer reconstruction
idempotent; all four streams and statuses matched.

Linux x86-64, Ryzen 9 5900X, Rust/Cargo 1.99.1, Python 3.12.3, GDB 15.1. Up to two
capture processes and one role-trace process ran concurrently. No timing,
throughput or memory comparison is claimed. The initial archive extraction
refused the updated revision's absolute `target` symlink; the source files
were already extracted, and the isolated build used a separate target.
A fresh reconstruction should skip that symlink as shown below.

The following is a fresh-rebuild recipe, not a claim that T8 rebuilt the two
shared S6 binaries. Run at this PR's repository root. `UPSTREAM` names an
existing clone containing all three fixed processor commits.

```sh
T8_WORK=$(mktemp -d)
python3 - "$T8_WORK" "$UPSTREAM" <<'PY'
import io, shutil, subprocess, sys, tarfile
from pathlib import Path
w, upstream = Path(sys.argv[1]), sys.argv[2]
p = Path('tests/parsing/subsettrans')
loader = (p/'imports.rs').read_text().split('    let refs =', 1)[0]
body = (p/'comparison/application.sh').read_text().split("<<'RS'\n",1)[1].split('\nRS\n',1)[0]+'\n'
revisions = {
 '183':'53d49bb51143d03f3f692177904b2c00d81f3b2e',
 '194pre':'cc91e16f3d1763c7cc6a31c94e0a48940d32efcd',
 '194updated':'9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07'}
for name, rev in revisions.items():
 d=w/name
 (d/'processor').mkdir(parents=True)
 data=subprocess.check_output(['git','-C',upstream,'archive',rev])
 with tarfile.open(fileobj=io.BytesIO(data)) as archive:
  members=[m for m in archive.getmembers() if m.name!='target']
  archive.extractall(d/'processor', members=members, filter='data')
 (d/'probe').mkdir()
 (d/'probe/application.rs').write_text(loader+body)
 toml='[package]\nname="proof-probe"\nversion="0.0.0"\nedition="2024"\n[[bin]]\nname="application"\npath="application.rs"\n[dependencies]\n'
 for dep in 'build checker frontend proof resolve session kernel syntax'.split():
  toml+=f'mizar-{dep} = {{ path = "../processor/crates/mizar-{dep}" }}\n'
 (d/'probe/Cargo.toml').write_text(toml)
 shutil.copyfile(d/'processor/Cargo.lock',d/'probe/Cargo.lock')
PY
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
export CARGO_PROFILE_DEV_OPT_LEVEL=2
for T8_PROCESSOR in 183 194pre 194updated; do
  export CARGO_TARGET_DIR="$T8_WORK/$T8_PROCESSOR/target"
  cargo build --offline --bin application --manifest-path "$T8_WORK/$T8_PROCESSOR/probe/Cargo.toml"
  cargo build --locked --offline --bin application --manifest-path "$T8_WORK/$T8_PROCESSOR/probe/Cargo.toml"
done
T8_TRACE=1 python3 docs/pilot-t8-citations.py "$T8_WORK" \
  "$T8_WORK/183/target/debug/application" \
  "$T8_WORK/194pre/target/debug/application" \
  "$T8_WORK/194updated/target/debug/application"
bash tests/parsing/subsettrans/test-launcher.sh
```

T8's actual invocations used the same script with groups `original tracked`
and `list eligible positive boundary`, first capturing and then tracing the
saved refusals with `T8_TRACE=1`. Captured calls are cached; a traced replay
runs the unchanged probe under GDB and saves its full stream. No invocation
of the wide S2/S6 processor census was needed. The existing inventory test
was separately given the S6 audit's completed work directory.

For the 17 precise role traces, build the pre-integration application separately
with `CARGO_PROFILE_DEV_OPT_LEVEL=0 CARGO_PROFILE_DEV_DEBUG=2`. In each
`runs/388-194pre-list-START/unit`, use GDB against that build:

```text
set debuginfod enabled off
set confirm off
set pagination off
break source_sequent.rs:4400
commands
silent
printf "TYPE-CHECK-RETURNED-OK\n"
continue
end
break source_sequent.rs:4410
commands
silent
printf "SAME-MODULE-OR-VISIBILITY\n"
print uses.len
print entry.kind
print entry.visibility
print reference.site.range
quit
end
break source_sequent.rs:4419
commands
silent
printf "ROLE\n"
print uses.len
print entry.kind
print entry.visibility
print reference.site.range
quit
end
run
```

The public visibility and exact source occurrence distinguish the first guard's
same-module cause from a visibility failure. Join the resulting occurrence to
the S6 resolved-original inventory, or repeat S6's symbol lookup. Do not force
returns or alter variables. Trace hashes in the site inventory identify this
author's raw captures; addresses in a fresh GDB capture can differ.

The retained matrix has 264 CLI calls: 68 newly measured original-site calls,
16 tracked-control calls, 68 list-preserving citation controls, 68 eligible-list
controls, 12 matching positive calls and 32 boundary calls. Four matching
named-positive calls repeat already measured inputs. The 17 role traces and
85 prefix-localization replays are separate GDB invocations, not extra targets.
The two reused #125 original baselines add no new T8 executions.

| Retained artifact | SHA-256 |
|---|---|
| pilot-t8-citations.py | `b29957253513067c1269039d12c58ccdd7c8bb8d685f44bb9c03dd9315ae81c9` |
| pilot-t8-citations.tsv | `40976304937f34faebbede10f8ee7e8d42383c36983d5294e05fcdeae9b158f3` |
| pilot-t8-results.jsonl | `886834ebd173248c2aeed48aaf34ccb6346d4c67f862df3904ce59e69805a751` |

Actual checks: the existing `test-launcher.sh` passed; the existing
`test-pilot-115.py` passed against the completed S6 #183 audit logs (115 matches,
wrong exits, modified streams and unexpected releases rejected). Invoking that
test initially without its required work-directory argument failed; the
corrected invocation reused existing evidence instead of rerunning S6.
The final recipe's input and stage assertions and `git diff --check` passed.
The #126-integrated original texts, launchers and expectations are unchanged.

This drafts and executes an investigation and bounded source-proof controls.
It changes no formal definitions, Formal pin, TCB, axioms, inference rules or
acceptance criteria. No whole-Algorithm typing, new original or auxiliary
proof, strict execution, independent R generation, integrated P ⇒ R validation,
M1c or G3 certification follows. Both Issues remain OPEN. The missing original
post-type-check measurements are the explicit blocker for completing T8.
Fresh independent review of this exact head is still outstanding; existing
signed S2/S6 evidence is linked without editing it. This report adds only the
missing input, stage and reproduction details requested by the
[research agenda](https://github.com/aabaa/mizar-evo-research/blob/main/research-agenda.md).

[formal-directive]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7862937773
[processor-directive]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7862933756
[s2]: https://github.com/aabaa/mizar-evo-formal/blob/f2dd6638ea5171d968801f2c93148df7f1315ccf/docs/pilot-115-s2.md
[s6-pr]: https://github.com/aabaa/mizar-evo-formal/pull/130
[s6-doc]: https://github.com/aabaa/mizar-evo-formal/blob/b269ca0971db1c123d4326b1ce45eed95233e7cb/docs/pilot-s6-paths.md
[s6-audit]: https://github.com/aabaa/mizar-evo-formal/pull/130#issuecomment-7862885636
[citation-spec]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L501-L536
[assertion-spec]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
