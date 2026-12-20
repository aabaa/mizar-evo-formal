# AA7 fix round 3 — target-version paired evidence replacement

Refs [#60](https://github.com/aabaa/mizar-evo-formal/issues/60) and
[AA7](https://github.com/aabaa/mizar-evo-formal/pull/139#issuecomment-7872064316).
Owner decision 2026-12-20, registry
`G-MF-AA7-FIX2-AUDIT-NOTPASS-20261220`, option 1, authorizes this
target-version paired experiment and new evidence only. This is an author
execution record; independent re-audit remains the orchestrator's task.

Both environments actually ran on the specified target:

- Target head = measured WITH head = measured WITHOUT head:
  `080d2fc2f0467949b7e7b0925181a56c239bb565`.
- Target tree = measured WITH tree = measured WITHOUT tree:
  `6d30ebc1c8ee5ee4dc8cecf417aa02b5b51c5f2f`.

All **426 tracked files** match that target in both standalone source copies.
The new archive's `target-version.json`, all enclosed preflight/initial/final
inspections, tracked-byte manifest, exact `source.tar` snapshot and raw target
commit/tree objects retain this binding. The later evidence commit is not
claimed to be the measured revision.

This [new paired record](fix-round-3-evidence.tar.xz) replaces the round-1
pair as the target-version evidence. The prior archives, correction records
and audit run directories remain unchanged. In particular, the not-PASS
report from `2026-12-20-aa7-fix2-audit-s2` remains at SHA-256
`ec817457b64185d261896b41b9befc4d413523579892ab20b5fba313215180cd`
(recomputed here; signature Good as supplied by the dispatch). Its B3
finding and prior B1/B2 judgments are not rewritten.

## Actual experiment and comparison

The round-1 `b1/run.py`, `runtime/inspect.py`, probe/runtime bytes, inputs,
fixed case inventories, stage order, enclosure and saved-evidence layout
were reused unchanged. Launcher and inspector bytes were also compared
against the committed round-1 archive. Both source copies have the same
target; only WITH's Git database receives the historical frozen pack.
WITH has 469 enumerated objects and WITHOUT 450, unchanged before/after.
The full frozen commit, short commit, tree and source blob resolve in WITH
and fail in WITHOUT. No remotes, alternates or shared Git directory are used.

Each side runs in the historical bubblewrap enclosure with private
namespaces and output storage, read-only `/src` and `/runtime`, cleared
environment and inaccessible host object stores. There was one successful
preflight and one attempt per side for each stage, WITH then WITHOUT,
sequentially through stages 1–4. No generated observation was carried into
either run. Full setup, mounts, argv, versions, streams and offset-bearing
times are retained. Python is 3.12.3, GDB 15.1, Git 2.43.0 and Cargo 1.99.1.

| Stage | Items per local/linked prefix | Judgments WITH / WITHOUT | Byte pairs | Normalized trace/command pairs | Actual agreement |
| --- | ---: | ---: | ---: | ---: | --- |
| 1 | 606 | 9 / 9 | 110 | 14 | Identical |
| 2 | 611 | 8 / 8 | 106 | 12 | Identical |
| 3 | 613 | 11 / 11 | 118 | 18 | Identical |
| 4 | 615 | 11 / 11 | 118 | 18 | Identical |
| Total | Overlapping prefixes | **39 / 39** | **452** | **62** | **Identical** |

Each environment produced 452 ordinary stage files and 62 trace/command
files covered by the pairwise comparison. Each observed eight local/linked
prefix judgments and all 31 selections: **13 accepted, 14 selected refusals
and four collection stops**. All 13 existing changed negative controls ran.
The actual counts equal round 1; no record was adjusted to force agreement.

The **unchanged checker accepted** these genuine records, exit 0. Its
SHA-256 remains
`3189da463c4536d3374f9696bb9801fe43b3cd500d7890a9d5bce74a403411c7`.
It checks complete per-side judgments and fixed output identities before
comparing actual material bytes. Only process IDs and explicit run roots
are normalized in traces/commands. The comparison and packaging leave all
captured observation bytes unchanged; their before/after hashes are retained.

MF8 coverage self-check: all eight stage invocations actually ran once;
each side has all required 39 nonempty case records, including the 13
negative controls, full prefix/theorem inventories, captured client/assertion
bytes, producer/candidate payloads, statuses, diagnostics and GDB terminal
outcomes. Raw records and checker output supply the evidence; aggregate
counts, filenames and wrapper exits alone supply no credit. Earlier B2
regressions and audit counterexample searches were not repeated.

Original 32207 remains `kernel.theorem.unproved` at 601 items/slot 596,
and after carrying the conditional at 615/596. Original 31790 is accepted.
Tracked accounting stays **1/4**; 11838 and 18210 are outside scope.

## Source-availability limitation

The exact target tree already includes `fix-round-1-evidence.tar.xz`, whose
contents include `b1/frozen.pack`. Those tracked bytes remain accessible in
both `/src` snapshots. WITHOUT lacks the frozen objects in its Git database,
but that archived pack is a recoverable equivalent. The unchanged historical
inspection checks database lookup and enclosure isolation; it does not
establish absence of every usable equivalent in the complete target files.

This new observation limits the absence claim. No historical archive was
removed or concealed, no target file or experimental code was changed to
address it, and no prior audit verdict or fixed criterion is altered.
The exact-target pair and record comparison completed; this author record
does not claim independent-audit PASS. Shared historical probe binaries,
fixtures, host/system tools and capture tooling can also mask common errors;
there was no fresh processor rebuild.

## Commands, retained evidence and scope

Actual commands, with `E=/tmp/aa7-fix3-20261220`:

```bash
# Actual outer cwd is E/b1, matching the unchanged launcher's recorded cwd.
python3 run.py preflight
python3 run.py
# Both exit 0; eight stage invocations once, all four pair comparisons agree.

# From the authorized Formal worktree; record-only commands:
python3 /tmp/aa7-fix3-20261220/summarize.py
# Exit 0; invokes unchanged check.py compare on the two completed records.
python3 /tmp/aa7-fix3-20261220/package.py
# Exit 0; every packaged byte/symlink and the complete inventory read back.
git diff --check
# Exit 0, also checked for the staged evidence-only change before commit.
```

The actual enclosed stage command is unchanged:

```bash
python3 /src/tests/parsing/subsettrans/comparison/classified/check.py capture tests/parsing/subsettrans/comparison/staged.py /work STAGE
```

The archive retains `setup.md`, the unchanged launcher and inspector, all
raw stage outputs/inputs/commands/traces, inspections, judgments, comparison
output and times, coverage, byte manifests, target snapshot, historical
frozen pack and probe sources/locks/build provenance. Historical build
linkage records retain their historical revision; `target-version.json`
supplies this experiment's measured revision. Executable binaries are
identified by recorded hashes and the retained rebuild recipe.

Archive: **5,821,180 bytes**, **1,130 entries**, SHA-256
`26998a4dbc5543d3f83dd24a00b48d1a8565a6f6a153fdc196fcea9e485a8e70`.
Packaging read-back interval:
`2026-12-20T10:17:43.975812+09:00`–`10:17:48.178548+09:00`.

After packaging, all 1,028 regular stage-record files were extracted to fresh
`E/packaged-check` storage. Every extracted byte matched the archive and its
manifest. From the authorized worktree, the required final saved-record
confirmation was:

```bash
python3 tests/parsing/subsettrans/comparison/classified/check.py compare /tmp/aa7-fix3-20261220/packaged-check/b1/with /tmp/aa7-fix3-20261220/packaged-check/b1/without /tmp/aa7-fix3-20261220/b1/with-source /tmp/aa7-fix3-20261220/b1/without-source
# Exit 0; identical four stage summaries, 452 byte pairs, 62 trace/command pairs.
```

The combined extraction/check interval was
`2026-12-20T10:19:45.416009+09:00`–`10:19:45.908688+09:00`;
stderr was empty and stdout was byte-identical to the retained comparison
output. Extracted bytes remained unchanged afterward. This was a record-only
check of the packaged observations, with no processor/proof rerun.

Fragment: TR-02/P0 SubsetTrans W4, #126's 417-item parsing input and
31-source package. Specification remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, tree
`66a834ce653e86ebf4b8a3555feba0e67c6519fb`; comparison processor remains
`feccac0b3b0517176e1755004126e71c564f3b9f`, tree
`b1cebdbd0c5817fe67963d9b878d1b7263de56f2`.
[W4](../../../../../docs/pilot-w4.md) retains the pinned specification
citations and acceptance boundaries. No formal definition, source slice,
checker, driver, pin, TCB, axiom, inference rule or acceptance criterion changed.
PR #134 remains frozen. No upstream edits, delegation, self-audit, full retest,
push, PR, merge or closure occurred.

Drafted: this evidence record. Mechanically checked: the unchanged
saved-record comparator and archive byte read-back. Executed: the bounded
local/linked prefixes and selected proof probes, setup and record commands.
Proved: no new mathematical result. Strict Algorithm pilot execution,
independent R generation and P ⇒ R validation gain no credit. No original
32207 proof, source-fidelity assurance, M1c or G3 completion follows.

## Passive parallel-evidence/v1

Project `aabaa/mizar-evo-formal#60`; proof target
`AA7/TR-02/P0/W4/32207-preservation`. Statement revision: the owner dispatch
and not-PASS report identified above, with original assertion `[32207,32316)`
SHA-256 `b1b01fd7d5c80918e30727b755a6818756eddf2b16b4576d849d6e6a5bba2a9a`.
Scope: this exact-target pair and evidence replacement only; pins and measured
head/tree are stated above and in `parallel-evidence.json`.

Host `dev-linux1`; run `aa7-fix3-20261220`; attempt 1 per environment/stage,
one successful preflight. One sequential actor, `Codex implementation agent
/root`, no delegation. Session/thread
`01a29100-78a4-7370-a283-ba417f964bfd`.
Actual staged interval:
`2026-12-20T10:12:45.729026+09:00`–`10:17:24.416603+09:00`;
record comparison:
`2026-12-20T10:17:28.000570+09:00`–`10:17:28.224720+09:00`.
All individual offset-bearing step times and preparation times are in the
archive. Observed: target identity, bytes, commands, judgments and Git-object
lookup/access observations. Inferred within this bounded setup: the exercised
judgments agree under the changed Git database availability. General source
independence and mathematical correctness are not established.

Token usage and effective model identity are **未計測** because runtime
telemetry is unavailable (requested: Codex gpt-6.1-sol/high). CPU time and
peak memory are **未計測** because resource instrumentation was not installed.
Per-case proof times are **未計測** because clocks are recorded per stage.
Reading/report durations are **未計測** because separate timers were not
installed. No missing measurement is inferred to be zero.
