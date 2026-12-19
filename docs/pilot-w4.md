# W4 · What reaches the binding at byte 32207

**The actual assignments suffice for the joint selection and write. The
binding still needs two facts at the same node key.** Under those two
conditions the comparison proves the nested binding on the written row.
The [original assertion](../tests/parsing/subsettrans/terms.miz#L529-L530)
remains unproved after 601 declarations. The tracked score remains **1/4**.

[Formal #60 W4](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7865602912) ·
[Processor #30](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7865601237) ·
[proofs](../tests/parsing/subsettrans/comparison/staged.miz) ·
[replay](../tests/parsing/subsettrans/comparison/staged.py) ·
[31 observations](pilot-w4.tsv)

## What was established in order

The [hit](../tests/parsing/subsettrans/terms.miz#L467-L530) follows
`spelling = name` and the early return on a nonzero old row. At 32207
the statement is an assertion. It writes nothing. [PcAddDef](../formal/source/parsing.miz#L2015-L2022)
is an earlier declaration, at slot 251 after the two correctness proofs in
the linked input. The lookup is [PcGetDef](../formal/source/parsing.miz#L3126-L3141).

1. **Readout.** [g and A](../tests/parsing/subsettrans/terms.miz#L419-L420)
   come from L at i and the anchors of the group node. The binder a comes
   from A at j. The spelling test reads I.tokens. At byte 28852 the
   [first child](../tests/parsing/subsettrans/cursor.miz#L62-L70) supplies
   t from the children of g. Put N = I.nodes and z = pc_get(N,t).
   [PilotHitLookup](../tests/parsing/subsettrans/comparison/staged.miz#L6-L18)
   specializes [PcGetUse](../formal/source/parsing.miz#L5144-L5150)
   including zero on missing or conflicting rows. It makes no presence claim.
   [PilotHitRead](../tests/parsing/subsettrans/comparison/staged.miz#L20-L51)
   uses [PcGetValue](../formal/source/parsing.miz#L5281-L5285) through T6's
   PilotActualGet on each stored row. This requires **no unequal values at
   N,t** and **[pilot_type_data](../tests/parsing/subsettrans/leaves.miz#L15-L20)
   at N,t with b, v, site, S**. Under these guards z equals the actual
   src_node in the corresponding branch. No separate sequence, length or
   index bound is needed for this equality. The sequence and bound in
   [pilot_type_read](../tests/parsing/subsettrans/binding.miz#L47-L52)
   remain separate obligations for the original citation.
2. **Projection and classification.** Put k = pc_tag(z). T6's four
   [projection proofs][t6] follow [two right selectors and one left](../formal/source/parsing.miz#L4709-L4713)
   on [src_node](../formal/source/syntax.miz#L293-L297). The projection
   implications alone allow other shapes. [PilotHitTag](../tests/parsing/subsettrans/comparison/staged.miz#L53-L85)
   uses the proved row cases at that same z. With the two guards, site =
   fol_one gives k = src_object. Otherwise k = src_notation.
3. **Selection and write.** The [capture and assignments](../tests/parsing/subsettrans/terms.miz#L512-L523)
   give tag = k at 31063, p₀ = s at 31173, and at 31199 either tag =
   src_object with p₁ = o or tag ≠ src_object with p₁ = p₀. Byte 31560
   writes r = pilot_open_row(g,a,t,p₁) to row. The [row constructor](../tests/parsing/subsettrans/rows.miz#L5-L11)
   keeps g,a,t, uses a for the free variable and p₁ for the predicate.
   [PilotHitState](../tests/parsing/subsettrans/comparison/staged.miz#L87-L121)
   derives p₁ ∈ [pilot_selection(k,o,s)](../tests/parsing/subsettrans/tables.miz#L373-L380)
   and r ∈ [pilot_writes(g,a,t,p₁,r)](../tests/parsing/subsettrans/tables.miz#L272-L277)
   together, even for an unrecognized tag. In the original candidate the
   local IDs are 16587 for tag, 16611 for p₀, 16624 for p₁ and 16683 for r.
   IDs are local to each input. The branch result and the right side of
   the row assignment both use 16624. The scratch joint goal passes even
   with all nine assertions in `[31063,32207)` blanked.
4. **Binding.** [PilotHitBinding](../tests/parsing/subsettrans/comparison/staged.miz#L123-L190)
   applies [PilotSelectionBinding](../tests/parsing/subsettrans/tables.miz#L384-L408)
   to the classified k and those two memberships. The new named predicate
   keeps **only** the two missing conditions inside its universal.
   Its consequent is exactly [pilot_binding](../tests/parsing/subsettrans/rows.miz#L13-L18)
   at g,a,t,pc_tag(pc_get(I.nodes,t)),o,s,row. The processor checks the
   transition premises from the program, including when the nine assertions
   are absent. The proof assumes neither membership and requires no tag
   separation or previous assertion. The original claim stops at 32207.

The comparison at 32207 proves the following proposition on the live row.

```text
for b, v, site, S being set st
  (pilot_no_conflict I.nodes, t) & (pilot_type_data I.nodes, t, b, v, site, S)
holds (pilot_binding g, a, t, pc_tag(pc_get(I.nodes, t)), o, s, row)
```

This placement matters. A [quantified checkpoint][suffix] abstracts current
values. The named goal lets the processor replay the transition suffix
starting at the immutable tag capture. Its [state equations][versions] and
[checks of eligible earlier claims][check] cannot supply child evidence
from before that capture. The proof uses the pin's [assignment][assignment],
[checkpoint][assert], [normal path][vc], [quantifier][guard] and
[justification][by] rules. Instantiating the conditional still requires
the guards. The structure of I supplies neither of them.

## Stops and controls

| Population | Calls | Collected | Declaration checks passed | Selected accepted | Selected refused | Unreached |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Original 30101, 30247, 30403, 30921 | 4 | 0 | 0 | 0 | 0 | 4 |
| Original 31118, 31249, 31609, 31790 | 4 | 4 | 4 | 4 | 0 | 0 |
| Original 32207 | 1 | 1 | 1 | 0 | 1 | 0 |
| Changed lookup, projection and two joint state cases | 4 | 4 | 4 | 4 | 0 | 0 |
| Conditional read, tag, two bindings at 32207 and carry at 32057 | 5 | 5 | 5 | 5 | 0 | 0 |
| Changed controls | 13 | 13 | 13 | 0 | 13 | 0 |

These are selected calls. The three conditional binding successes exercise
one result. The [tracked set](../tests/parsing/subsettrans/comparison/pilot-115.py#L15)
contains only 11838, 18210, 31790 and 32207. Of those, W4 measured 31790
accepted and 32207 refused. The first two remain open on prior evidence.
No new original, helper census or application score credit.

* **First original stop in this slice, 30101.** The child witnesses
  stop at `algorithms.unsupported_source_types`. 30247 (lookup) and
  30921 (tag alternatives) stop at `subset.source.unsupported_or_inconsistent`.
  30403 stops at `checker.definition.citation` with PcTagDef second in
  the list. See [S6](pilot-s6-paths.md#which-citation-fails-first) for
  historical isolation. All four stop before declaration or assertion checks.
* **Original 32207.** The [cited theorem](../tests/parsing/subsettrans/binding.miz#L106-L146)
  is slot 596, producer bytes 4148..5746. Its six premises include type
  data, a successful typed read and projection. These are absent from
  the suffix. The selected check reaches `kernel.theorem.unproved`.
  Changing just the citation to PilotHitBinding with the scratch imports
  also fails. The conclusion of that theorem has a guard.
* **Same-input transfer.** In one changed client the only intervening
  assertion is the conditional at 32057..32138. It passes. The original
  bytes and citation at 32207..32316 in that client still fail with
  615 declarations checked. The two candidates share tag 16456, p₀ 16460,
  p₁ 16473 and row 16490. This is a control, outside the original count.
* **Other controls.** Moving just the type data to g or I.tokens breaks
  the read connection. Removing conflict exclusion allows a default.
  Forcing object on both arms or omitting type data loses the classification
  argument. Writing with s, reassigning p after the write or resetting row
  breaks the joint state argument. Capturing from g, choosing s on the
  object arm or resetting row breaks the binding argument. Each refusal
  occurred at the selected proof. Refusals alone provide no counterexamples.

W2 concerns the nonconflict derivation. W3 concerns the actual child and
its witnesses, including the spelling pilot_set from the
[group production](../tests/parsing/subsettrans/group.miz#L91-L100).
No assumption of either result or of its availability at this program point.
The existing citation additionally needs a checked instantiation of its
typed read and projection. No whole-loop or return proof, strict execution,
independent R generation, P ⇒ R validation, M1c or G3 result follows.

## Inputs and checks

Unsigned author measurements for TR-02/P0, [V5](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7864266168).
No estimates. The input is #126's 417-item parsing module in the 31-source
package. The [#125/388 pair](pilot-115-s2.md) on #183 `53d49bb5` and
old #194 `cc91e16f`, and [T6 on candidate 9b266be6][prior] are historical.
Only integrated feccac0b was run here. No edits to #134, the original
sources, signed tables, launchers, Formal pin, TCB, axioms, inference rules
or acceptance criteria.

| Role | SHA | Tree |
| --- | --- | --- |
| Formal base | 0e56a342b16dca1447cc9f50e0ad19191bcfb9ee | 6fdecd17d07a49eda397f7ea10f838e226164520 |
| #126 | 2a5f7f7f3e2acabc15acea79bcae6f3f7995e101 | 4eee69e94605cc56d929fa6ebfa3ef4a404e7d27 |
| T6 source only | 5f06db67552db963bf3ba885d66ccd163360a4a7 | 051aae41e190f817dd96aa1bb0575ae11a6b5fba |
| Comparison processor | feccac0b3b0517176e1755004126e71c564f3b9f | b1cebdbd0c5817fe67963d9b878d1b7263de56f2 |
| [Formal pin](upstream-spec.md) | 22d63fd0673b9b00e589ef4c363f67ca350277ec | 66a834ce653e86ebf4b8a3555feba0e67c6519fb |

| Input | SHA-256 |
| --- | --- |
| Package manifest | f4648c90438dc1d79007a20aa5e6a97cfa489dabe59553688276a28dd197d67e |
| parsing.miz | 80303d50d7b220f485ea0fe1249edf715c32b60f26638cefe497ac706daf2176 |
| terms.miz | 5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384 |
| 32207..32316, half-open UTF-8 bytes | b1b01fd7d5c80918e30727b755a6818756eddf2b16b4576d849d6e6a5bba2a9a |
| staged.miz | 1f2c683fcff4b2ae2edd0510040a250a87c57ceb8c3053c1cfa7544dddf25cf8 |
| Probe Cargo.lock | 26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9 |
| Processor Cargo.lock | 5dc4c5c8116a5b9124fbfe3b1020203e73b6c25d34c11a7c1ca003c1e1c768ab |

The [replay](../tests/parsing/subsettrans/comparison/staged.py) uses
`git show` on [classified.miz][t6]. It takes lines 1–16 at stage 1 and
also 74–145 from stage 2. Each stage rechecks its dependencies on W4.
Local and imported sequences overlap and grow by prefix. The final
615 comprise 601 prior items, six from T6 and eight W4 additions
(three comparison predicates and five theorems).

| Stage | Items each | Local stdout SHA-256 | Linked stdout SHA-256 |
| --- | ---: | --- | --- |
| 1 | 606 | c4e63612e01672386dabb5de3497e1f639be681420646eade4af3f6d9081d52b | 36e43dc78343e6ad43a946af08dbf925ece3aea1993f16e373365a5786077a91 |
| 2 | 611 | ed303e0746c6192a459a3f9233cd9cc98fa055e3de9556a12e9501d966b7c201 | 0236df1f29f33bba6cd7b57a21cf84bd309114afdd37275ec8ebf87c08e23840 |
| 3 | 613 | 93b6c287fbc939bd7d60be3b2e5a60a8539830aa91bab2abd5d2872242e3c311 | ae30bf359a1ac733eb3fec48089057466b7eb30dcc973c2e5fa2655c475683b9 |
| 4 | 615 | ff4deebe42b3271ff1cea82ac3ad15188932152571ebd02ae708b8b784a7d9c7 | 6b94f40e92c94f427120c919df90560447f3d0b1887a43a213d94e7a907d5081 |

### Reproduction

From the Formal root with the T6 object available, an offline Cargo cache
and permission to trace local processes. Linux x86_64, Cargo and Rust
1.99.1, Python 3.12.3, GNU GDB 15.1, Mizar edition 2026. Only the build
sections of the shared scripts are used. The build returned 0. I ran the
proof prefixes and selections in order, using `direct sample indexed`,
`imported tests.parsing.subsettrans.staged indexed` and
`application tests.parsing.subsettrans.terms BYTE` under GDB for selections.
The driver combines those author steps for fresh reproduction. I checked
the recorded outputs and compared its reconstructed local files, imported
fragments, package manifests and all 31 client and statement hashes against
the measurements without another processor run.

```bash
set -euo pipefail
P=tests/parsing/subsettrans
C=$P/comparison
V=feccac0b3b0517176e1755004126e71c564f3b9f
W=$(mktemp -d)
git init -q "$W/upstream"
git -C "$W/upstream" fetch --quiet --no-tags --depth=1 https://github.com/aabaa/mizar-evo.git "$V"
mkdir -p "$W"/{processor,probe,unit/src}
[[ $(git -C "$W/upstream" rev-parse "$V^{tree}") = b1cebdbd0c5817fe67963d9b878d1b7263de56f2 ]]
git -C "$W/upstream" rev-parse "$V" > "$W/processor.rev"
git -C "$W/upstream" archive "$V" | tar -xC "$W/processor"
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
sha256sum "$W/probe/Cargo.lock" "$W/processor/Cargo.lock" "$W/target/debug/"{application,direct,imported}
for stage in 1 2 3 4; do
  python3 "$C/staged.py" "$W" "$stage" | tee "$W/stage$stage.log"
done
```

Each selection uses one launch. The [row evidence](pilot-w4.tsv) records
collection from the exact candidate and prefix success from entry to
the [selected check][kernel] after the declaration loop. The latter
does not discharge logical guards. Pass requires release acceptance,
exit 0 and empty stderr. Each refusal exited 1 with the listed error.
Raw streams, status and traces stay under each scratch stage. Shared
loader, build and selection code can share errors. Independent audit
and owner review remain open.

Two earlier local proof drafts are outside these totals. For the first,
replace the Read block and final conclusion of PilotHitRead with
`thus thesis by Input, Bare, Named, PilotTypeDataDef;`. Intake returned
`subset.source.unsupported_or_inconsistent` before collection (exit 1).
The isolated lookup prefix passed at 605. The isolated read draft stopped
at intake. This [profile][take] requires an explicit witness in a proof
block. For the second, remove Row in PilotHitTag and replace
`by Row, Fields` with `by Input, Read, Fields`. It collected 611 and
returned `kernel.theorem.unproved` (exit 1). Separating the row keeps
the projection step within the [six-atom check][atoms]. Neither draft
ran linked. A missing Python import in the separate selection launcher
was fixed before any stage 3 selection ran.

[t6]: https://github.com/aabaa/mizar-evo-formal/blob/5f06db67552db963bf3ba885d66ccd163360a4a7/tests/parsing/subsettrans/comparison/classified.miz
[prior]: https://github.com/aabaa/mizar-evo-formal/blob/5f06db67552db963bf3ba885d66ccd163360a4a7/docs/pilot-t6.md
[assignment]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L249-L270
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[vc]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1670-L1722
[guard]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L330-L399
[by]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L471-L516
[suffix]: https://github.com/aabaa/mizar-evo/blob/feccac0b3b0517176e1755004126e71c564f3b9f/crates/mizar-checker/src/source_sequent.rs#L4237-L4263
[versions]: https://github.com/aabaa/mizar-evo/blob/feccac0b3b0517176e1755004126e71c564f3b9f/crates/mizar-checker/src/source_sequent.rs#L4515-L4596
[check]: https://github.com/aabaa/mizar-evo/blob/feccac0b3b0517176e1755004126e71c564f3b9f/crates/mizar-kernel/src/checker.rs#L5707-L5743
[kernel]: https://github.com/aabaa/mizar-evo/blob/feccac0b3b0517176e1755004126e71c564f3b9f/crates/mizar-kernel/src/checker.rs#L5332-L5356
[take]: https://github.com/aabaa/mizar-evo/blob/feccac0b3b0517176e1755004126e71c564f3b9f/crates/mizar-checker/src/source_sequent.rs#L3864-L3871
[atoms]: https://github.com/aabaa/mizar-evo/blob/feccac0b3b0517176e1755004126e71c564f3b9f/crates/mizar-kernel/src/checker.rs#L4993-L5002
