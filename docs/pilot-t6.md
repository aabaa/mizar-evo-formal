# T6 · Classifying the type read at 32207

**The conditional proof checks locally and through imports. The original
assertion is still unproved.** Only post-write nonzero at 31790 passes
among the tracked four (1/4). This TR-02/P0 comparison on the #126 input
rechecks those two positions. It carries forward 11838 and 18210 without
a new verdict. [Formal dispatch](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7862937773)
and [processor dispatch](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7862933756)
remain open.

## What the proof needs

For the [hit in pilot_terms](../tests/parsing/subsettrans/terms.miz#L500-L530)
write N = I.nodes, n = count, z = pc_get(N,t) and k = pc_tag(z).
The [comparison module](../tests/parsing/subsettrans/comparison/classified.miz)
adds one predicate and ten theorems in scratch. Both the flattened and
public-import checks accept 612 declarations, including the same ten new
proofs. The counts overlap.

1. PilotActualGet specializes [PcGetValue](../formal/source/parsing.miz#L5281-L5285).
   The only new definition, PilotNoConflictDef, names its negative existential
   at N,t. PilotStoredRead and PilotSequenceRead use sequence shape, t in n,
   that guard and [type data](../tests/parsing/subsettrans/leaves.miz#L15-L20)
   to prove a successful read of the stored node in either case. In ordinary
   mathematics functionality at an in-range key excludes a conflict. The
   checked proof leaves that conversion explicit as a premise. A direct
   attempt to infer the negative existential from FolSequenceDef and
   FolGraphDef was unproved.
2. PilotNestedTag, PilotTagPair and PilotNodeTag follow
   [PcTagDef](../formal/source/parsing.miz#L4709-L4713) through
   [SrcNodeDef](../formal/source/syntax.miz#L293-L297) using PcRightValue
   twice and PcLeftValue once. PilotReadProjection proves both implications
   on z. It does not assert that every z has either shape.
3. PilotClassifyRead applies [PilotMatchedTag](../tests/parsing/subsettrans/binding.miz#L66-L104)
   to the data, read and projection at this same N,t,z. PilotClassifiedWrite
   transports the disjunction along tag = k. The initialization gives p₀ = s.
   On the object arm p₁ = o, otherwise p₁ = p₀. The proof derives
   p₁ ∈ pilot_selection(tag,o,s) and r ∈ pilot_writes(g,a,t,p₁,r)
   from the branch and r = pilot_open_row(g,a,t,p₁). It applies
   [PilotSelectionBinding](../tests/parsing/subsettrans/tables.miz#L384-L408)
   at tag and returns the binding at k by the same identity. No tag
   separation or serial inequality is required.
4. PilotReadBinding composes these results with the nested term in the
   original conclusion. Its extra guards must still be proved in the
   Algorithm. In particular a SrcInput owner guard cannot establish type
   data at the child. The scratch witnesses b,v,site,S are universally
   quantified. This supplies no group witness or instantiation at pilot_set.

This uses the unchanged pin's [old-state assignment rule][write],
[checkpoint obligation][assert], [quantified guards][quant] and
[evidence requirement][by]. No earlier unproved assertion is a premise.

## Measured first stops

| Selection | Calls | Collected | Declaration premises checked | Selected proof passed | Unproved | Unreached |
|---|---:|---:|---:|---:|---:|---:|
| Original 30101 through 30921, four selected sites | 4 | 0 | 0 | 0 | 0 | 4 |
| Original capture, selection, write, post-write nonzero | 4 | 4 | 4 | 4 | 0 | 0 |
| Original 32207 | 1 | 1 | 1 | 0 | 1 | 0 |
| Guarded scratch comparisons at 32207 | 4 | 4 | 4 | 4 | 0 | 0 |
| New citation alone at 32207 | 1 | 1 | 1 | 0 | 1 | 0 |
| Scratch mutations at 32207 | 5 | 5 | 5 | 0 | 5 | 0 |

Each call selects one complete assertion. Premise success means the
[Kernel declaration loop][prefix] passed. It gives no credit for the
logical antecedent. The replay checks actual entry to the selected check
under GDB for every kernel.theorem.unproved result. A complete reference
count alone gives no proof credit. All ordinary passes exited 0 with empty
stderr. All refusals exited 1.

* 30101 (data) stops at algorithms.unsupported_source_types. 30247
  (get) and 30921 (classification) stop at
  subset.source.unsupported_or_inconsistent. 30403 (read and projection)
  stops at checker.definition.citation on this candidate.
* 31118, 31249, 31609 and 31790 pass individually with 417, 224, 224
  and 224 items. The last checks the nonzero instance across the write.
  These four local successes are a different population from the tracked four.
* At **32207..32316** the original [PilotMatchedBinding](../tests/parsing/subsettrans/binding.miz#L106-L146)
  is slot 596 of 601, producer bytes 4148..5746. The prefix gets past
  PcAddDef. The selected proof fails. With only the citation changed to
  PilotReadBinding (slot 611 of 612) the same goal fails again.
  The [local suffix][suffix] starts at the tag capture, after the type
  evidence. Both checks replayed five earlier claims at slots
  508, 487, 500, 502 and 506 in order. These are selection, pre-write
  nonzero, write membership and the two transfer equalities. Neither
  replay provided the required classification. At the last [matching
  attempt][match] the original bound 9 of 16 parameters. The new citation
  bound 10 of 15. The concrete lookup and projection remove two unknowns
  from the count, leaving five. Neither attempt reached the final check
  of all guard conjuncts.

## Comparison and controls

The [scratch statements](../tests/parsing/subsettrans/comparison/classified.py#L65-L89)
keep the start byte 32207. A padded import replaces one header comment.
Each variant starts again from the same client. Quantified variants
check implications in isolation. The live p in a scratch statement denotes
the post-branch value. Its quantified p0 models the initialized value.

| Variant | Change and reason | Result |
|---|---|---|
| classify | Supply the four type and sequence guards, derive the nested tag disjunction | Pass |
| join | Supply the disjunction, capture, initializer, branch and row equation | Pass |
| full | Combine the guards and state equations without assuming either membership, read result, projection or classification | Pass |
| direct | Carry data, successful read, projection, identity and both memberships directly to PilotMatchedBinding | Pass |
| unguarded | Keep the original formula and cite PilotReadBinding without the missing witnesses | Unproved |
| key / field | In full, move only the type data to g or I.tokens. The read still uses I.nodes at t | Both unproved |
| serial | Write with p₀ while the branch selects p₁. An object hit may change the serial | Unproved |
| identity | Drop tag = k. The captured branch may classify a different tag | Unproved |
| missing | Omit the explicit no-conflict guard required by the cited theorem | Unproved |

The preferred route proves the projection and both memberships inside
the helper. The direct route asks the caller to provide them. Both need
actual match evidence. A refused instance is no counterexample. In
particular the missing-guard trial tests applicability of this proof.

## Inputs and reproduction

Unsigned author measurements. Use a fresh checkout and an offline Cargo
cache. No changes to the original sources, launchers, expectations,
processor, Formal pin, TCB, axioms, inference rules or acceptance policy.
The 388-item #125 [S2](pilot-115-s2.md) comparison of #183 53d49bb5
with pre-integration #194 cc91e16f and the [S5](pilot-115-s5.md)
experiments on #183 alone remain historical.
T6 uses only #126's **417**-item parsing input with updated #194.
The application slices have their own lengths.

| Role | Commit | Tree |
|---|---|---|
| Formal base | f2dd6638ea5171d968801f2c93148df7f1315ccf | 7f9a8113cd9c913cd64dafc005dc991e6826c69c |
| #126 integration | 2a5f7f7f3e2acabc15acea79bcae6f3f7995e101 | 4eee69e94605cc56d929fa6ebfa3ef4a404e7d27 |
| Processor comparison | 9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07 | 6317645c3356c4d41dbc3bb317177b25c4745551 |

| SHA-256 | Digest |
|---|---|
| Original package manifest, 31 Mizar sources plus package files | f4648c90438dc1d79007a20aa5e6a97cfa489dabe59553688276a28dd197d67e |
| parsing.miz | 80303d50d7b220f485ea0fe1249edf715c32b60f26638cefe497ac706daf2176 |
| terms.miz | 5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384 |
| 31790..31813 | c605f77263b4ed0fe91e6d61e9c6d466ceb89acd6a469303fe259efc1754579f |
| 32207..32316 | b1b01fd7d5c80918e30727b755a6818756eddf2b16b4576d849d6e6a5bba2a9a |
| classified.miz | e7f287fed99456a67ebc1925ae502b22ef62504625ab918de4000822b5f8345e |
| Local concatenation | d6239f8db5c3e4877464bd0fb5d9f7ee671b73ef52243c747385de518f647ff7 |
| Probe Cargo.lock | 26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9 |
| Replay log below | 1b46bd348e6391c3ba9b68fca27d1d85eac5b55bc207cf6f46a51b02224839c3 |

Run in Bash from Formal with UPSTREAM pointing to a processor clone.
Linux x86_64, Rust and Cargo 1.99.1, Python 3.12.3, GNU GDB 15.1,
Mizar edition 2026. Only the build portions of the existing launcher
are used. The positional flag supplies build options. The #125 census
and its regression expectations are never invoked. The shared loader,
package, probe construction and processor may share errors. This is
neither an independent audit nor evidence of source fidelity.

```bash
set -euo pipefail
P=tests/parsing/subsettrans
C=$P/comparison
V=9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07
W=$(mktemp -d)
mkdir -p "$W"/{processor,probe,unit/src}
[[ $(git -C "$UPSTREAM" rev-parse "$V^{tree}") = 6317645c3356c4d41dbc3bb317177b25c4745551 ]]
git -C "$UPSTREAM" rev-parse "$V" > "$W/processor.rev"
git -C "$UPSTREAM" archive "$V" | tar -xC "$W/processor"
export CARGO_BUILD_JOBS=3 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
export CARGO_TARGET_DIR="$W/target" CARGO_PROFILE_DEV_OPT_LEVEL=1
route=imports
integrated=yes
suite=application.sh
repo=$PWD
set -- --pilot-115
source <(sed -n '/^# Reuse the package/,/^# Restore the selected/p' "$P/proof-checks.sh")
source <(sed -n '/^cp .*refs.rs/,/^if \[\[ \$suite = functors/ { /functors/!p; }' "$C/imports.sh")
source <(sed -n '/^# Use the same loader/,/^[(]cd .*cargo build/p' "$C/application.sh")
sha256sum "$W/probe/Cargo.lock"
python3 "$C/classified.py" "$W" | tee "$W/replay.log"
sha256sum "$W/replay.log"
```

Build and replay returned 0. The first two lines hash the two proof
outputs. Each remaining line gives case, byte start and exclusive end,
SHA-256 of terms.miz, statement and stdout, exit and diagnostic.
The t6 directory retains the manifest, local and linked packages,
individual stdout, stderr, status and refusal traces. Each scratch source
can be reconstructed independently from the client and its one statement.

For the extra matcher counts use the same offline build environment.
Copy probe to diagnostic under W, append the following to its Cargo.toml
and build application with that manifest.

```toml
[profile.dev.package.mizar-kernel]
opt-level=0
debug=2
```

Use the original package, then a separate copy with the helper and
the unguarded client from the replay (terms SHA-256
28fcf95b9a85b0f24b263efe46b062103a841f3514f7600cd230b5e1146bd305).
Run GDB on the diagnostic application with arguments
`tests.parsing.subsettrans.terms 32207`. At checker.rs:5736 print
`*i`. At 5888 print `index`, `bindings.len` and `vars.map.length`.
Continue through exit 1. These diagnostic visits add no test cases.

The exploratory no-conflict attempt used the same imports plus
`.projections` after `.leaves`, just PilotNoConflictDef and the following
theorem in a separate noclash module (imported, 603 collected,
kernel.theorem.unproved, exit 1). The comparison retains the guard.

```text
theorem PilotSequenceNoConflict:
  for N, n, t being set st (fol_sequence N, n) & t in n holds (pilot_no_conflict N, t)
  by FolSequenceDef, FolGraphDef, PilotNoConflictDef;
```

No new loop or return proof, strict execution, independent R generation,
integrated P ⇒ R validation or M1c/G3 certification. No product adoption
or change to historical totals. Independent audit and owner review remain open.

[write]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L259-L270
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L332-L399
[by]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L471-L516
[prefix]: https://github.com/aabaa/mizar-evo/blob/9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07/crates/mizar-kernel/src/checker.rs#L5332-L5356
[suffix]: https://github.com/aabaa/mizar-evo/blob/9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07/crates/mizar-checker/src/source_sequent.rs#L4222-L4265
[match]: https://github.com/aabaa/mizar-evo/blob/9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07/crates/mizar-kernel/src/checker.rs#L5861-L5896
