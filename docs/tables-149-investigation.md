# First refusal in the later tables control

**12/19 第2回・追加調査 tables-149** · TR-02/P0 · [Formal #60 request][request] · 2026-12-19

On processor #149, the later control B first fails at **item 217 (zero-based slot 216), [`PilotWriteTransfer`][target]**.
Its first claim, `Nonempty`, cites the earlier theorem `PilotOpenRowNonzero` at
[line 291][leaf]. The collector resolves that citation. The Kernel cannot use
the universally quantified theorem to prove this instance. Both paths stop
there, before the witness or final equality.

The refusal depends on **both the appended proof and processor support**.
History A ends before the proof. Holding B fixed, the same proof passes
after the processor adds cited theorem instantiation. Switching between
local and linked checking never changes a verdict below.

## Complete inputs

The two #149 rows reuse the [independent #126 audit][audit], including
its separate `control-tables` reconstruction and exit checks. I did not
repeat either full #149 verification or the frozen mutation suite.
“Current” here means [upstream main at clone time][main], a comparison
processor only. The local and linked columns give counts and process exits.

| Series | Processor | Local | Linked | Evidence |
| --- | --- | --- | --- | --- |
| A · frozen `--tables-149` history [#94][A] | [#149][old] | 214, exit 0 | 214, exit 0 | Reused, both [frozen hashes][hashes] matched |
| A · same history bytes, processor swap | [`a061ec62`][main] | 214, exit 0 | 214, exit 0 | New, same two A hashes |
| B · separate [later control][B] | [#149][old] | 224, exit 1 | 224, exit 1 | Reused, `kernel.theorem.unproved` |
| B · complete control | [`b724ff5f`][child] | 224, exit 0 | 224, exit 0 | New, B hashes below |
| B · complete control | [`a061ec62`][main] | 224, exit 0 | 224, exit 0 | New, same B hashes |

The A stdout SHA-256 values in local / linked order are
`e0b608f3844c7a2912317409b9d79c54d681caf8cb7c6e6fd1377b189670925a` and
`c82f5a7683e93e0adf2e2d01527306f2dfae6b1b9ebe3771e89c5636db46f3bb`.

For B, successful stdout SHA-256 values in local / linked order are
`ff29ca3149dd74032183efcf184c3fb9ff2e21377105c3dd0b5254c7a241780c` and
`ef51804de093531c61c3b14dc36d96a113cb66d08760e8f5b3e87cf53026629d`.
These also occur in the [separate #105 assignment comparison][assignment].
They have no role in the history test.

## What changed

The six dependencies are byte-identical. The 10,302 bytes of A
(`26496040623bb67a800e87da7cac77b24c55f526`) are the exact first 270
lines of B (15,293 bytes, `d08b4ced293f414a25f830782dc3359c1590a51c`).
The [138 appended lines][delta] contain six definitions and four theorems.
**214 retained in order, 10 added, 0 removed, 0 source or proof changes
among the retained items.** Slot 213 remains `PilotBothCalls`.

| Slot | Original B lines | Added item | #149 replay |
| ---: | ---: | --- | --- |
| 214 | 273–277 | `PilotWritesDef` · `pilot_writes` | passes |
| 215 | 279–283 | `PilotHitsDef` · `pilot_hits` | passes |
| 216 | 285–299 | `PilotWriteTransfer` | first refusal |
| 217 | 303–308 | `PilotSerialDef` · `pilot_serial` | unreached |
| 218 | 310–315 | `PilotChosenDef` · `pilot_chosen` | unreached |
| 219 | 317–322 | `PilotBoundRowsDef` · `pilot_bound_rows` | unreached |
| 220 | 324–342 | `PilotBindingTransfer` | unreached |
| 221 | 346–371 | `PilotWrittenBinding` | unreached |
| 222 | 375–380 | `PilotSelectionDef` · `pilot_selection` | unreached |
| 223 | 384–408 | `PilotSelectionBinding` | unreached |

I also compared the #149 collector output before Kernel checking, separately
on each path. After replacing the scratch path, the raw output still
differs for 99 retained rows locally and 15 through imports. The only differences are
quantified variable numbers and their uses, shifted by 2,645 where changed.
[The allocator][bind] adds the arena length to a node index. The local arena
covers the concatenation, while the linked tables arena is separate.
Consistent per-item renumbering gives identical first 214 items including
formulas, citations and proof steps. These are candidate comparisons only.

## Bisection and premises

[The Kernel visits items in order][order]. Starting from the shared prefix
of length 214 and the refused control of length 224, I cut B only after
complete declarations. Each cut retained the original imports and all
preceding statements. Both paths gave the following results.

| Order | Last line | Collected | Last slot | #149 result |
| --- | ---: | ---: | --- | --- |
| 1 | 315 | 219 | 218 | exit 1 |
| 2 | 283 | 216 | 215 | exit 0 |
| 3 | 299 | 217 | 216 | exit 1 |
| Separate debugger observation | 308 | 218 | 217 | exit 1 at slot 216 |

All four collected prefixes match the corresponding initial rows of full B
after the same renumbering. The debugger observation used a fresh cut so
no verification condition was repeated. At every refusal here and below,
stdout ends at `collected N`, preceded on the linked path by
`loaded tests.parsing.subsettrans.tables`. Stderr is exactly
`Error: "kernel.theorem.unproved"` followed by LF. Successful runs have
empty stderr, local `checked N` or linked `kernel 1` and `registration views 0`,
and N reported identities.

Positions below are zero-based, half-open UTF-8 byte ranges in the original
[B tables.miz][B], excluding indentation and trailing LF. The theorem spans
`10752..11228`. It asserts `pilot_writes(g,a,t,p,r) = pilot_hits(g,a,t,p,r)`
for five sets. It has five `let` steps, no `assume`, and empty top-level
citations. Its nested steps carry the premises.

| Step | Global slots | Local facts | Role |
| --- | --- | --- | --- |
| [`Nonempty`][leaf], lines 289–292, `10908..11013` | 201 | none | `thus thesis by PilotOpenRowNonzero;` at `10971..11006` asks for `pilot_open_row(g,a,t,p) <> fol_zero`. Only this leaf is reached on #149. |
| `PostWrite`, lines 293–297 | none | 0 = `Nonempty` | `take r` witnesses `v = r` and the implication from `v = pilot_open_row(g,a,t,p)` to `v <> fol_zero`. |
| Final `thus`, line 298 | 214, 215 | 1 = `PostWrite` | Writes requires `x = r` and `r = pilot_open_row(g,a,t,p)`. Hits adds `r <> fol_zero` to membership in Writes. |

[Slot 201][law] (lines 64–91, `2757..3902`) is an unconditional theorem
of this same module on both paths. Its four variables specialize to
`g,a,t,p`. No hypothesis about the old row or `r` is required.
Inside that earlier proof, `Triple` cites [`SrcSeq3Def`][seq] (157)
to exhibit the pair at zero. `Entry` uses `Triple` and [`PilotOpenRowDef`][row]
(190). `Empty` uses `Entry` and the scoped equality `Same` to put that pair
in zero. The last step uses `Empty` and [`FolZeroDef`][zero] (0).
These citations belong to the proof of 201. Line 291 cites only 201.
The immediately preceding definitions 214 and 215 occur in the equality
and its last justification. Neither supplies the first leaf.

## Processor boundary

I checked the same B prefix through line 299 on [`0c463990`][parent]
and its direct child [`b724ff5f`][child]. Both paths collected 217.
The parent refused the theorem. The child accepted it on both paths. In a separate
negative control on the child, changing only line 291 to `thus thesis;`
left collection at 217 and restored exit 1 on both paths. Visibility of
201 alone was insufficient.

The GDB observations below were identical on the two paths. `items` is
the length of the preceding slice passed to `definitions::theorem`.
The two function results are booleans. Exit gives the process status.

| Processor | B cut | items | Citations | `universal_instance` | `theorem` | Exit |
| --- | ---: | ---: | --- | --- | --- | ---: |
| `89d537e8` | 218 | 216 | `[201]` | absent | false | 1 |
| `0c463990` | 217 | 216 | `[201]` | absent | false | 1 |
| `b724ff5f` | 217 | 216 | `[201]` | true | true | 0 |

**Interpretation.** [Block replay][block] checks each claim before adding
it to the local facts. At the first claim there are no local facts.
[The #149 code][replay] looks for cited functor laws at applications in
the goal. Its applications here are 190 and 0, while the only citation,
201, is a theorem. That code has no step to specialize the cited theorem.
[The child checks cited theorem bodies][use] and [matches universal
instances][instance]. The debugger saw the latter succeed inside the
citation branch. This isolates the failed use of 201 and excludes a
missing name, an unproved producer and an import-only problem.
The final equality plays no part in the observed stop. The [pinned citation rules][spec] distinguish
module-local results, local labels and definition labels. This experiment
does not establish completeness of any processor.

**Evidence limits.** Counts, positions, hashes, exit results and debugger
returns are measurements, with reused results identified above. The
explanation combines observations with source inspection. No estimates.
I did not test the seven unreached items individually on #149 or infer
their verdicts. This author investigation of release-policy source checks
changes no definitions, expectations, [Formal pin](upstream-spec.md),
TCB, axioms, rules or acceptance criteria. No processor adoption or fix.
The #125 series (388 items, 115 sites) and #126 series (417 items, 222
matches) were outside the experiment. No new strict execution, independent
R generation, P ⇒ R verification, M1c or G3 credit.

## Reproduction

The [audit][audit] records the original full #149 runs. Each combination
of input, processor and path above was verified at most once in this
investigation. Use a fresh directory per processor and per input. Shared
capture code could mask errors common to both observations.

From [Formal `2a5f7f7f`][formal], set `UPSTREAM` to the absolute path of
the HTTPS processor clone and `V` to a linked processor SHA above. I used
x86-64 Linux, rustc 1.99.1 (`58cf8f9c3`), Cargo 1.99.1 (`5f94df478`)
and GDB 15.1. The commands extract the [probe setup][setup] and
[linked caller][caller] without launching a suite.

```bash
set -euo pipefail
P=tests/parsing/subsettrans
W=$(mktemp -d)
mkdir -p "$W"/{processor,probe,unit/src}
git -C "$UPSTREAM" archive "$V" | tar -xC "$W/processor"
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
export CARGO_TARGET_DIR="$W/target"
route=imports integrated=no suite=tables
set -- "$W" --tables-149
source <(sed -n '83,137p;139,148p' "$P/proof-checks.sh")
source <(sed -n '40,81p' "$P/comparison/imports.sh")
(cd "$W/probe" && cargo build --offline --bin direct --bin imported)
```

The generated probe `Cargo.lock` had SHA-256
`807271eafb4d5b5cf9871195f23a39cff71127412f6d274c76614ff7d3c52d02`
on all four processors. The [local caller][direct] and generated linked
caller had SHA-256 `8c05dbb944702688284d35fe3566b0576cabad10cc36fac83f7b8768f8008e88`
and `6d445a1e8948c7bc19bbd77ea452c506b39fcbe40bfbee62e7f144c6d9f8342f`.

For A use `REV=04060a5d` and `END=270`. For the separate B control use
`REV=38eacaa5` and `END=408` or the indicated B cut line. The shell
equivalent of the byte staging and two individual commands follows.
Use the line 291 omission only in its own scratch control before flattening.

```bash
U=$(mktemp -d)
cp -r "$W/unit/." "$U/"
for f in fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz; do
  mkdir -p "$U/src/$(dirname "$f")"
  git show "$REV:formal/$f" > "$U/src/$f"
done
mkdir -p "$U/src/$P"
git show "$REV:$P/rows.miz" > "$U/src/$P/rows.miz"
git show "$REV:$P/tables.miz" | sed -n "1,$END p" > "$U/src/$P/tables.miz"
(cd "$U/src" && sed '/^import /d' fol/syntax.miz foundation/{integers,collections,data}.miz \
  source/syntax.miz "$P"/{rows,tables}.miz > sample.miz)
(cd "$U" && "$W/target/debug/direct" sample indexed) || echo "local exit $?"
(cd "$U" && "$W/target/debug/imported" tests.parsing.subsettrans.tables indexed) || echo "linked exit $?"
```

For collection alone, use separate scratch callers. Keep the code through
`let sequence = ...?;`, then print the following and return `Ok(())`.
This bypasses all verification calls.

```rust
for (i, item) in sequence.items().iter().enumerate() {
    println!("{i} {} {:?} {:?}", item.symbol.local().as_str(), item, sequence.proof(i));
}
```

Keep numbered lines with LF, replace the absolute unit path with `ROOT`,
then replace numbers immediately after `All(`, `Exists(` and `Var(`
by consecutive integers starting at zero in first-occurrence order, using
one map per row. SHA-256 for the first 214 lines of both A and B is
`8d79dffc97a2ac5209659a4aba2d466ee1bf91a4ceb21e8ed0a3e1128250071e`
locally and `8122f91a7ae1185336ff2f04bdb0884d929cb96c51748634cc7244229067dfc8`
linked.

For the three traced rows run each probe under `gdb -nx -q -batch -x trace.gdb --args`
with the same arguments once, in place of plain invocation. The register
mapping below applies to these unoptimized x86-64 builds. Check the calling
convention again if rebuilding with a different toolchain.

```gdb
set language c
break 'mizar_kernel::checker::definitions::theorem' if $rsi==216 && $rcx==1
run
printf "items=%lu citations=%lu first=%lu\n",$rsi,$rcx,*(unsigned long*)$rdx
bt 4
# Begin child-only commands
python thframe = gdb.selected_frame()
tbreak 'mizar_kernel::checker::definitions::universal_instance'
continue
bt 8
finish
printf "instance=%u\n",$al
python thframe.select()
# End child-only commands
finish
printf "return=%u\n",$al
disable 1
continue
```

[request]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7862296399
[audit]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7860425325
[A]: https://github.com/aabaa/mizar-evo-formal/blob/04060a5d1d205f30448d84a6ad4157a7b0169b23/tests/parsing/subsettrans/tables.miz
[B]: https://github.com/aabaa/mizar-evo-formal/blob/38eacaa5c5b0d0e5cd90549d68f90f17acc6055d/tests/parsing/subsettrans/tables.miz
[delta]: https://github.com/aabaa/mizar-evo-formal/blob/38eacaa5c5b0d0e5cd90549d68f90f17acc6055d/tests/parsing/subsettrans/tables.miz#L271-L408
[target]: https://github.com/aabaa/mizar-evo-formal/blob/38eacaa5c5b0d0e5cd90549d68f90f17acc6055d/tests/parsing/subsettrans/tables.miz#L285-L299
[leaf]: https://github.com/aabaa/mizar-evo-formal/blob/38eacaa5c5b0d0e5cd90549d68f90f17acc6055d/tests/parsing/subsettrans/tables.miz#L289-L292
[law]: https://github.com/aabaa/mizar-evo-formal/blob/38eacaa5c5b0d0e5cd90549d68f90f17acc6055d/tests/parsing/subsettrans/tables.miz#L64-L91
[seq]: https://github.com/aabaa/mizar-evo-formal/blob/38eacaa5c5b0d0e5cd90549d68f90f17acc6055d/formal/source/syntax.miz#L275-L280
[row]: https://github.com/aabaa/mizar-evo-formal/blob/38eacaa5c5b0d0e5cd90549d68f90f17acc6055d/tests/parsing/subsettrans/rows.miz#L6-L11
[zero]: https://github.com/aabaa/mizar-evo-formal/blob/38eacaa5c5b0d0e5cd90549d68f90f17acc6055d/formal/fol/syntax.miz#L9
[formal]: https://github.com/aabaa/mizar-evo-formal/commit/2a5f7f7f3e2acabc15acea79bcae6f3f7995e101
[setup]: https://github.com/aabaa/mizar-evo-formal/blob/2a5f7f7f3e2acabc15acea79bcae6f3f7995e101/tests/parsing/subsettrans/proof-checks.sh#L83-L148
[caller]: https://github.com/aabaa/mizar-evo-formal/blob/2a5f7f7f3e2acabc15acea79bcae6f3f7995e101/tests/parsing/subsettrans/comparison/imports.sh#L40-L81
[hashes]: https://github.com/aabaa/mizar-evo-formal/blob/2a5f7f7f3e2acabc15acea79bcae6f3f7995e101/tests/parsing/subsettrans/comparison/imports.sh#L385-L407
[direct]: https://github.com/aabaa/mizar-evo-formal/blob/2a5f7f7f3e2acabc15acea79bcae6f3f7995e101/tests/parsing/subsettrans/comparison/direct.rs
[assignment]: https://github.com/aabaa/mizar-evo-formal/blob/2a5f7f7f3e2acabc15acea79bcae6f3f7995e101/tests/parsing/subsettrans/comparison/assignment.sh#L23-L43
[old]: https://github.com/aabaa/mizar-evo/commit/89d537e82c50c182686f9863d20bdd937382aa26
[parent]: https://github.com/aabaa/mizar-evo/commit/0c46399032916e2b4d72137bde8a07b27c6920c1
[child]: https://github.com/aabaa/mizar-evo/commit/b724ff5ff1be454122e6193d00296d4bbe84a3ac
[main]: https://github.com/aabaa/mizar-evo/commit/a061ec62442d4eabe783db3c5fba76be05819ca8
[bind]: https://github.com/aabaa/mizar-evo/blob/89d537e82c50c182686f9863d20bdd937382aa26/crates/mizar-checker/src/source_sequent.rs#L2153-L2164
[order]: https://github.com/aabaa/mizar-evo/blob/89d537e82c50c182686f9863d20bdd937382aa26/crates/mizar-kernel/src/checker.rs#L5334-L5354
[block]: https://github.com/aabaa/mizar-evo/blob/89d537e82c50c182686f9863d20bdd937382aa26/crates/mizar-kernel/src/checker.rs#L5648-L5699
[replay]: https://github.com/aabaa/mizar-evo/blob/89d537e82c50c182686f9863d20bdd937382aa26/crates/mizar-kernel/src/checker.rs#L5703-L5747
[use]: https://github.com/aabaa/mizar-evo/blob/b724ff5ff1be454122e6193d00296d4bbe84a3ac/crates/mizar-kernel/src/checker.rs#L5703-L5722
[instance]: https://github.com/aabaa/mizar-evo/blob/b724ff5ff1be454122e6193d00296d4bbe84a3ac/crates/mizar-kernel/src/checker.rs#L6232-L6265
[spec]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L525-L535
