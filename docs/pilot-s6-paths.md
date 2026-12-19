# S6 · Where the remaining SubsetTrans assertions stop

12/19 R2 supplement · TR-02/P0 · [Formal #60][dispatch] · [processor #30][owner] · author investigation

**All 12 original selections stop in collection on both processors.**
Four reach a different guard on #194. The other eight keep their first
diagnostic. The two paths to `pilot_head` require different tests. At
12174 a citation in an **earlier** assertion brings a mixed module into
mathematical collection. At 30101 a term in the **selected** assertion
brings the same module into Algorithm checking.

## Original selections

I joined the [#128 rows](pilot-115-stops.tsv) to the
[prior comparison][cross] by byte start and checked the complete spans
against the [signed-input inventory][inventory]. These are the five
citation stops on #194 plus the seven other S6 sites. The four list rows
already belong to #183's 50 list stops. They add no sites to that census.
The last row is in `pilot_reference_terms`. The rest are in `pilot_terms`.
Each selection starts afresh. Ranges are half-open UTF-8 bytes in
[terms.miz][terms].

The number in parentheses counts labels. A role number gives the first
refused position in the list, counting from one.

| Source lines | Range | #183 first stop | #194 first stop |
|---|---|---|---|
| [245–247][t245] | 11378..11584 | list (8) | role 7, PcLeftDef |
| [248–250][t245] | 11589..11833 | list (6) | role 4, PcTagDef |
| [256][t256] | 12174..12242 | mathematical import | mathematical import |
| [296–299][t296] | 15360..15723 | list (11) | role 2, PilotKeysDef |
| [333][t333] | 18048..18110 | declaration of four | declaration of four |
| [359][t359] | 19644..19730 | declaration of kind | declaration of kind |
| [362][t359] | 19886..19946 | role 1, PilotTokenWordsDef | role 1, PilotTokenWordsDef |
| [473–474][t473] | 27993..28145 | uncited universal | uncited universal |
| [500–501][t500] | 30101..30232 | Algorithm signature | Algorithm signature |
| [504–509][t500] | 30403..30906 | list (2) | role 2, PcTagDef |
| [525][t525] | 31904..31938 | left operand | left operand |
| [643–644][t643] | 38445..38612 | uncited universal | uncited universal |

| Series | Selected | References OK | Collected | Prerequisites passed / reached | Selected proofs passed / reached |
|---|---:|---:|---:|---:|---:|
| #183 fixed | 12 | 12 | 0 | 0 / 0 | 0 / 0 |
| #194 comparison | 12 | 12 | 0 | 0 / 0 | 0 / 0 |

The separate whole-module check reports `Ok(1245)` each time. Each
selection exits 1 with `collection` and the same reason returned by the
release call. **Role** means `checker.definition.citation` (1 vs 5),
**Algorithm signature** means `algorithms.unsupported_source_types`
(1 each). All others report `subset.source.unsupported_or_inconsistent`
(10 vs 6). No candidate enters the [Kernel declaration loop][kernel].
None of these is an unproved-assertion verdict.

## Control outcomes

Each control below starts with the original package. **U** means a
candidate was collected, the Kernel passed the preceding declarations,
then the selected assertion returned `kernel.theorem.unproved`. **Pass**
requires successful replay, exit 0, empty stderr and `release accepted`. A collection
stop reaches neither proof stage. The counts are calls, separate from
the twelve originals and the head module probes.

| Controls | Calls | Collected | Prerequisites passed / reached | Selected proofs passed / reached | U |
|---|---:|---:|---:|---:|---:|
| #183 | 34 | 14 | 14 / 14 | 4 / 14 | 10 |
| #194 | 12 | 3 | 3 / 3 | 0 / 3 | 3 |

The four passes are the original 11308, 31609 and 31790 plus a named
instance at 11308. On #194 the prefix through the offending citation
at 30403 repeats the full selection. These controls yield no new
proof of an original S6 assertion. Proposed changes below are design
options only.

## Which citation fails first?

On #183 the [one-child check][list] stops on 15, 11, 21 and 3 children
at 11378, 11589, 15360 and 30403 respectively, counting commas. No selected role test has run there.
#194 [splits quantified lists][split] and [checks each occurrence in
order][roles]. It admits a predicate definition on this quantified path
or an [explicit public theorem][explicit]. The named goal at 19886
requires a theorem on [#183][single] and #194. Each first offending
label resolves to a **public imported functor definition**. The check
fails before proof replay or testing whether the goal follows.

| Start | Roles in source order | First refused occurrence | Declaration |
|---|---|---|---|
| 11378 | P P P P P P **F** F | 11562..11571 | [PcLeftDef][left] |
| 11589 | T T T **F** F F | 11795..11803 | [PcTagDef][tag] |
| 15360 | P **F** T T T T P P P F P | 15567..15579 | [PilotKeysDef][keys] |
| 19886 | **F** | 19927..19945 | [PilotTokenWordsDef][words] |
| 30403 | T **F** | 30897..30905 | [PcTagDef][tag] |

P denotes predicate definition, T theorem and F functor definition.
After the bold occurrence the letters describe resolved declarations
only. In particular, 15360 also cites PcGetDef at 15701, and 30403
mentions `pilot_set` twice. Neither is its first role failure.

### Reduced citation lists

I kept the full goal at each of the four changed sites. On #183 I used
only the first label or only the offending label. On #194 I used the
prefix just before the first F, that prefix through F, or only F.
Each control list joins the retained spellings with comma and space.

| Start | #183 first label only | #194 prefix before F | #194 prefix through F | F alone on each |
|---|---|---|---|---|
| 11378 | PilotSplitDef, U | U | role | role |
| 11589 | PilotProject, U | U | role | role |
| 15360 | PilotWrittenDef, U | U | role | role |
| 30403 | PilotTypeLookup, signature stop | signature stop | role | role |

At 30403 retaining only PilotTypeLookup exposes a second collection
barrier on both versions. On #194 I traced that shortened selection
(30403..30896) to the seven-input `pilot_head` guard described below.
The full list never reaches this guard.

At 19886 on #183, replacing only the citation with the predicate
definition `PilotConsistentDef` still gives a role stop. The theorem
`PilotWordTransfer` yields U. It states an equality of sets. The
[definition][words] needs a membership to extract consistency.
As a smaller control at 11308, `assert (pilot_exact L) by PilotExactDomain;`
passes. Changing only its citation to `PilotTokenWordsDef` stops on role.

[§16.5.1][labels] gives definition labels a mathematical meaning,
including functors. The refusal identifies a restriction of this
collector. A possible extension would resolve every occurrence to the
appropriate checked defining formulas, retaining visibility, guards,
producer proofs and order. Test an ineligible extra occurrence and a
damaged producer. Never treat the label itself as proof of a consequence.

## The five sites that enter the write or binding checks

### Two quantified goals without justification

At 27993 the goal states a position property under `pilot_layout`.
At 38445 it states simultaneous equalities for two proposed tables.
Both are universal. Without a justification, [the write path][empty]
first calls [the three-child atom reader][atom] on a quantified
formula (28000..28144 and 38452..38611). Neither gets as far as
looking for a predecessor, inspecting the quantified operands or
trying a proof.

On #183 the original at 11308 passes by [PilotExactDomain][exact].
Deleting only ` by PilotExactDomain` gives the same generic stop.
Conversely, inserting ` by PilotPositionTest` at 27993 or
` by PilotStored` at 38445 before the semicolon exposes
`checker.operand-type` in each case. The first offending expressions are
[pilot_layout](../tests/parsing/subsettrans/terms.miz#L122-L125)
at 28026..28055 and
[pilot_term_table](../tests/parsing/subsettrans/terms.miz#L218-L222)
at 38475..38528. Both expect SrcInput first and hit the
[plain-set restriction][operand]. Neither added citation reaches the
role check. These type stops belong only to the controls.

[§20.4.2][assertion] requires the whole formula at that point and
allows omission of justification. [§16.5][omit] gives no free fact
when hints are absent. A possible design would collect a quantified
obligation with no cited facts, keeping the current state, binder
scope, domain guards and checked context. Test both the loop position
and the caller after the two guarded returns. Neither goal follows
merely from finding no citation.

### Initializers and writes

| Start | Actual subject initialization | Nearest non-assert sibling | Membership still needed |
|---|---|---|---|
| 18048 | `ghost const six := pc_add(pc_four, fol_two);` (17692..17736) | `ghost const four := pc_four;` (18015..18043) | [PilotScaledDef][scaled] requires the scale relation |
| 19644 | `const name := pc_right(pc_right(pc_get(I.tokens, b)));` (19346..19400) | ghost constant `kind` (19576..19635) | [PilotSplitWordsDef][wordset] requires both splits |

Both subjects are immutable. The [membership path][write] skips
assertions and looks for a write, including a restricted one-write
branch. Both actual predecessors are `VariableDeclaration`.
[checked_write][checkwrite] fails its first statement-kind check
before comparing the destination or checking the citation.
Even moving the subject's own initializer immediately before the
goal would still leave a declaration.

In scratch copies at each site I replaced only the subject before
`in` by `tmp`, keeping the set term and citation intact. The table
gives the entire text inserted immediately before `assert`, plus a
single trailing space in each case.

| Preceding text | New starts | Result on #183 |
|---|---|---|
| `var tmp := fol_zero;` | 18069, 19665 | generic stop |
| `var tmp := fol_zero; tmp := fol_zero;` | 18086, 19682 | U |
| `var tmp := fol_zero; var alt := fol_zero; alt := fol_zero;` | 18107, 19703 | generic stop at the destination comparison |

The explicit write repeats the initializer value. It isolates the
statement form without supplying either original membership. At [31609][t525]
the unmodified membership after writing `row` passes. Replacing only
`row in` with `p in` stops in collection.

[§20.1.3][decl] distinguishes ghost and ordinary bindings.
A possible initializer rule would preserve the defining value and
its scope, prove the scale or split hypotheses, and prevent a ghost
value from entering executable state. Keep the [write rule][member]
separate, with a [pre-state read and fresh destination version][assign].
A successful comparison of two sets supplies no membership on its own.

### Left operand at 31904

`assert src_object <> src_notation;` compares two resolved public
nullary functors, [SrcObjectDef][object] and [SrcNotationDef][notation].
The [uncited comparison probe][lhs] first asks for a local binding
of the left operand. At 31911..31921 the child of TermReference is
QualifiedSymbol with a UserSymbol leaf ([#128 node observation](pilot-115-stops.md#first-stops-on-183)).
It fails the [identifier test][ident] before local lookup or the write check.
The left side belongs to an assertion. No tag-separation test runs.

Controls on #183 change only `src_object`. Using `src_notation`
still gives a generic stop, even for identical terms. The local `p`
gets past identifier extraction but fails the destination check.
Using `row` instead yields U. The preceding `row := pilot_open_row(g, a, t, p);`
at 31560..31594 supports the original nonzero transfer at 31790,
which passes with `fol_zero` on the right.

Consider a separate closed-term comparison with a checked tag-separation
lemma. Preserve the [local transfer check][transfer] for an actual
destination and replay the prior theorem at its original state. No
separation follows from the spelling or identities of distinct symbols.

## Two paths to the same Algorithm

[terms.miz imports both cursor and group][imports]. Mere visibility does not
identify the path. The collector builds [dependencies from references
inside a window][deps], then follows [imported declarations][closure].
The window and staged symbol set differ on [both versions][deps194].

| Observation | 12174 | 30101 |
|---|---|---|
| Selected goal and citation | Named `pilot_parents` by [PilotParentExistence][exist] | Existential [pilot_type_data][data] by [PilotGroupDataDef][groupdata] |
| Window | 11204..12242, including the contiguous [local suffix][local] | 30101..30232, only the selection for dependency discovery |
| Reference bringing in the module | [11963][t256] cites `PilotReadyDef` at 12089..12102 → [cursor][cursor] | `pilot_set` at 30184..30193 → [group][group] |
| Why head is reachable | cursor imports head directly **and** imports group, which imports head | group imports head. Other definitions there use `pilot_in` and `pilot_subset` |
| Mathematical reading | The reader reaches [head][head] and rejects the Algorithm as a [mathematical item][item]. No complete sequence | The staged reader reaches [the special Algorithm arm][arm]. No complete sequence |
| Preparation of an executable target | No Algorithm staged, no signature check here | [Signature check][sig] entered and refused. No typed block returned |

Selecting 11963 itself reproduces [the outer conjunction stop](pilot-115-stops.md#first-stops-on-183). Its citation still participates in dependency discovery. The
[actual call in cursor][call] is distinct from the reference that
selected the module. At 30101 the witness formula contains the **set
constant** `pilot_set`. Its [definition][group] has no call to
`pilot_head`. Quantified selection stages Algorithm symbols across the
import views and then processes the needed modules. Neither assertion
calls `pilot_head` directly.

[head.miz:23–25][head] declares `I : SrcInput`, six more set inputs
and a set result. The first input resolves to a [Structure][structure].
The [staged check][sig] permits multiple parameters at its initial
arity check. The later `owner.is_some() && inputs.len() != 1` is true.
There is no result-record mismatch. The following single-return and
contract restrictions are **unreached**. Whether the complete body
could be prepared after a signature change remains open.

### Changing one dependency on #183

* For 12174 replace bytes 12089..12104 (`PilotReadyDef, `) with spaces.
  The selected bytes stay fixed. The result is U. Conversely, blank
  11204..11963, leaving the immediately preceding assertion. The generic
  stop persists. Neither blanking establishes the parent-link premise
  of [PilotParentExistence][exist].
* At 30101 replace only `pilot_set` with `fol_zero`. The result is U.
  At 11308 use `assert for S being set holds (pilot_exact pilot_set) by PilotExactDomain;`.
  This reproduces the Algorithm diagnostic. Changing `pilot_set` there
  to `fol_zero` yields U.
* At the same 11308 start use `assert (pilot_exact pilot_set) by PilotExactDomain;`.
  This time the debugger shows the mathematical item failure on
  `pilot_head` with zero staged symbols. The same constant can thus
  expose either guard. The original dependency paths alone do not
  determine the guard.

### Independent entry probes on #183

I loaded `tests.parsing.subsettrans.head` as the entry for each input.
The three calls are separate. [Plain and staged reading][math] report
the number of collected mathematical items including imports.
[Preparation][setmod] reports whether there is a mathematical prefix
and how many typed Algorithm blocks the checker returns. This is the
source typing step only. No pilot executable was built or run.

| head.miz input | References | Plain reading | Staged reading | Preparation |
|---|---:|---|---|---|
| Original | 110 | generic stop | signature stop | signature stop |
| Lines 1–18 only | 32 | 390 | no Algorithm | no Algorithm |
| Lines 1–25, then `  do return B; end;` and `end;` | 32 | generic stop | signature stop | signature stop |
| Same short body, change only `SrcInput` to `set` on line 23 | 32 | generic stop | 390 | prefix present, 1 block |
| Lines 1–18 plus the unary block below | 32 | generic stop | 390 | prefix present, 1 block |

```mizar
definition let B be set; algorithm pilot_head(B) -> set do return B; end; end;
```

The prefix retains `PilotInDef` and `PilotSubsetDef` after the 388
imported items. It yields a mathematical candidate with no executable
target. Conversely, even the unary control with a typed block fails
plain reading of the mixed module. The altered bodies test the gate
only. They do not implement the original contract.

**Candidates for investigation.** For 12174 separate mathematical
exports from Algorithm bodies and track which preceding facts really
contribute. Preserve the identity, visibility and checked closure of
every dependency. For 30101 test whether an executable call is actually
required before requesting Algorithm preparation. Where it is required,
check each input, Structure owner, field, result, contract and body.
Dropping a prior assertion or coercing a Structure to a set would change
the problem.

## Inputs and reproduction

| Role | Commit | Tree |
|---|---|---|
| Formal main, #128 | `38eacaa5c5b0d0e5cd90549d68f90f17acc6055d` | `878486b7010a9621962c23407bd82a89c144c450` |
| Formal #125 integrated sources | `e9c91ba79614befdf6c6377a54612ccd5848b903` | `66b007b30d77c607e6ec24947b65343a3bed2ec1` |
| [#183](https://github.com/aabaa/mizar-evo/pull/183) fixed | `53d49bb51143d03f3f692177904b2c00d81f3b2e` | `9fcdbb89005f3d79fee5376e82c4e9dc618cc8da` |
| [#194](https://github.com/aabaa/mizar-evo/pull/194) comparison | `cc91e16f3d1763c7cc6a31c94e0a48940d32efcd` | `1930ccd4c6728783d5913162a040ebbd4e8ee4c1` |
| [Specification pin](upstream-spec.md) | `22d63fd0673b9b00e589ef4c363f67ca350277ec` | `66a834ce653e86ebf4b8a3555feba0e67c6519fb` |

Edition 2026, [integrated package][package], 388-item parsing.miz.
SHA-256 of `integrated.files` is
`7febb48779a34832314bc9a8ca9c877ac878717d3ddfeb4fa2b4557bccffb7f9`.
[Input hashes](pilot-115-stops.md#inputs-and-authority) match, including
`terms.miz` (`5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384`).
Original head.miz SHA-256 is
`3ba032ac1c886773aad954ed6cb235f0b3be3855df23f3d70673df206a930d8b`.
The 417-item and historical 176-trial series are outside this run.

<details>
<summary>Replay commands and guard observations</summary>

Linux x86-64, Rust and Cargo 1.99.1, Python 3.12.3. Run at the Formal
root with `UPSTREAM` set to the absolute processor clone path. Use
fresh directories and offline Cargo dependencies. The [launcher][launcher]
archives #183. The [application][probe] selects the complete statement
by byte start, checks whole-module references separately, then collects
and makes the [release call][proof].

```sh
P=tests/parsing/subsettrans
bash "$P/test-launcher.sh"
log=$(mktemp)
CARGO_PROFILE_DEV_OPT_LEVEL=2 bash "$P/proof-checks.sh" --pilot-115 | tee "$log"
W=$(head -n 1 "$log")
python3 - "$W" <<'PYTHON'
import pathlib, runpy, subprocess, sys
w = pathlib.Path(sys.argv[1])
p = runpy.run_path("tests/parsing/subsettrans/comparison/pilot-115.py")
unit = w / "integrated"
rows = p["inventory"]((unit / "src" / p["P"] / "terms.miz").read_bytes())
chosen = {11378,11589,12174,15360,18048,19644,19886,27993,30101,30403,31904,38445}
for row in rows:
    if int(row["start"]) in chosen:
        result = subprocess.run([w/"target/debug/application", p["MODULE"], row["start"]],
                                cwd=unit, capture_output=True)
        assert p["check"](row, result), row
        chosen.remove(int(row["start"]))
assert not chosen
PYTHON
```

The launcher dispatch test returned 0. I stopped the broad replay
after 12174 and checked the twelve S6 results with the existing
`inventory` and `check` functions. I reused the three S6 outputs already
recorded by the launcher and called the same binary for the other nine
on a byte-identical package. All twelve matched the original span,
statement hash, stdout hash, stderr and status. The recipe above
allows the launcher to finish and illustrates the focused check without
log reuse. The [full-census evidence][audit] is historical.

For #194 use the same probe source and a separate target. Both generated
probe locks have SHA-256
`26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9`.

```sh
D=$(mktemp -d)
mkdir "$D/processor"
git -C "$UPSTREAM" archive cc91e16f3d1763c7cc6a31c94e0a48940d32efcd |
  tar -xC "$D/processor"
cp -r "$W/probe" "$D/probe"
cp "$D/processor/Cargo.lock" "$D/probe/"
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
export CARGO_PROFILE_DEV_OPT_LEVEL=2 CARGO_TARGET_DIR="$D/target"
(cd "$D/probe" && cargo build --offline --bin application &&
  cargo build --locked --offline --bin application)
for n in 11378 11589 12174 15360 18048 19644 19886 27993 30101 30403 31904 38445
do
  (cd "$W/integrated" &&
    "$D/target/debug/application" tests.parsing.subsettrans.terms "$n") ||
    echo "$n exit $?"
done
```

For each control start from a fresh copy of `$W/integrated`. Edit bytes in
`src/tests/parsing/subsettrans/terms.miz` as indicated, retaining the
semicolon. Select the resulting start, using `$W/target/debug/application`
for #183 and `$D/target/debug/application` for #194. The inventory stays fixed. A blank replaces every byte in the range
with one space, including any line breaks. A reference count refers to the whole entry
on that input. A candidate is the probe's producer and goal output.

For a byte comparison, form one UTF-8 line per application call,
with five tab-separated fields and LF. Use decimal start, SHA-256
of the complete terms.miz bytes, decimal exit status, SHA-256 of
stdout and SHA-256 of stderr. Use lowercase hex, sort the lines
bytewise without a header and hash the concatenation.

| Calls | SHA-256 |
|---|---|
| #194 originals (12) | `a592f001fad87a306a2e209deca18b3db21f5b29acf689065fc9a680cf7720ac` |
| #183 controls (34) | `50082268bf1c62557c236ab261230577a79d93570fff6f5aa9ef1e6b29c97119` |
| #194 controls (12) | `3b07b32009418cd68899a3b96408fef95bb91c383acc1a7337c6a5a131cf6b48` |

For each candidate set APP to the corresponding binary and START to
the new start. I reran these calls with the following breakpoint.
It is [after every declaration check][kernel] and before
checking the additional assertion. Verify the call stack includes
`check_definitions` and the release path. Continue to the final verdict.

```sh
gdb -nx -batch -ex 'set debuginfod enabled off' -ex 'set confirm off' \
  -ex 'break mizar_kernel::checker::definitions::assertion' \
  -ex run -ex 'bt 4' -ex continue --args "$APP" tests.parsing.subsettrans.terms "$START"
```

For localization I used separate unoptimized builds with debug info
(`CARGO_PROFILE_DEV_OPT_LEVEL=0 CARGO_PROFILE_DEV_DEBUG=2` and a fresh
target). No processor edits. The scratch caller used the [same loader][probe],
loaded the graph once and selected the same nodes by start. For each
`NameResolution::Resolved(t)` in `check_module_references(&graph)`
inside the span, inspect `graph.source(t.symbol().module())` and look
up `t.symbol()` in its symbol environment for kind and visibility.
Then call `check_assertion_instance(&graph, site)`. These observations
are reproducible with GDB source breakpoints in `mizar-checker/src/source_sequent.rs`.

| #183 | #194 | Inspect |
|---|---|---|
| 4316, 4401 | 4410, 4419 | Single-list return or role. On #194 all five hit 4419, none hit 4410. In order 11378, 11589, 15360, 19886, 30403, `uses.len` was 6, 3, 1, 0, 1. Check `entry.kind`, `entry.primary_spelling`, `entry.visibility`. |
| 811 | — | `reference.site.spelling`, `reference.site.range` and `expected` for the two added citations |
| 4215, 4262, 4279, 4282 | — | Last reached call for the left binding, atom extraction and checked write. 4282 tests the wrong destination. Compare the [original node spans](pilot-115-stops.tsv). |
| 4430 | 4470 | `range`, `staged.len` (0 and 10 on both builds) |
| 3629 | 3639 | `symbol.kind` and `symbol.primary_spelling` (Algorithm, pilot_head) |
| 4942, 1147 | 5001, 1147 | Staged dispatch, then `entry.primary_spelling`, `owner`, `inputs.len`, `returns_record`, `staged` (pilot_head, Some, 7, false, true) |

For the head table use each indicated head.miz copy, LF line endings,
and the same loader with entry `tests.parsing.subsettrans.head`.
Replace the generated application.rs from `use mizar_checker::source_sequent::check_assertion_instance;`
through the end of main's body, retaining its closing brace. Build
the new scratch probe as above and run it with this entry as its only
argument. These calls report results without invoking release or execution.

```rust
use mizar_checker::source_sequent::{check_imported_definitions,
    check_staged_definitions, check_set_module};
use mizar_resolve::env::SymbolKind;
let (_, env) = graph.source(&entry).ok_or("missing entry")?;
let algs: Vec<_> = env.symbols().iter()
    .filter(|s| s.kind() == SymbolKind::Algorithm)
    .map(|s| s.symbol().clone()).collect();
println!("refs {}", check_module_references(&graph)?.iter().count());
println!("math {:?}", check_imported_definitions(&graph).map(|s| s.items().len()));
if !algs.is_empty() {
    println!("staged {:?}", check_staged_definitions(&graph, &algs)
        .map(|s| s.items().len()));
    println!("set {:?}", check_set_module(&graph, &[]).map(|(m,v)| (m,v.len())));
}
Ok(())
```

</details>

These are isolated comparison probes. No formal definition, processor,
pin, TCB, axiom, inference rule or acceptance criterion changed. No
strict execution, independent R generation, integrated P ⇒ R validation,
M1c or G3 credit. Loop and normal-return obligations were not remeasured.
This is unsigned author evidence, with no new independent audit.

[dispatch]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7859085790
[owner]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7859081218
[cross]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7857933628
[inventory]: ../tests/parsing/subsettrans/comparison/pilot-115.tsv
[terms]: ../tests/parsing/subsettrans/terms.miz
[t245]: ../tests/parsing/subsettrans/terms.miz#L245-L250
[t256]: ../tests/parsing/subsettrans/terms.miz#L253-L256
[t296]: ../tests/parsing/subsettrans/terms.miz#L296-L299
[t333]: ../tests/parsing/subsettrans/terms.miz#L326-L335
[t359]: ../tests/parsing/subsettrans/terms.miz#L353-L362
[t473]: ../tests/parsing/subsettrans/terms.miz#L473-L474
[t500]: ../tests/parsing/subsettrans/terms.miz#L500-L509
[t525]: ../tests/parsing/subsettrans/terms.miz#L512-L526
[t643]: ../tests/parsing/subsettrans/terms.miz#L631-L644
[kernel]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L5334-L5356
[list]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4313-L4319
[split]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4323-L4333
[roles]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4400-L4435
[explicit]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4631-L4644
[single]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4386-L4402
[left]: ../formal/source/parsing.miz#L2554
[tag]: ../formal/source/parsing.miz#L4711-L4724
[keys]: ../tests/parsing/subsettrans/readings.miz#L14
[words]: ../tests/parsing/subsettrans/projections.miz#L269-L280
[labels]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L525-L536
[empty]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4252-L4269
[atom]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4135-L4152
[exact]: ../tests/parsing/subsettrans/singleton.miz#L1258-L1261
[operand]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L803-L813
[assertion]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[omit]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L501-L516
[scaled]: ../tests/parsing/subsettrans/scan.miz#L1086-L1088
[wordset]: ../tests/parsing/subsettrans/projections.miz#L250-L252
[write]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4263-L4299
[checkwrite]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4187-L4202
[decl]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L159-L197
[member]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4596-L4619
[assign]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L249-L270
[object]: ../formal/source/syntax.miz#L74-L75
[notation]: ../formal/source/syntax.miz#L209-L210
[lhs]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4212-L4226
[ident]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L176-L182
[transfer]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4590-L4603
[imports]: ../tests/parsing/subsettrans/terms.miz#L3-L7
[deps]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4403-L4430
[closure]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4663-L4771
[deps194]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4443-L4470
[exist]: ../tests/parsing/subsettrans/reach.miz#L16-L19
[data]: ../tests/parsing/subsettrans/leaves.miz#L17-L20
[groupdata]: ../tests/parsing/subsettrans/singleton.miz#L1114-L1120
[local]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4227-L4250
[cursor]: ../tests/parsing/subsettrans/cursor.miz#L3-L13
[group]: ../tests/parsing/subsettrans/group.miz#L3-L34
[head]: ../tests/parsing/subsettrans/head.miz#L9-L34
[item]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L3619-L3630
[arm]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4931-L4950
[sig]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L1100-L1155
[call]: ../tests/parsing/subsettrans/cursor.miz#L108
[structure]: ../formal/source/syntax.miz#L548-L559
[math]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4069-L4101
[setmod]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L999-L1045
[package]: ../tests/parsing/subsettrans/comparison/pilot-115.py#L21-L58
[launcher]: ../tests/parsing/subsettrans/proof-checks.sh
[probe]: ../tests/parsing/subsettrans/comparison/application.sh#L13-L80
[proof]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-proof/src/status.rs#L91-L135
[audit]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7858242083
