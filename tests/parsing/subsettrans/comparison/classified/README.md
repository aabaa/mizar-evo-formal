# Preserved W4 inputs (AA7)

Refs [#60](https://github.com/aabaa/mizar-evo-formal/issues/60),
[AA7 on #139](https://github.com/aabaa/mizar-evo-formal/pull/139#issuecomment-7872064316)
and [Y4 on frozen #134](https://github.com/aabaa/mizar-evo-formal/pull/134#issuecomment-7867318437).
These are the only bytes from T6 consumed by the main-base
`6e8c8f0488f50b545574c57e3f4d6731195402e5` W4 driver.
They retain the original comments, whitespace, imports and LF endings.

Source: aabaa/mizar-evo-formal,
commit `5f06db67552db963bf3ba885d66ccd163360a4a7`,
tree `051aae41e190f817dd96aa1bb0575ae11a6b5fba`,
path `tests/parsing/subsettrans/comparison/classified.miz`,
Git blob `f89f3e34986c033ad709a886322c5a0437d253d9`.
The complete source has 10,105 bytes, 268 lines, SHA-256
`e7f287fed99456a67ebc1925ae502b22ef62504625ab918de4000822b5f8345e`.
It remains in frozen #134; AA7 preserves only the consumed slices.

Line ranges are inclusive and one-based; UTF-8 byte ranges are half-open.

| Preserved file | Source lines | Source bytes | Length | SHA-256 |
| --- | --- | --- | ---: | --- |
| [read.miz](read.miz) | 1–16 | [0,679) | 679 | `02f23302bf5dd7bc80010f95f3ad5f8bf9969a86ca5da1829d33d1de6b51b860` |
| [projection.miz](projection.miz) | 74–145 | [2794,5129) | 2335 | `8a93e4523ee3ddf2b0d767abb755f4081968935d63609d4b2d34b341f961665f` |

`read.miz` contains PilotNoConflictDef and PilotActualGet.
`projection.miz` contains PilotNestedTag, PilotTagPair, PilotNodeTag and
PilotReadProjection. The latter slice is an appended fragment, not a
standalone module. No definition or proof body was edited.

[staged.py](../staged.py) checks the slice hashes and writes scratch
`classified.miz` as `read.miz` at stage 1, then `read.miz + projection.miz`
at stages 2–4. The latter concatenation has 3,014 bytes, SHA-256
`1b1baadde6f87878a4618bb92eb508e0c599665942ca01e7e0d4ba886eb9194b`.
It retains the scratch module name, declaration order and source offsets.
The driver also flattens these same bytes into the local proof input and
imports them for comparison clients through [staged.miz](../staged.miz).
Repository search found no other runtime reader of the frozen source.

The fragment is TR-02/P0 SubsetTrans W4: the #126 417-item parsing input,
31 Mizar sources, comparison processor
`feccac0b3b0517176e1755004126e71c564f3b9f` / tree
`b1cebdbd0c5817fe67963d9b878d1b7263de56f2`.
The Formal specification remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`; its cited rules and the
historical proof status are in [W4](../../../../../docs/pilot-w4.md).
Preservation does not establish source fidelity, Tracer execution,
independent R generation, P ⇒ R validation or the original 32207 proof.
Tracked accounting stays 1/4, with only 31790 successful; 11838 and 18210
are outside this reproduction. PR #134 remains frozen and Draft.

## Reproducing the preservation comparison

Use the **build sections only** in [W4's recipe](../../../../../docs/pilot-w4.md#reproduction)
to produce `W/processor.rev`, `W/unit` and `W/target/debug/{direct,imported,application}`
at the comparison processor above. That build needs no T6 source object.
Use Rust/Cargo 1.99.1, Python 3.12.3 and GDB 15.1, with an offline Cargo
cache and permission to trace local children. The pinned syntax inventory
probe alone cannot execute this W4 comparison.

For the old-path comparison, `SOURCE` is a checkout of the main base above
whose object database can resolve T6. `CLEAN` is a shallow standalone clone
of the AA7 implementation commit. It must have no alternate object database.
`BUILD` is the completed build directory. Choose a fresh `E` directory;
never reuse or overwrite observations. Run sequentially from the AA7 root:

```bash
set -euo pipefail
C=tests/parsing/subsettrans/comparison
CHECK=$PWD/$C/classified/check.py
mkdir -p "$E/before" "$E/after"
for run in before after; do
  cp -r "$BUILD/unit" "$E/$run/unit"
  cp "$BUILD/processor.rev" "$E/$run/processor.rev"
  ln -s "$BUILD/target" "$E/$run/target"
done
git -C "$SOURCE" cat-file -e 5f06db67
! git -C "$CLEAN" cat-file -e 5f06db67
! git -C "$CLEAN" cat-file -e 051aae41e190f817dd96aa1bb0575ae11a6b5fba
test ! -e "$CLEAN/.git/objects/info/alternates"
test -z "${GIT_ALTERNATE_OBJECT_DIRECTORIES-}"
for stage in 1 2 3 4; do
  (cd "$SOURCE" && python3 "$CHECK" capture "$C/staged.py" "$E/before" "$stage")
  (cd "$CLEAN" && python3 "$CHECK" capture "$C/staged.py" "$E/after" "$stage")
done
python3 "$CHECK" compare "$E/before" "$E/after" "$SOURCE" "$CLEAN"
```

The capture wrapper saves each actual client before the next mutation.
The comparator requires all 8 local/linked proof prefixes and all 31
selections (7/6/9/9), including the 13 changed negative controls and original
32207 refusal. It compares actual generated file bytes, stdout, stderr and
statuses; it also checks the selected assertion bytes and GDB entry counts.
It rejects missing cases and shared evidence inodes, including differently
named hardlinks. It requires producer/candidate payloads and complete
check/theorem inventories. Selection output digests are bound to W4's TSV;
[prefix output digests](prefix-stdout.tsv) are bound to the unchanged
historical archive below, not generated from the records being checked.
Trace and GDB command bytes are compared after replacing only numeric
process IDs and the two explicitly supplied run-root prefixes.
Each selection must also retain its exact GDB command, breakpoint observation,
expected selected-entry count and one final terminal outcome agreeing with
the saved exit status (GDB prints nonzero codes in octal).
This is an implementation preservation check, not an independent audit.
Keep completed evidence after a record defect; repair the record separately
without repeating processor checks.

The AA7 fix-round-1 correction and matched experiment are recorded separately
in [fix-round-1.md](fix-round-1.md). Historical observations below retain
their original scope and limitations.
The retained-record-only B2-R1 correction is recorded in
[fix-round-2.md](fix-round-2.md); it repeats no processor/proof checks.
The current paired-experiment evidence is
[fix-round-3.md](fix-round-3.md) and its new archive, measured on
`080d2fc2` / tree `6d30ebc1`. It records agreement and the recoverable
historical-pack limitation of that exact target snapshot; prior records stand.

## Author observations, 2026-12-20

The tested implementation is `a80f4cd856e10ba8b56e3d0ce2d4745034fa26fa`,
tree `432bd6097fad048f5bf9580d1cdff46efa3ed4df`, against the main base above.
The later evidence commit adds this record and its archive only.
Both paths ran once, sequentially, on `dev-linux1` (Linux x86_64), using
the tool versions and isolated build recipe above. The same freshly built
probe binaries served both paths; shared probe, fixture, host or toolchain
defects remain outside this preservation comparison.

| Stage | Items per local/linked prefix | Selections per run | Observed comparison |
| --- | ---: | ---: | --- |
| 1 | 606 | 7 | Identical input bytes, stdout, stderr and statuses |
| 2 | 611 | 6 | Identical input bytes, stdout, stderr and statuses |
| 3 | 613 | 9 | Identical input bytes, stdout, stderr and statuses |
| 4 | 615 | 9 | Identical input bytes, stdout, stderr and statuses |

`check.py compare` returned 0 after comparing 452 file pairs by actual
bytes. Each run completed eight overlapping proof-prefix checks and all
31 selections: 13 accepted, 14 refused at the selected proof and four
collection stops. The 13 changed negative controls were exercised.
Original 32207 was refused with `kernel.theorem.unproved` after 601
declarations; the same assertion after carrying the conditional was also
refused with 615. Original 31790 passed. No tracked score change.
The standalone clone could not resolve the full frozen commit, its short
name or its tree either before or after the reproduction; it had no
alternate object database.

The record checker also rejected three altered **copies** of the completed
observations: changed stdout with unchanged exit 0, a missing required
invocation and a differently named hardlink to the other run's stdout.
No proof probe was repeated for these checks. The sandboxed GDB preflight
could not trace `/bin/true`; local tracing permission was granted and a
preflight succeeded before the reproduction began. No reproduction case
was stopped or repeated for this environment exception.

[Unsigned raw evidence](evidence.tar.xz): 182,120 bytes, SHA-256
`74f7b59313a73fe74bf90723811ee0c47d8e802bb11e15c5805dd4b12e583e4a`.
Its 1,089 entries contain a per-file hash manifest, both runs' exact inputs,
raw streams, statuses, GDB traces, commands, probe sources and locks,
record-check results and passive `parallel-evidence/v1` notes with
offset-bearing stage times and unmeasured fields. It contains no binaries
or Git object database. The package was read back and every entry compared
to its captured bytes. Independent orchestrator audit and owner review
remain pending.
