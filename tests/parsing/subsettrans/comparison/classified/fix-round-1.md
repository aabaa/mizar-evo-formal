# AA7 fix round 1 — checker correction and matched experiment

Refs [#60](https://github.com/aabaa/mizar-evo-formal/issues/60) and
[AA7](https://github.com/aabaa/mizar-evo-formal/pull/139#issuecomment-7872064316).
Owner dispatch 2026-12-20, registry `G-MF-AA7-AUDIT-NOTPASS-20261220`, option 1,
authorizes B2 saved-record hardening and B1 matched evidence acquisition only.
This is an author correction record. Independent re-audit belongs to the
orchestrator and remains pending.

The prior not-PASS audit `2026-12-20-aa7-audit-s2` at
`408748d511da3e1e4f7626fc5c4c781af83fd1a8` stands unchanged. Its report SHA-256 is
`e6a1609837a322255f2bf9a24bd988f5d715379b0e9f1b72f8e105f1a501441b`;
its evidence archive SHA-256 is
`8aec7ea3bb95722503502ead94868710073ee1150dd4c02d4e61d5e2a4135e38`.
The original [author archive](evidence.tar.xz), SHA-256
`74f7b59313a73fe74bf90723811ee0c47d8e802bb11e15c5805dd4b12e583e4a`, is unchanged.
Corrections below add no credit to the historical experiment's isolation claim.

## B2: retained-record checker correction

[check.py](check.py) now requires each collected selection's producer,
item count, slot and nonempty candidate. It checks the entire selection output
against the existing `docs/pilot-w4.tsv` digest, binding references, producer
span and candidate bytes as well. Collection stops must retain their diagnostic.
Prefix checks require the checked/Kernel result, complete ordered inventories,
and final theorem. The eight fixed [prefix output digests](prefix-stdout.tsv)
come from the unchanged historical archive's `before` records; all matching
`after` records agree. They are fixed before reading a candidate experiment.
These are byte-preservation baselines, not semantic definitions or new
mathematical acceptance rules.

Every trace and GDB command file is now compared. The only normalizations are
numeric identifiers following `process ` and the two explicit absolute run-root
prefixes. Exit status, breakpoint addresses, selected entries and all other
material bytes remain significant. Cross-run inode exclusion still covers
all files, including traces and differently named aliases.

The author regression script in the new archive runs on disposable copies,
blocks every non-Git subprocess launch and checks the saved source records'
hashes after completion. It reproduces the audit's exact three effective
mutations, rather than changing their statuses or expected diagnostics:

| Retained-record control | Observed result |
| --- | --- |
| Genuine saved records, unchanged | Accepted: 452 byte pairs, 62 normalized trace/command pairs, 39 judgments per run |
| Both stage-4 `32207.out` records lack producer/candidate | Rejected: `Missing/wrong producer or candidate payload` |
| Both stage-4 flat/linked outputs contain only `collected 615` | Rejected: `Missing local check result` |
| One stage-4 binding trace changes normal exit to code 01 | Rejected: `Material trace/command differs: binding.trace` |
| Permitted numeric process-ID change | Accepted |

B2 made **zero processor/proof executions**. The comparator validates records;
it does not authenticate their freshness. The audit's N1 limitation remains.

## B1: one matched isolated pair

Both runs use Formal/checker head
`3cb56eea5bcb647239fa46c433a3abb2d65eb13b`, tree
`7438bc5ac7aa38e521ae499f67ce66b8091c6bfb`. The preserved `staged.py` driver is
byte-identical to audited head `408748d5`; this code commit changes only the
record checker and its prefix baseline. Both standalone shallow clones have
clean worktrees, identical tracked files, no remotes, no Git common-directory
indirection and no alternates or HTTP alternates. Both use identical copied
runtime bytes and separate ordinary copies of the scratch package.

WITH additionally contains the frozen commit/tree-closure pack for
`5f06db67552db963bf3ba885d66ccd163360a4a7`. The full and short commit,
`051aae41e190f817dd96aa1bb0575ae11a6b5fba` tree, and
`f89f3e34986c033ad709a886322c5a0437d253d9` source blob resolve inside WITH and
are absent inside WITHOUT, before and after execution. Complete object
enumerations contain 464 objects in WITH and 445 in WITHOUT; the additional
pack carries 393 tree-closure objects, most shared with the target snapshot.
No frozen parent history or branch was changed.

Bubblewrap enforces a fresh root with separate user/mount/PID/network and
other namespaces, no capabilities, disabled further user namespaces, fresh
`/proc` and `/dev`, private `/tmp` and `/home`, read-only `/src` and `/runtime`,
and only that run's writable `/work`. System exposure is limited to `/usr`
and `/etc/ld.so.cache` plus internal library/bin symlinks. Launch closes extra
file descriptors, uses `/dev/null` stdin and clears the environment. A small
explicit environment selects the copied toolchain and private empty homes;
there is no inherited Git object or directory configuration. Network and
ancestor-process access cannot recover another object store. Enclosed mount,
namespace, capability, descriptor, environment, Git configuration and denied
host-path observations are retained before and after each run. WITHOUT has
no path to WITH, the host stores, the original checkouts or the source pack.

The three comparison probes reuse the historical build, with SHA-256s matched
against its archived build log. Probe sources, locks, build recipe and original
build observations are retained. Shared binaries, fixtures, host and system
tools can mask common defects; this controlled object-availability experiment
and record comparison do not independently validate the processor.

The exact enclosed command for each stage and both sides was:

```bash
python3 /src/tests/parsing/subsettrans/comparison/classified/check.py capture tests/parsing/subsettrans/comparison/staged.py /work STAGE
```

`b1/run.py` runs WITH then WITHOUT for stages 1 through 4, once each, and
compares all recorded stage files immediately after each pair. Any differing
judgment or material byte stops the launcher. The final hardened checker
also validates completed records against the fixed cases and output baselines.
The archive's `setup.md` records preparation commands and mounts; `b1/steps.json`
records full launcher arguments, statuses and offset-bearing times.

| Stage | Items per local/linked prefix | Selections | Ordinary byte pairs | Trace/command pairs | Observed pair result |
| --- | ---: | ---: | ---: | ---: | --- |
| 1 | 606 | 7 | 110 | 14 | Identical |
| 2 | 611 | 6 | 106 | 12 | Identical |
| 3 | 613 | 9 | 118 | 18 | Identical |
| 4 | 615 | 9 | 118 | 18 | Identical |

The pair exercised **39 judgments per run**: eight overlapping local/linked
proof prefixes and all 31 selections. Each run observed 13 accepted selections,
14 selected refusals and four collection stops, including all 13 changed
negative controls. The hardened final `check.py compare` returned 0 for all
**452 ordinary file pairs and 62 normalized trace/command pairs**. Complete
selected-client, assertion, stdout, stderr, status, item/slot and stage coverage
are retained in `judgments.json` and raw files; filenames or exit codes alone
supply no success credit. The exact reproduction interval is
`2026-12-20T08:04:50.979682+09:00` through
`2026-12-20T08:09:28.774153+09:00` on `dev-linux1`.

Original 32207 still reaches `kernel.theorem.unproved` at 601 items/slot 596;
after carrying the conditional it is still refused at 615/596. Original 31790
is accepted. The tracked score is **1/4**, with 11838 and 18210 outside scope.
No implementation adjustment was made to obtain judgment agreement.

Two preflight attempts stopped before any proof case: bubblewrap required
an explicit `--unshare-user`, then offline Cargo metadata needed `rustc` and
its runtime libraries. Their records remain in `b1/exceptions/`; the third
preflight succeeded for both sides. Each actual four-stage run had one attempt.
The launcher's recorded outer `cwd` field labels the evidence directory;
the actual outer invocation inherited the Formal worktree. All enclosed
commands correctly used `/src` via `--chdir`. `setup.md` records that label
correction separately. No proof case was repeated for a record defect.

## Scope, pins and passive parallel-evidence/v1

Fragment: TR-02/P0 SubsetTrans W4, #126's 417-item parsing input and 31-source
package. Formal specification remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` /
`66a834ce653e86ebf4b8a3555feba0e67c6519fb`; comparison processor remains
`feccac0b3b0517176e1755004126e71c564f3b9f` /
`b1cebdbd0c5817fe67963d9b878d1b7263de56f2`. [W4](../../../../../docs/pilot-w4.md)
retains the pinned specification citations and separate proof/acceptance
boundaries. No formal definition, Tracer semantics, axiom, inference rule,
TCB, source slice, original source, acceptance criterion or pin changed.
PR #134 remains frozen; no branch there was touched. Nothing was pushed,
opened, merged or closed, and no audit agent or self-audit was run.

Drafted: the correction and this record. Mechanically checked: the stated
record comparisons and author regressions. Executed: only B1's bounded
local/linked prefix and selected proof probes, plus setup/record commands.
Proved: no new mathematical result. This establishes no faithful source
parsing, strict Algorithm pilot execution, independent R generation,
P ⇒ R validation, original 32207 success, M1c or G3 completion.

The archive's `parallel-evidence.json` supplies passive `parallel-evidence/v1`
notes: project `aabaa/mizar-evo-formal#60`, proof target
`AA7/TR-02/P0/W4/32207-preservation`, the owner-dispatch/audit statement
revision, B2/B1 scope, pins and exact tested head/tree, host `dev-linux1`, run
`aa7-fix1-20261220`, WITH/WITHOUT attempt 1 each, actor
`Codex implementation agent /root`, actual session identifiers and
all offset-bearing step start/end times. One author actor ran sequentially
with no delegation. Raw bytes, commands, availability and access observations
are observed; preservation beyond the exercised cases is not established.
Token usage, CPU time, peak memory, effective model identity, per-case times,
preparation times and B2 start/end times are **未計測**, each with its missing
instrumentation or unavailable-telemetry reason. No zero is inferred.

The actor session/thread identifier is
`01a29087-9a12-7081-aaf0-19073d4f8792`. The bounded inference is that removing
frozen-object availability under the recorded isolation leaves the exercised
judgments unchanged; the direct observations remain the captured bytes and
commands.

## New evidence and validation

[Fix-round-1 evidence](fix-round-1-evidence.tar.xz): **2,937,588 bytes**, SHA-256
`c11d3f28d2f526d8771bd50c4afbc9751e3d164c796bd14ff640079ec2954f78`,
1,164 entries including the manifest. Packaging read back every file byte,
symlink target and the complete inventory. It retains raw outputs and inputs,
B2 mutation bytes/results, B1 enclosure observations and commands, judgments,
target source snapshot, frozen object pack for reconstructing WITH, probe
sources/locks/build provenance, and passive notes. Executable runtime binaries
are identified by their observed hashes and the original rebuild recipe.

Actual command families and results (full expanded argv in the archive):

```bash
E=/tmp/aa7-fix1-20261220
C=tests/parsing/subsettrans/comparison
python3 "$E/b2/check-records.py" "$PWD" "$E/saved" "$E/b2" /tmp/aa7-classified-20261220/with-objects /tmp/aa7-classified-20261220/without-objects
# Exit 0: genuine and benign metadata accepted; three disclosed mutations rejected.
python3 "$E/b1/run.py" preflight
# Third setup preflight: exit 0 for both sides; earlier exceptions retained.
python3 "$E/b1/run.py"
# Exit 0: eight stage invocations once; no material differences.
python3 "$E/b1/with-source/$C/classified/check.py" compare "$E/b1/with" "$E/b1/without" "$E/b1/with-source" "$E/b1/without-source"
# Exit 0: 452 ordinary pairs, 62 normalized trace/command pairs, 39 judgments/run.
python3 "$E/record-summary.py"
# Exit 0: complete coverage, client/output identities and initial/final isolation linkage.
python3 "$E/package.py"
# Exit 0: complete artifact read-back by actual bytes.
git diff --check
# Exit 0.
```

These commands document completed observations, not a request to repeat the
proof probes. Re-audit and owner review are outstanding; the old audit verdict
has not been replaced. No full retest was run.
