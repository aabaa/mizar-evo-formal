# Mixed reconstruction steps and shift leaves for Formal #39 B

**18 distinct new auxiliary theorems passed the linked comparison across
two same-entry assemblies.** [BindingAdvanceIdentity](binding_identity.miz#L1019)
proves the successor step for every sort and cutoff. The full trace
induction stopped before collection. Neither general reconstruction
identity nor zero-shift identity for arbitrary supplied terms and formulas
has a checked proof here. All 19 [original statements](binding_lemmas.miz)
remain open, including the typed existence claim in BindingShiftZero.

## Mathematical scope

This [fragment](binding_identity.miz) uses the FOL-02/v1 definitions and
ASSURE-06/v1 comparison setting. See [binding.md](binding.md) for the
language specification at `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
§§9, 10, 12–14 and 16, and the pending predicate-parentheses extension.
The only definitions added are private predicates for a variable lookup,
fixed leaves, fixed prior rows, the shift lookup clause and a supplied
path. There are no changes to original sources, axioms, signatures,
freshness, pins, Kernel or TCB.

| Trial 18 indices | Checked implications |
| --- | --- |
| 415–416 | In a supplied argument rewrite, each pair of reads has an earlier term row. With all prior rows fixed, functionality transfers each output read to the input. PlanGraphEquality applies on their common length domain. |
| 417, 419 | A shift leaf supplies natural amount and cutoff and a variable input. For **every** paired lookup of a graph satisfying the zero-shift entry rule, BindingShiftLeafZeroIff then yields equality, including at unused keys. |
| 420–421, 424–428 | Application and atom retain the ordered argument graph. Equality uses two term rows. Negation and And, Or, Imp, Iff use formula rows. All and Ex use the actual successor cutoff. False has the same constant on both sides. The complete formula step is fixed under the prior-row hypothesis. |
| 422–423 | A displaced bound index is still bound at its actual addition endpoint. For arbitrary shift amount and test code b, the output equals Free(b) iff the input does. |
| 429–431 | If all earlier rows are fixed, a changed step witness must store a term-variable row and read its changed value from E. Identity on variable keys excludes that possibility. Sequence functionality and BindingDecode identify both node coordinates of the actual stored judgement. Splitting a successor prefix into earlier indices and the last index preserves identity. |

Trial 19 shares 422–423 as indices 412–413. Its **two additional**
theorems are 414 and 416. [BindingShiftVariableRead](binding_identity.miz#L1093)
extracts the actual leaf relation from a supplied variable shift certificate
at any cutoff. [BindingPathWitness](binding_identity.miz#L1149) characterizes
the terminal free-code read of one supplied finite child path. A natural
name matching that endpoint occurs at the root. There is no construction
or transfer of paths, paired-path theorem, global FV result, formation
proof or reconstruction existence claim.

## Exact input and replay

Formal #231 base `203e324161f342072eed1973c220f1063960d848`, tree
`3b1c272c61d21ca0c6554c1305b8f8ba826bc8ef`. The unchanged untracked
[formula dependency](binding_formula.md) came from parent patch SHA-256
`a58e9b42f5a5d4b0609869756fb4dd9360484a77f1a6becd7e3e02e3de38a7df`.
The original statement SHA-256 is
`4ded4f1b4cdc007802f6b321bb76cb18653456108cfe841be9aba915c5f7998d`.
The new 1,201-line source has SHA-256
`aea1c2523a094f553241012ea715a78a758a800d6cb60a092de96ad7a724cd5e`.

For each assembly start with a separate fresh copy of the supplied
seven-file `../evidence/base-package`. Verify it with
`(cd ../evidence/base-package && sha256sum -c ../base-package.sha256)`.
Its 454885-byte entry is exactly trial 18 of the parent, SHA-256
`6496fc8a68ecd6535688e9ce97cff2e838bb0b036697712892dfa22942affc6d`.
The first 412 items include the historical 81 and 48 results as
dependencies only. Leave all six other files byte-identical. From the
checkout root, set PKG to the fresh copy and TRIAL to 18 or 19. Append
one LF and the selected lines, retaining their line endings. The checked
units are these two cuts, with no whole-file verdict.

```sh
src=formal/fol/binding_identity.miz
entry="$PKG/src/fol/binding_results.miz"
chmod u+w "$entry"
case "$TRIAL" in
  18) ranges='1,1089p' ;;
  19) ranges='1,4p;349,449p;1090,$p' ;;
  *) exit 2 ;;
esac
{ printf '\n'; sed -n "$ranges" "$src"; } >> "$entry"
```

The prebuilt indexed comparator is at
`6a41df21970ca98c7549e5c134069dd03f91e567`, binary SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Use the binary path in argv[9] of `../evidence/old-started.json` as IMPORTED.
The equivalent invocation from each package directory, one at a time, is

```sh
env -i HOME="$HOME" PATH="$HOME/.local/bin:/usr/bin:/bin" \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CUDA_VISIBLE_DEVICES= \
  HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none \
  GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_results indexed </dev/null
```

| Trial | Items | Wall / CPU seconds | Entry SHA-256 | Stdout SHA-256 |
| --- | ---: | --- | --- | --- |
| 18 | 432 | 16.177 / 15.395 | `95b167fd85dc804558d5380ff87c31d4565345d74fad83d51b8f3d914a6ea5a7` | `1e03f875cf9de9ba1d01c5eb63915059456b219ec4ed301c7ae5008c7563817a` |
| 19 | 417 | 14.687 / 14.194 | `47f0b728092574cff85e42e96bf2d50f86ba3ee000429a09a16cf1fa86d7380f` | `45fbe6e660309094e3d01d9f8bbe66b14c29cc11794853639804dab172244f63` |

Both exited 0 on 2026-12-26 UTC with empty stderr, Kernel schema 1,
zero registration views and indexed proof steps for each listed theorem.
No standalone checks, typed-collector attempts, builds, pilot execution,
R generation or P ⇒ R validation were performed. No pin acceptance or
reusable theorem artifacts are claimed. Independent root audit is pending.

## Blockers, controls and evidence

Trials 16 and 17 both returned `load: invalid edition-bound frontend`
before collection. The exact trial 17 addition beyond the accepted
successor step is the bad-prefix set and BindingTraceIdentity in the
saved candidate. The message gives no failing line or specific cause.
The repeated result stopped that branch. Trial 18 retains the unchanged
successor step. The remaining argument would need to exclude all bad
prefixes up to the full length, use the actual final read of FolRebuildDef,
then apply the zero-shift graph result.

Trials 01, 03, 06 and 12 stopped at
`subset.source.unsupported_or_inconsistent`. Trials 04–05, 07, 14 and
20–21 returned `kernel.theorem.unproved`. The direct term-step proof
was dropped after 05. Trial 09 preserved its two unchanged constructor
proofs. Trial 13 uses first-difference inversion instead. Trials 20–21
attempted to combine two supplied paths at shifted variable endpoints.
Neither passed. Trials 02, 08–11, 13, 15, 18 and 19 passed with overlapping
content. Failed candidates and shared rows add no credit.

Both negative controls reached `kernel.theorem.unproved` and exited 1.
Trial 22 (432 items) moved the leaf identity guard to the empty graph
in the advance theorem. A one-row run using E to change Free(0) to
Bound(0) at cutoff zero witnesses the problem. Trial 23 (417 items)
read the putative endpoint at position zero instead of k. A path from
Not(Free(0)) to Free(0) separates those reads. These are informal
counterexamples to the mutations.

The sibling evidence directory contains `identity-index.tsv` (timing,
exit and hashes), `identity-results.tsv` (individual diagnostics and
hashes), `identity-theorems.tsv` (indexed results), and `author/<trial>/`
with the package, exact appended source, original statements, input hashes,
argv, stripped environment, exit, both streams and SHA-256 manifest.
`python3 ../evidence/audit.py` checked 23 distinct entries, their manifests
and fixed inputs, both cuts and the 18 distinct theorem names and proof
indices. The initial read-only package copy under `setup-readonly-copy`
never launched a processor.
