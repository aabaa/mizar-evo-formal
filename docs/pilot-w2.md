# W2 · From a finite sequence to the conflict guard

[Formal #60](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7865602912) ·
[Processor #30](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7865601237) ·
[Proof](../tests/parsing/subsettrans/comparison/sequence_no_conflict.miz) ·
[Replay](../tests/parsing/subsettrans/comparison/sequence-no-conflict.sh)

**PilotSequenceNoConflict passed locally and through imports** on the
[V5 comparison processor](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7864266168).
The only hypotheses are `fol_sequence(N,n)` and `t in n`. The predicate
definition and theorem header match [#134's definition][def] and
[reported goal][goal] byte for byte. This standalone module uses its own
copy of the definition because the frozen branch is outside the base.
The inputs import no #134 module and use no Algorithm assertions.

## Proof

1. [FolSequenceDef](../formal/fol/syntax.miz#L213-L235) gives the graph
   **N itself** on the natural ordinal n. At t in n, the last clause of
   FolGraphDef supplies existence and uniqueness of the value.
   [PilotSlotTotal](../tests/parsing/subsettrans/tables.miz#L5-L11)
   already proves both. The proof names them with
   [PilotHasDef and PilotFunctionAtDef](../tests/parsing/subsettrans/leaves.miz#L102-L111)
   and takes N as the graph witness.
2. [PilotFunctionNoConflict](../tests/parsing/subsettrans/comparison/sequence_no_conflict.miz#L14-L37)
   needs only functionality at t. Negating the desired guard gives
   two rows at t with distinct values x and y. FolValueDef exposes
   the two pairs. The [enumeration rule][sets] gives x ∈ {t,x} and
   y ∈ {t,y} for those very witnesses. This lets the quantified
   comparison apply to both values without restricting their range.
   It gives x = y, a contradiction. This also works at a missing key.
3. [PilotSequenceNoConflict and PilotSequenceGetValue](../tests/parsing/subsettrans/comparison/sequence_no_conflict.miz#L41-L93)
   apply that implication and then [PcGetValue](../formal/source/parsing.miz#L5281-L5285).
   Given a stored row at the same N,t, the read returns its value,
   including zero. No non-conflict assumption is needed.

The Formal pin governs [quantification][quant], [proof steps][steps] and
[citation evidence][by]. The linked transcript places PilotSlotTotal at
436 with citations `[43, 42]` for FolSequenceDef and FolGraphDef.
Slots 462–465 are the predicate and the three theorems in source order.
The target cites 436 and 463 in its local claims. The read cites 464
and uses PcGetValue at 415. Slots are zero-based.

## Author measurements

TR-02/P0, edition 2026. Both routes include the unchanged #126 parsing
closure of 417 items, then leaves, rows, tables and the W2 module.
Each row below describes **one call per route**. The counts overlap.
The local probe uses the release policy. The import probe checks the
collected sequence with the Kernel, then checks registration views
under the release policy (zero views on success).

| Entry or mutation | Collected per route | Complete declaration check | First stop per route |
| --- | ---: | --- | --- |
| Through PilotSequenceNoConflict | 465 | Passed | None, exit 0 |
| Full, including the read | 466 | Passed | None, exit 0 |
| presence · replace functionality with existence | 464 | Refused | Intermediate lemma |
| natural · keep only natural length and membership | 465 | Refused | Sequence theorem |
| omit · remove Exclude from the final justification | 465 | Refused | Sequence theorem |
| key · return the value at n instead of t | 466 | Refused | Read theorem |

Each control ends at its changed theorem and exits 1 with
`kernel.theorem.unproved`. For the first two, take n = 1, t = 0 and
a relation with rows (0,0) and (0,1). For the last, the singleton
sequence storing 1 at 0 reads the missing-key default 0 at 1.
These are mathematical examples. The omitted citation tests the proof
of a true statement. Refusal by itself supplies no counterexample.

**Earlier local drafts.** Without explicit witnesses the first draft
stopped before collection at `subset.source.unsupported_or_inconsistent`
(exit 1). This [collector profile][profile] requires a `take` in each
theorem block. With key, graph and result witnesses, the 466-item draft
collected but returned `kernel.theorem.unproved` (exit 1). Its local
464-item lemma and 465-item target prefixes passed. The latter also
passed linked. Only the consumer remained. In that draft Read cited
PcGetValue and PilotNoConflictDef directly. Proving the universal Lookup
first and then specializing it resolved the refusal. The prefixes
overlap the final proof and earn no additional theorem credit.

**Algorithm assertions.** W2 selected zero sites. Collection, declaration
premise checks for a selected assertion and assertion acceptance each had
zero attempts. [Original bytes](../tests/parsing/subsettrans/terms.miz#L500-L530)
use half-open ranges. Data at 30101, get at 30247, read/projection at 30403,
classification at 30921 and binding at 32207..32316 remain outside this
proof. In particular W2 supplies no actual sequence, bound or type-data
witness at I.nodes,t. [T6's result][t6] stays at 1/4, only 31790..31813.
No estimates, strict execution, R generation, P ⇒ R validation or
M1c/G3 credit. Independent audit and owner review remain open.

## Inputs and reproduction

| Role | Commit | Tree |
| --- | --- | --- |
| Formal base | `0e56a342b16dca1447cc9f50e0ad19191bcfb9ee` | `6fdecd17d07a49eda397f7ea10f838e226164520` |
| #126 source | `2a5f7f7f3e2acabc15acea79bcae6f3f7995e101` | `4eee69e94605cc56d929fa6ebfa3ef4a404e7d27` |
| Integrated processor | `feccac0b3b0517176e1755004126e71c564f3b9f` | `b1cebdbd0c5817fe67963d9b878d1b7263de56f2` |

No #125/388 census or run on #183 `53d49bb5`, old #194 `cc91e16f`
or candidate `9b266be6`. The 466-item input is separate from #134's
612 items and both historical tables inputs. All expectations are unchanged.

| SHA-256 | Digest |
| --- | --- |
| parsing.miz | `80303d50d7b220f485ea0fe1249edf715c32b60f26638cefe497ac706daf2176` |
| terms.miz, position reference only | `5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384` |
| sequence_no_conflict.miz | `c0f2c9726f4ed43be937da4921a2fa0ef6b5cd6a99aebf78ded3b67f7fc3efe2` |
| Full local sample | `f58c53e35cfbf0187cd2f5ed4fabde8db91f25a4031ac12d00c1cf3380afa617` |
| Full linked.files | `3a1ffd4a52d2cd63b2014b76501708db4c1e1307e4ac8c7ac80bf148a31be478` |
| Local stdout | `d4e82fb1892c7f67653e5f2893bd6f8ce0740969f4224f3a14925d03142c0d13` |
| Linked stdout | `a8a1975026f58dd671a0c981a34a2b989a2ea441ddb696b6354f048729f003d1` |
| Probe Cargo.lock | `26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9` |

From the Formal root in Bash with UPSTREAM pointing to a processor clone,
use a fresh directory and an offline Cargo cache. Linux x86_64, Rust and
Cargo 1.99.1. The build uses only the probe construction sections of the
existing launchers. The shared frontend, package loader and Kernel can
share errors. Neither route establishes independent source fidelity.

```bash
set -euo pipefail
V=feccac0b3b0517176e1755004126e71c564f3b9f
W=$(mktemp -d)
mkdir -p "$W"/{processor,probe,unit/src}
[[ $(git -C "$UPSTREAM" rev-parse "$V^{tree}") = b1cebdbd0c5817fe67963d9b878d1b7263de56f2 ]]
git -C "$UPSTREAM" rev-parse "$V" > "$W/processor.rev"
git -C "$UPSTREAM" archive "$V" | tar -xC "$W/processor"
P=tests/parsing/subsettrans
C=$P/comparison
export CARGO_BUILD_JOBS=3 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
export CARGO_TARGET_DIR="$W/target" CARGO_PROFILE_DEV_OPT_LEVEL=1
route=imports
integrated=yes
suite=application.sh
source <(sed -n '/^# Reuse the package/,/^# Restore the selected/p' "$P/proof-checks.sh")
source <(sed -n '/^cp .*refs.rs/,/^if \[\[ \$suite = functors/ { /functors/!p; }' "$C/imports.sh")
sha256sum "$W/probe/Cargo.lock" "$W/processor/Cargo.lock"
bash "$C/sequence-no-conflict.sh" "$W"
(cd "$W/w2/full" && sha256sum linked.files local/src/sample.miz local.out linked.out)
```

The replay keeps each source, manifest, exit status and both streams.
The binaries are `direct sample indexed` and
`imported tests.parsing.subsettrans.sequence_no_conflict indexed`.
For the author run the full checks preceded the replay script. After
comparing both staged directories and the manifest byte for byte, the
script's validation used those saved streams and ran the four controls
on each route. For the 465-item prefix, stop before the comment
`:: Apply the original`. For 464, stop before `:: PilotSlotTotal`.

To reconstruct the two exploratory W2 inputs, start from the final
module. Delete lines 78–82 and replace `by Lookup` with
`by PcGetValue, PilotNoConflictDef` at line 85 for the consumer refusal.
For the initial collection stop, additionally replace lines 19–23 with
the following fragment, omit lines 55–59, cite `Input, Here, Exclude`
at line 64 and replace lines 87–92 with `  thus thesis by Row, Safe, Read;`.
All line numbers refer to the final module.

```text
  Compare: (for x being set st x in {t, x} holds
    for y being set st y in {t, y} holds
      (fol_value N, t, x) & (fol_value N, t, y) implies x = y)
  proof
```

[def]: https://github.com/aabaa/mizar-evo-formal/blob/5f06db67552db963bf3ba885d66ccd163360a4a7/tests/parsing/subsettrans/comparison/classified.miz#L7-L11
[goal]: https://github.com/aabaa/mizar-evo-formal/blob/5f06db67552db963bf3ba885d66ccd163360a4a7/docs/pilot-t6.md#L204-L213
[t6]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7863231206
[sets]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#L685-L693
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L332-L399
[steps]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L237-L309
[by]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L471-L516
[profile]: https://github.com/aabaa/mizar-evo/blob/feccac0b3b0517176e1755004126e71c564f3b9f/crates/mizar-checker/src/source_sequent.rs#L3861-L3872
