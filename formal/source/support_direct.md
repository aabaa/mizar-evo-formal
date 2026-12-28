# Direct keys in SRC-06/v1 support

[TrSupportDirect](support_direct.miz) passed one isolated linked comparison
for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39). For all sets
O, D and K, `tr_support(O, D, K)` implies every set d in D belongs to K.
There is **no official Formal acceptance**. No original file or pin changed.

[TrSupportDef](proof_obligations.miz#L65-L74) requires finite D and K, a row
at every direct key, and an exact equivalence for each set k. The proof
instantiates the entire equivalence at d, naming the inner row key i.
Membership in D proves the first disjunct even if the row has no dependencies.
The witness for a member of K equal to d is d itself. The last step eliminates
that witness. See pinned [§§9.9.3–5][pred] and [§§16.3.3, 16.5.1][proof].

With D = `static_keys` and K = `stat`, this supplies the inclusion in the
[hand derivation](translation.md#declaration-and-extension-bounds).
Neither that draft nor Core #300 supplied a premise. The [typed boundary](translation_lemmas.miz#L139-L145)
and [ledger transitivity](translation_lemmas.miz#L51-L54) remain open.
The [binder order and Structure arguments](structure-set.md#coverage-and-evidence)
of the larger development were outside the comparison. No full-module or
standalone local check, pilot execution, R generation or P ⇒ R validation ran.

## Inputs and prior evidence

Formal base `c55f93bc8db0ac70fe49461a0ae3875a5862b54f`. Before invoking
the comparator, I searched local Git history across refs, prior Formal
reports, source copies and saved STOP cases for the support predicate,
definition and boundary. I found no equivalent checked result or stopped
comparison. The [#14 parser failures](translation-review.md#actual-commands-and-results)
covered whole files at the official pin. The [#300 observation](structure-set.md#coverage-and-evidence)
covered formula collection. Neither was repeated. This search excludes
remote-only records.

Each fresh package had three Mizar modules, **12 definitions and one theorem**
by source count. No prior theorem or open declaration was included. From
frozen #350 `fd43b57bd2edc065faa20dad4195af9913a0a914`, unchanged at the
base above, the following selections preserve complete definition blocks.
The imports select the dependency closure only.

- `src/fol/syntax.miz` used `sed -n '8,10p;24,27p;172,204p;213,244p'` on
  [FOL-01](../fol/syntax.miz). This includes the full chain through
  `fol_natural`, `fol_graph`, `fol_sequence` and `fol_finite`.
- `src/source/proof_obligations.miz` used one line `import ..fol.syntax;`
  followed by `sed -n '13,17p;65,74p'` on [the original](proof_obligations.miz).
  Both `tr_row` and `tr_support` retain their original set binders and bodies.
- `src/source/support_direct.miz` used [the proof](support_direct.miz) or
  one of the variants below. `src/lib.rs` was empty. The manifest and lock
  were the LF-terminated texts below, without dependencies or policy settings.

```toml
[package]
name = "formal"
version = "0.1.0"
edition = "2021"
[package.metadata.mizar]
edition = "2026"
```

```toml
version = 4

[[package]]
name = "formal"
version = "0.1.0"
```

## Four distinct comparison invocations

The binary matched the archived SHA-256 for [b909a5fa][cli], tree
`44340024bf08b11641e3910adcd7c2e1be615690`. The [driver][stage] calls
[staged definition checking][check] under its development policy. The CLI
reports package status without per-item counts or a reusable proof receipt.
Each invocation ran once in its own package under `/tmp/dg-support.wxo1ApBl/`.

```sh
B=/data/project/run-targets/dot-252-b909a5fa.epQhLnvA/debug/cargo-mizar
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 /usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=55:55 --as=2147483648:2147483648 -- /usr/bin/timeout --signal=KILL 59s "$B" mizar verify --offline --locked </dev/null >stdout 2>stderr
```

| Directory | Change relative to the linked proof | Exit | stderr |
| --- | --- | ---: | --- |
| direct | Keep lines 1–7, remove `..fol.syntax, ` from line 3 and append `  by TrSupportDef;` | 1 | U |
| instance | Keep lines 1–18, append `  thus thesis by Key, Exact;` and `end;` | 1 | S |
| witness | Unchanged | 0 | Empty |
| converse | Reverse D and K on line 7, use K on line 12 and D on line 19 | 1 | U |

All stdout streams were empty. U and S are the following raw stderr lines
respectively, each with one final LF.

```text
cargo mizar: formal: source.support_direct: kernel.theorem.unproved
cargo mizar: formal: source.support_direct: subset.source.unsupported_or_inconsistent
```

The [proof block collector][take] requires an explicit witness introduction.
The second input lacks one. The diagnostic alone does not localize the failure.
The converse control keeps the equivalence and all definition bytes fixed.
For a hand counterexample, let D = {1}, K = {0,1} and O consist solely of
`fol_pair(1,tr_row(0,0,0,{0},0))` using ordinal sets. The row adds 0 as
a dependency, so 0 belongs to K but not D.

### SHA-256

```text
d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d  cargo-mizar
5dc4c5c8116a5b9124fbfe3b1020203e73b6c25d34c11a7c1ca003c1e1c768ab  comparator Cargo.lock
52b8aaf80b2f53eed08ae6526b8d622ee9e6ab890fb1474d44a2d5b0881959c2  Cargo.toml
87df55dab1d39167008e48b6b2ccca96b51608a77e439b9715f18872b3dcaf30  Cargo.lock
57b2958f4ad209bca807fe1a98508fca7adb136460ad7aa90fc767afe12a7ed9  src/fol/syntax.miz
dc7ad25f128189228c6b953783f9cb699b5d778c9a7d0400d98fab8a6849bffb  src/source/proof_obligations.miz
7ec745ade7940dce455efebdd10b40ea38de36ec2f8d0b10ed6c5e9a242b0e13  original lines 67–73 including LF
41960e5f1db26e89f55b3b9cd12602c315a211fa3a6aec9ee42188e8384acb35  direct entry
bed0a7d762ec2dc62dbfd307a626e0a2d4265c21a05bdaa74ce9464c991d76e2  instance entry
15d6f87c039b679bd413359033d9633e0560f875338e1c97c29c0e4100c33657  witness entry
51de14b369a6d31a816a4d6c45e5dc48116e4f49445e01d452a41f6dc08253f0  converse entry
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  empty stream or file
86646d2eab3449f84cf715af592b2c12becda1dbf3dfe4ae8838ad953d44b61e  U
c57b2d894010eb5642d5dfc9b3ea3ca42e2b31afb889e6b8b20a73ef03f71bd5  S
```

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[cli]: https://github.com/aabaa/mizar-evo/commit/b909a5faba5cb31877c17e0d6f6359db3972eb55
[stage]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-driver/src/bin/cargo-mizar.rs#L1618-L1625
[check]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-proof/src/status.rs#L78-L139
[take]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3996-L4007
