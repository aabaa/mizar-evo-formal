# S5 · Why three SubsetTrans assertions remain unproved on #183

**Only 31790 passes among the four tracked assertions.** All three
refusals have eligible citations, verified theorem proofs and successful
Kernel application checks. The final attempt to match each theorem
to the selected goal fails. Projection lacks four premises and takes
only the last conjunct.
Limits lacks the scale premise and needs to eliminate an equal witness.
Binding has the selection and write, but lacks evidence for the type read.

[Originals](#original-observations) · [Controls](#scratch-controls) ·
[Revisions](#scope-and-inputs) · [Reproduction](#reproduction)

## Original observations

| Bytes in pilot_terms | Producer span in its module | Checked declarations | Cited slot | Final result |
|---|---|---:|---:|---|
| [11838..11958](../tests/parsing/subsettrans/terms.miz#L251-L252) | projections 2516..4321 | 404 | 396 | Unproved, 8 of 8 parameters still unbound |
| [18210..18258](../tests/parsing/subsettrans/terms.miz#L335) | scan 9747..13323 | 422 | 404 | Unproved, 3 of 3 unbound |
| [31790..31813](../tests/parsing/subsettrans/terms.miz#L519-L523) | tables 2757..3902 | 224 | 201 | Accepted after the write |
| [32207..32316](../tests/parsing/subsettrans/terms.miz#L529-L530) | binding 4148..5746 | 572 | 567 | Unproved, 7 of 16 unbound |

Slots are zero-based within each sequence. All four report
`references Ok(1245)`. The final [checkpoint][check] returns false
for the three targets. The [assertion check][assertion] propagates
`kernel.theorem.unproved` (exit 1). The counts measure unbound theorem
variables in the last matching attempt at line 5835, after the earlier
whole-formula attempts. These include a separate attempt to open the
shorter universal prefix at 11838.

| Original selection | Sites | Collected | Declaration prefix passed | Selected proof passed | Selected proof refused | Proof unreached |
|---|---:|---:|---:|---:|---:|---:|
| S5 targets | 3 | 3 | 3 | 0 | 3 | 0 |
| Positive control | 1 | 1 | 1 | 1 | 0 | 0 |
| Full replay including these four | 115 | 21 | 21 | 11 | 10 | 94 |

The [fixed inventory][inventory] is in file order. The first refusal
overall is 11204, the first pass 11308 and the first collection stop
11378. Each selection runs separately. The 94 have no prefix or selected
proof verdict. All 11 successes necessarily passed the prefix. For all
ten refusals I also observed entry into the selected assertion on a
second build and matched the probe outputs. See [reproduction](#reproduction).

**Positive control.** 31790 is uncited. It reuses the
[PilotOpenRowNonzero](../tests/parsing/subsettrans/tables.miz#L62-L91)
instance at [31476](../tests/parsing/subsettrans/terms.miz#L516-L523).
The [write rule][write] produces two identical inequalities on
`pilot_open_row(g,a,t,p)`. The [Kernel][assertion] checks
the universal instance and identity of the two sides with no local step
list. This supplies no binding evidence.

[write]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4589-L4596

## How to locate a refusal

Read the [selected collector][collect], [release call][release] and
[Kernel loop][prefix] in that order. A successful whole-module reference
count says nothing about the selected proof. A candidate with
`kernel.theorem.unproved` could still be hiding a broken imported theorem.
Entry into [`definitions::assertion`][assertion] means the entire
declaration loop returned successfully. Reaching line 5714 means
[`applications`][guards] accepted the full goal, including any Structure
guard. These checks are distinct from establishing the mathematical
hypotheses of a theorem.

A [contextual assertion][local] starts with any applicable domain and
state assumptions. The Kernel keeps a prior claim only if replay succeeds.
A failed optional claim does not terminate the check.
The final [`checkpoint`][check] tries a whole
instance or alpha-equivalence, then a shorter universal prefix with fresh
variables. Its last route matches the conclusion and fills missing
variables from individual facts matching guard conjuncts. [Inference][infer]
matches corresponding term positions. It does not search underneath
a nested quantifier. The final test at 5835–5842 short-circuits if variables
remain, before checking the substituted conclusion and every required part.
A refusal supplies no mathematical counterexample.

[collect]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4366-L4438
[release]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-proof/src/status.rs#L89-L138
[prefix]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L5332-L5356
[assertion]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L5705-L5760
[guards]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L5509-L5618
[local]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4440-L4546
[check]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L5763-L5843
[infer]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L6496-L6555
[suffix]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4227-L4250

## 11838 · Projection

[The goal](../tests/parsing/subsettrans/terms.miz#L241-L252) binds
`z,s,k,B`. Write `L` and `R` for `pc_left` and `pc_right`. From
`z = src_token(s,k,B)` it asks for `R(R(z)) = B`.
[PilotTokenProjection](../tests/parsing/subsettrans/projections.miz#L83-L90)
binds eight sets. Substituting `L(z), R(z), L(R(z)), R(R(z))` for
`span, r1, kind, word` leaves two extra pairs of premises and a larger
conclusion.

* Coordinate uniqueness is needed at both pairs, `(s,(k,B))` and `(k,B)`.
  The independent selection at 11204 is itself unproved.
  [PilotCoordinates](../tests/parsing/subsettrans/singleton.miz#L1232-L1256)
  gives the property via an equal witness.
* Two [splits](../tests/parsing/subsettrans/projections.miz#L77-L81)
  must describe the actual reads at `z` and `R(z)`. Even the generic split
  assertion at 11378 stops at its list. The [quantified path][suffix]
  replays neither earlier assertion here.
* The law concludes three equalities. The selected goal takes only the last.

**Measured.** There are zero local steps. The four-binder goal opens
against the eight-binder law. Its matrix lacks four guard conjuncts and
two output equalities. In the final fallback the result is a conjunction
and the goal still has an outer universal. No fact can bind a variable.
The eight remaining IDs are 9133 through 9147 by twos. The source
uses only set binders, with no missing Structure guard.

**Small comparison.** P2 with all five guard conjuncts and all three
outputs passes on the same 404 declarations and slot. P3 keeps all five
but asks only for `R(R(z)) = B`. It is unproved even though the last
equality follows by conjunction elimination. P4, P5, P7 and P8 each
drop one of the four supporting premises from P2 and fail. P6 changes
the last value to `k` and fails. This separates specialization of the
nested terms from constructing the shorter proof. For this pair code
the right component of [a token](../formal/source/syntax.miz#L287-L291)
is itself the pair of kind and bytes. The mathematical projection is
consistent with [the right selector](../formal/source/parsing.miz#L2696-L2710).

**Candidate repair.** Establish the two coordinate instances, eliminate
their equal witnesses, and prove the splits from the actual left and right
definitions including the default case. Apply the full specialized result
and project its last conjunct in a separate checked step. A lemma with the
exact four-variable goal would have to discharge all those steps itself.

## 18210 · Limits

[The goal](../tests/parsing/subsettrans/terms.miz#L326-L335) is
`pilot_limits(pc_four,six)`.
[PilotCuts](../tests/parsing/subsettrans/scan.miz#L285-L295) requires
`pilot_scale(four,five,six)` and returns
`∃n. n = six ∧ pilot_limits(four,n)`. The middle parameter occurs only in
the guard. None of the three arguments can be inferred by comparing an
existential with the requested atom.

[Scale](../tests/parsing/subsettrans/scan.miz#L208-L216) consists of six
successor facts. 17865 stops at a list, 18048 at the preceding declaration.
The [transfer](../tests/parsing/subsettrans/scan.miz#L1083-L1113) at 18115
proves equality of two sets. Both can be empty when scale fails, so
equality alone cannot supply a member or the limits predicate. For
example, an arbitrary empty `six` violates `fol_zero in six` even though
the equality holds. This informal example applies to the isolated context
without the initializer. The equality uses the local `four` where the
selected goal uses `pc_four`.

**Measured.** The [suffix][suffix] starts at 18048, just after
`ghost const four`. It contains no initializer equality for `four`,
`five` or `six`. There are two proposed claims. Membership (slot 418) fails its
local recheck. The transfer (420) passes. Thus the final checkpoint has
one equality, no scale fact and no membership. All three set variables
remain unbound (21954, 21956, 21958). The earlier optional failure
is distinct from the terminal refusal at slot 404.

**Small comparison.** Fix the endpoints to `pc_four` and the current
`six`. Quantify just the middle value `f` under the scale hypothesis.
With PilotCuts the existential passes (L2) and its direct consequence
`pilot_limits(pc_four,six)` fails (L3). Keeping L3's formula and citing
PilotScaledLimits passes (L4). With the original unguarded goal even this
second citation fails (L5). Only the middle parameter remains unbound.
Replacing `pc_four` with `four` (L8), swapping scale positions (L6)
and changing the witness equality (L7) each fail.

**Candidate repair.** Prove the chain for the actual sums with checked
initializer equalities. Use a checked instance of
[PilotScaledLimits](../tests/parsing/subsettrans/scan.miz#L1115-L1135)
with the same middle argument, or eliminate the equal witness of
PilotCuts. The transfer route also needs the scaled membership at that
tuple and the defining property of the limited set.

## 32207 · PilotMatchedBinding

For [the original nested expression](../tests/parsing/subsettrans/terms.miz#L500-L530),
put `N = I.nodes`, `z = pc_get(N,t)` and `k = pc_tag(z)`.
[PilotMatchedBinding](../tests/parsing/subsettrans/binding.miz#L106-L146)
has 16 parameters and six hypotheses. Its conclusion fixes
`g,a,t,k,o,s,r`, with `r` the written row. Matching `k` to an entire
expression does not also instantiate `N` or `z`.

[The local suffix][suffix] starts at the ordinary `const tag`. The
group/type facts before it cannot be used here. Selected separately,
30101 stops in Algorithm staging, 30403 at a list and 30921 at the outer
disjunction. [The field belongs to SrcInput](../formal/source/syntax.miz#L548-L560).
A Structure guard for `I` establishes no
[type data, successful read or type projection](../tests/parsing/subsettrans/binding.miz#L47-L69).
The two memberships must use one serial and the tag must equal the
read result. Neither nonzero nor a transfer equality proves the
classification required by [the binding definition](../tests/parsing/subsettrans/rows.miz#L13-L18).

**Measured.** The declaration loop passes [PcAddDef with its original
correctness clauses](../formal/source/parsing.miz#L2015-L2022)
at slot 251, after PcAddExistence and PcAddUniqueness at 249–250.
The nested term uses pc_tag (372), pc_get (317) and field 6
of SrcInput (183), with its owner guard present.
Five assumptions introduce the owner guard, `tag = k`, `p₀ = s`, the
two branches for `p₁` and `row₁ = pilot_open_row(g,a,t,p₁)`. The local
IDs are 16611, 16624 and 16683 for `p₀,p₁,row₁`. Five claims enter the
facts at Kernel line 5736 in this order.

| Earlier position | Slot | Fact checked in this replay |
|---|---:|---|
| 31249 | 479 | selection of p₁ |
| 31476 | 458 | pre-write nonzero |
| 31609 | 471 | written row membership with p₁ |
| 31686 | 473 | write-to-hit equality |
| 32057 | 477 | chosen-to-bound equality |

The uncited assertions at 31790 and 31904 add no claim here.
The two citations at 31953 also fall outside the local replay rule.
From ten facts and the conclusion the matcher binds nine parameters,
including `tag` and `p`. The unmatched variables are precisely
`N,n,b,v,site,S,z` (11211, 11213, 11221, 11223, 11225, 11227, 11229).
The final check of all six instantiated hypotheses is unreached.
The data, read and projection facts are absent. The other three
hypotheses have matching facts, with the same `p₁` in both memberships.

**Why the missing evidence matters (informal).** Consider just this suffix
with an empty node table. The [missing read](../formal/source/parsing.miz#L3126-L3141)
gives zero. Zero is [empty, hence no pair](../formal/fol/syntax.miz#L8-L27),
so the [tag](../formal/source/parsing.miz#L4709-L4713) is zero by the default
[selectors](../formal/source/parsing.miz#L2552-L2567). Both [object](../formal/source/syntax.miz#L73-L76) and
[notation](../formal/source/syntax.miz#L208-L211) tags are nonempty.
The else selection and matching write can succeed while both binding
alternatives fail. This tests sufficiency of the isolated facts only.
Reachability from the full Algorithm's preconditions is a separate question.

**Small comparisons.** B2 quantifies just `b,v,site,S`. It uses
`I.nodes,count,t`, the nested read and tag, and the live bindings in the
full conditional law. This passes with 572 items, the same slot and only
the Structure assumption outside the formula. It proves the implication.
It does not establish its antecedent in the program. Deleting any one
of its six hypotheses fails (B3, B4, B6, B7, B9, B12). So do a different
serial in the write (B5), another key (B10) and using `I.tokens` just in
the data clause (B11). B13 replaces abstract `S` by `pilot_set` and stops
earlier in collection.

B8 uses the flat `tag` and PilotSelectionBinding. All eight parameters
bind. This time [line 5839][check] is reached once, for the disjunction
`tag = src_object or tag = src_notation`. The check fails there before
the two membership checks for this theorem. This separates missing classification from
failure to match a nested term. Changing both the goal and the citation
also changes the prefix to 422 items.

**Candidate repair.** Keep the group witnesses through the child read.
Prove the data, lookup and projection at one key and one value, then
carry those proved facts across the immutable tag capture and the two
writes. Alternatively prove classification by PilotMatchedTag, transport
along `tag = k` and apply [PilotSelectionBinding](../tests/parsing/subsettrans/tables.miz#L384-L408)
to the same selection and write. Neither route needs to assume
`src_object <> src_notation`. Never import an unproved earlier assertion
or identify different versions of `p`.

## Scratch controls

These 44 calls use 39 single-statement changes and five unchanged
repeats, each in a fresh package copy. They retain imports. Minimality
refers to the changed statement or local proof step. No scratch pass
adds to the original count.

| Series | Collected | Prefix passed | Release accepted | Selected proof unproved | Proof unreached |
|---|---:|---:|---|---|---|
| Projection | 8 | 8 | P1, P2 | P3–P8 | Px, Pr, P0 |
| Limits | 8 | 8 | L1, L2, L4 | L3, L5–L8 | Lx, Lr, L0 |
| Binding | 12 | 12 | B1, B2 | B3–B12 | B13, Bx, Br, B0 |
| Write | 6 | 6 | W1–W4, W6 | W5 | None |
| **44 calls** | **34** | **34** | **12** | **22** | **10** |

* For all 22 refusals the debugger reached the selected check after
  the prefix and the application guards. Their printed candidates
  and errors matched the ordinary probe. P2, L2, L4 and B2 passed
  via the shorter universal prefix (line 5806).
* P1, L1 and B1 restate the cited theorem. They pass on **206, 94 and
  374** declarations respectively. Removing terms can change dependency
  closure. P2, L2 and B2 retain the original nested terms or endpoints
  and reproduce the original ordered declaration names and citation slots.
  I compared all printed `slot` lines for each pair.
* For each target, an unknown name (suffix `x`) gives
  `name.unresolved: S5Absent` in both reference and selected collection
  checks. A resolved but [ineligible citation][role] (`r`) gives
  `checker.definition.citation`. Omitting the citation (`0`) sends
  these goals to the [write path][no-by] and gives
  `subset.source.unsupported_or_inconsistent`.
  B13 gives `algorithms.unsupported_source_types`. These are all
  collection stops.
* The unchanged 31790 control reproduced its exact stdout hash and
  passed before and after each series. W5 resets the row to zero.
  Its post-write side is now `fol_zero <> fol_zero` and fails even
  though the pre-write theorem is intact. W6 restores the success.

[no-by]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4259-L4268
[role]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4309-L4402

## Limits of the result

The repair candidates are proposals only. No change to product code,
definitions, the signed input or expectations, pin, TCB, axioms, inference
rules or acceptance policy. No new standalone local or linked proof
count. Loop proofs **0/3** and normal returns **0/2** are
[carried forward](pilot-115-stops.md#separate-series-and-limits) without
rechecking. No strict execution, independent R generation, integrated
P ⇒ R validation, M1c or G3 certification.

## Scope and inputs

12/19 第2回・R2 追補 **S5** (TR-02/P0). [Formal dispatch](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7859085790) · [processor dispatch](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7859081218) · [previous classification](pilot-115-stops.md) · [signed #125 evidence](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7850566142).
These are unsigned author observations. Both issues stay open.

| Role | Commit | Tree |
|---|---|---|
| Formal main including #128 | `38eacaa5c5b0d0e5cd90549d68f90f17acc6055d` | `878486b7010a9621962c23407bd82a89c144c450` |
| Integrated input #125 | `e9c91ba79614befdf6c6377a54612ccd5848b903` | `66b007b30d77c607e6ec24947b65343a3bed2ec1` |
| Comparison processor #183 | `53d49bb51143d03f3f692177904b2c00d81f3b2e` | `9fcdbb89005f3d79fee5376e82c4e9dc618cc8da` |

Edition 2026. All 31 packaged Mizar sources match #125 byte for byte.
**388** identifies the integrated parsing input. **115** counts the
separately selected assertions in [terms.miz][terms]. The number of
declarations actually replayed varies with each selection. Neither the
417-item variant nor #194 enters these results.

| SHA-256 input | Digest |
|---|---|
| integrated.files | `7febb48779a34832314bc9a8ca9c877ac878717d3ddfeb4fa2b4557bccffb7f9` |
| formal/source/parsing.miz | `52e3411d5ee5ca74653477a9a099469b2637a6c62a126fdcdf843ff7f8464076` |
| terms.miz | `5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384` |
| [pilot-115.tsv][inventory] | `12847e85e49f3e86290e9a7895a31a7a4cd69aee1447873489c621e37f4093f1` |

At the [unchanged pin](upstream-spec.md), [§20.4.2][spec-assert]
requires the entire formula at its program point. [§16.5][spec-by]
distinguishes resolving evidence from proving the thesis.
[§14.4][spec-quant] keeps a restriction under its quantifier.
[§20.1.4][spec-write] requires pre-state reads and a distinct post-state
equality. These are the criteria for interpreting the examples. The
isolated #183 comparison does not establish conformance at the pin.

[terms]: ../tests/parsing/subsettrans/terms.miz
[inventory]: ../tests/parsing/subsettrans/comparison/pilot-115.tsv
[spec-assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[spec-by]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L471-L516
[spec-quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L332-L399
[spec-write]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L259-L270

## Reproduction

Linux x86_64, Rust and Cargo 1.99.1, Python 3.12.3, GNU GDB 15.1.
Use fresh full-history clones at the commits above and the offline Cargo
cache. Run in Formal. The launcher builds from the processor archive using
two jobs. The resulting probe lock digest is
`26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9`.

```sh
export UPSTREAM="$(cd ../mizar-evo && pwd)"
P=tests/parsing/subsettrans
bash "$P/test-launcher.sh"
CARGO_PROFILE_DEV_OPT_LEVEL=2 bash "$P/proof-checks.sh" --pilot-115 > ../pilot.log
W=$(head -1 ../pilot.log)
python3 "$P/comparison/test-pilot-115.py" "$W"
(cd "$W/integrated" && sha256sum -c --quiet ../integrated.files)
```

Both scripts and the Python check returned 0. The [launcher](../tests/parsing/subsettrans/comparison/pilot-115.py)
compares the spans, statement hashes, complete stdout hashes, stderr and
exit codes. The [application probe](../tests/parsing/subsettrans/comparison/application.sh#L13-L80)
selects by byte offset and uses the release policy. All reported offsets
are half-open UTF-8 byte ranges. No results were written to the
[inventory][inventory].

<details>
<summary>Repeating the Kernel observations without patching the processor</summary>

Use a second target and the same locked dependencies. To identify the
local proof steps and the names behind numeric slots, copy the generated
application probe into a separate scratch package. Immediately after
`println!("candidate {goal:?}");` in the copied probe, print

```rust
eprintln!("steps {:?}", sequence.proof(sequence.items().len()));
eprintln!("law {:?}", sequence.items()[slot]);
for (i, x) in sequence.items().iter().enumerate() {
    eprintln!("slot {i} {}", x.symbol.local().as_str());
}
```

```sh
cp -r "$W/probe" "$W/trace"
# Add the prints above in trace/application.rs only.
cat >> "$W/trace/Cargo.toml" <<'EOF'
[profile.dev.package.mizar-kernel]
opt-level=0
debug=2
EOF
CARGO_TARGET_DIR="$W/trace-target" CARGO_PROFILE_DEV_DEBUG=0 \
  CARGO_PROFILE_DEV_OPT_LEVEL=1 CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 \
  cargo build --offline --locked --manifest-path "$W/trace/Cargo.toml" --bin application
(cd "$W/integrated" && gdb -nx -q --args "$W/trace-target/debug/application" \
  tests.parsing.subsettrans.terms 32207)
```

Set breakpoints in [checker.rs][assertion] on entry to
`mizar_kernel::checker::definitions::assertion` and at lines 5714, 5764,
5736, 5806 and 5835. Use `run`, then `continue` through exit.
At 5764 record `index` and print the `facts` slice. Read `*i` when a claim
passes at 5736. At 5835 inspect `bindings.len`, `vars.map.length` and
`opening.len`. For the three original targets, `vars` has a single leaf.
Read its first `vars.map.length` keys at `vars.map.root.0.node.pointer.keys`
and match them to the printed law in binder order. In B8 also stop at
5839 and print `required` for each visit.
Repeat with each selected offset. For each original trace compare
the statement through the candidate, exit and diagnostic with
`$W/sites/START.{out,err,status}` after separating the extra prints.
The diagnostic build used the same application body under the binary
name `inspect`. I used a separately constructed copy with the
same manifest and 31 sources for original traces. On the second trace I
printed the fact slices and remaining IDs where applicable. Only the original launcher
supplies the baseline verdict.

</details>

<details>
<summary>Exact construction and replay of the scratch controls</summary>

IDs are local to S5. Keep the entire package. In a fresh copy per call
replace just the selected statement, from `assert` through `;`, by
`assert ` + the specified text + `;`. For a restatement join the indicated
source lines with single spaces after splitting on whitespace, then add
` by ` and the theorem name. For edits keep all other bytes, including
line breaks. Deleting a conjunct includes the following ` & ` if first,
otherwise the preceding ` & `. Use literal single spaces throughout the
one-line variants. All positions remain the original start offsets.

For each of P, L and B use the corresponding original at 11838, 18210 and
32207. Suffix `x` changes only the citation to `S5Absent`. Suffix `r`
uses `PcRightDef`, `PilotLimitsDef` or `PilotBindingDef` respectively.
Suffix `0` deletes the justification, stripping trailing whitespace before
the semicolon.

* **P1** restates projections.miz lines 84–90 by PilotTokenProjection.
  **P2** deletes `span, r1, kind, word, ` from the binder list and makes
  the simultaneous substitutions above. **P3–P8** each start from P2.
  P3 retains just the last conclusion equality. P4 deletes the second
  split, P5 the second coordinate clause. P6 changes the last
  `= B` to `= k`. P7 deletes the first coordinate clause, P8 the first split.
* **L1** restates scan.miz lines 294–295 by PilotCuts.
  **L2** uses `for f being set st (pilot_scale pc_four, f, six) holds ex n being set st n = six & (pilot_limits pc_four, n) by PilotCuts`.
  **L3** replaces the part between `holds ` and ` by` with
  `(pilot_limits pc_four, six)`. **L4** changes L3's citation to
  PilotScaledLimits. **L5** makes the same citation change in the original.
  **L6** swaps `f, six` in L4's guard. **L7** changes L2's `n = six` to
  `n = f`. **L8** changes only the original `pc_four` to `four`.
* **B1** restates binding.miz lines 109–113 by PilotMatchedBinding.
  **B2** uses the following single line.

```text
for b, v, site, S being set st (pilot_type_data I.nodes, t, b, v, site, S) & (pilot_type_read I.nodes, count, t, pc_get(I.nodes, t)) & (pilot_type_projection pc_get(I.nodes, t), b, v, S, pc_tag(pc_get(I.nodes, t))) & tag = pc_tag(pc_get(I.nodes, t)) & p in pilot_selection(tag, o, s) & row in pilot_writes(g, a, t, p, row) holds (pilot_binding g, a, t, pc_tag(pc_get(I.nodes, t)), o, s, row) by PilotMatchedBinding
```

* **B3–B7** respectively delete the tag equality, delete the read, replace
  only the write's `p` by `s`, delete selection or delete the write in B2.
  **B8** uses the original, replacing the nested tag by `tag` and the
  citation by PilotSelectionBinding. **B9–B13** start again at B2.
  B9 deletes the projection. B10 changes only the data key to `g`.
  B11 changes only the data field to `I.tokens`. B12 deletes the data
  conjunct and `site, ` in the binder. B13 drops `, S` from the binder
  and substitutes `pilot_set` for both remaining occurrences of `S`.
* **W1–W4, W6** select 31790 unchanged. **W5** replaces the earlier
  `row := pilot_open_row(g, a, t, p);` by `row := fol_zero;` padded on the
  right with ASCII spaces to the original width. Keep the assertion.

For each copy run
`"$W/target/debug/application" tests.parsing.subsettrans.terms START`
inside it. Capture stdout and stderr separately. Exit 0 requires empty
stderr and the final `release accepted` line. Exit 1 gives
`Error: "DIAGNOSTIC"` plus LF. Check for the candidate or the collection
diagnostic before assigning a stage.

The combined SHA-256 is
`932b21dda87569e1ae5913b71250b7bae9110e4dd24606c453f177c028aca524`.
Feed each call's ID plus LF, full terms.miz bytes, decimal exit plus LF,
raw stdout and raw stderr, concatenated without other separators. Use
this order, expanding numeric ranges inclusively.

```text
W1 P1–P8 Px Pr P0 W2 L1–L8 Lx Lr L0 W3 B1–B13 Bx Br B0 W4 W5 W6
```

</details>
