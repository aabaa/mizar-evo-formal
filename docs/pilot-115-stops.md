# Where collection stops in the 115 SubsetTrans assertions

**12/19 第2回・R2** · [Formal #60 dispatch](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7858476963) · TR-02/P0 · unsigned investigation

**50 of the 94 stops are at the single-reference check. Another 32 occur
before that check, at the outer formula.** Those two tests account for
82 of the 88 generic diagnostics. There are 69 assertions with multiple
citations. Counting all 69 as list failures would misclassify 19.

The [site table](pilot-115-stops.tsv) joins to the [audited inventory](../tests/parsing/subsettrans/comparison/pilot-115.tsv)
by half-open byte range in terms.miz. Each site was selected separately.
In file order the first failure is **11204..11303**, a collected but
unproved assertion by PilotCoordinates. **11308..11373** passes.
**11378..11584** is the first collection stop. A failure at one site does
not terminate the survey.

| Selected in | Sites | Collected | Release accepted | Rejected at assertion | No candidate |
|---|---:|---:|---:|---:|---:|
| pilot_terms | 112 | 21 | 11 | 10 | 91 |
| pilot_reference_terms | 3 | 0 | 0 | 0 | 3 |
| Total | 115 | **21** | **11** | **10** | **94** |

The 10 assertion refusals return `kernel.theorem.unproved`.
Attribution to the selected assertion uses the [#127 audit's prerequisite checks](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7858242083)
on the same inputs. A candidate or an exit code alone would not locate that
failure. The 94 have no selected proof verdict. Each unreached row has one first stop.
A common restriction can affect many rows.
The counts do not predict proof gains. See [repair priorities](#repair-decisions)
and the [separate #194 comparison](#separate-series-and-limits).

## First stops on #183

Line links refer to [the isolated collector](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4103-L4152).
The table labels match the site table. The first six rows return
`subset.source.unsupported_or_inconsistent`.

| Stop | Sites | First condition and example |
|---|---:|---|
| list | 50 | [4316](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4313-L4319) requires just one child of ReferenceList. At 11378 the eight references plus separators give 15 children. The reader fails [before checking any cited target](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L147-L152). |
| shape | 32 | [4152](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4135-L4152) tries to read a three-child built-in atom on the original expression when the stripped root is neither quantified nor named. At 11963 the outer conjunction fails the kind test. |
| uncited | 2 | [4261–62](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4259-L4269) sends an uncited quantified goal to the write rule, which expects an atom. Both 27993 and 38445 fail there, before searching for the preceding assignment. |
| write | 2 | [4279](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4263-L4283) requires an assignment after skipping assertions. At 18048 and 19644 it finds the ghost declarations of **four** and **kind**, respectively. Neither is a write to six or name. |
| binding | 1 | At 31904, [4215](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4212-L4226) asks for a local binding of the left side of an uncited inequality. The child of TermReference is QualifiedSymbol for `src_object` (31911..31921), with a UserSymbol leaf. [4155](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4153-L4157) requires an [identifier token](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L176-L182). No test of tag distinctness occurs. |
| import | 1 | At 12174, [definition collection](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4416-L4430) reaches pilot_head with staging off. [The mathematical item reader](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L3619-L3630) has no Algorithm arm. |
| type | 4 | `checker.operand-type` at [811](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L803-L813). A non-builtin head in the inspected range has a SrcInput parameter. The isolated profile requires plain sets here. |
| role | 1 | `checker.definition.citation` at [4401](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4386-L4402). The named predicate at 19886 needs an explicit imported theorem. [PilotTokenWordsDef](../tests/parsing/subsettrans/projections.miz#L271) is a functor definition. |
| staging | 1 | `algorithms.unsupported_source_types` at [1147](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L1131-L1148). The quantified goal at 30101 reaches staged pilot_head with a Structure first input and seven parameters. That path requires a single input when a Structure owns the call. |

### Overlap and dependencies

* **Lists.** The 50 comprise 24 universal, three existential, 19 named
  predicate, three equality or inequality and one membership site.
  The last (31953) passes the preceding-write checks before the list
  fails. 31790 uses the single earlier citation at 31476. Its own
  statement has no `by`.
* **Outer formula.** 21 conjunctions, six implications, two disjunctions,
  one equivalence and two negations. At 32346 the stripped root is an
  equivalence, but the actual rejected child is ParenthesizedFormula.
  Four have no citation, nine have one and 19 have several. In those
  19 cases the list check has not run. [Nested reading](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L2495-L2517)
  already handles some connectives within supported goals. The early
  dispatch does not establish a general inability to read those connectives.
* **Type window.** 13460 stops at pilot_nodes (13487..13506), 21853 at
  pilot_layout (21895..21924) and 25574 at pilot_child (25644..25676).
  At **15728**, the selected pilot_unambiguous uses V and two fields, but
  [the local suffix](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4227-L4250) spans 11204..15799.
  The first offending pilot_nodes is at **12626..12645**, inside 12599.
  Selecting 12599 itself stops at its list. The reappearance of that
  expression adds no site to either count. The profile restriction leaves
  the actual typing question open.
* **One declaration, two paths.** At 12174 the window is 11204..12242.
  [Dependency discovery](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4403-L4415)
  includes PilotReadyDef in the earlier 11963 assertion. Its
  [cursor module](../tests/parsing/subsettrans/cursor.miz#L3-L13) imports head.
  At 30101 the window is only 30101..30232. The term
  [pilot_set](../tests/parsing/subsettrans/group.miz#L3-L26) brings in group,
  which imports head. Only the second path [stages Algorithms](https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4931-L4950).
  Both first encounter [pilot_head](../tests/parsing/subsettrans/head.miz#L22-L27).
  Neither reaches the selected proof. The two different guards need separate tests.

## Repair decisions

These are suggested investigations for the processor or the author of a
proof. Counts measure exposure to the **first** guard, with no predicted
increase in acceptance.

1. **Check list support first (50).** Reuse the existing quantified comparison
   for the 27 quantified rows before proposing new work. Test the 23 others
   separately, including the membership that requires a write. Require
   resolution, role and proof checks for every occurrence, including
   duplicates, invalid extra references and damaged producers. The next
   possible steps are the operand, citation and import checks.
2. **Handle the outer formula separately (32).** Start with the nine
   single-citation cases to isolate formula handling. For the 19 multi-citation
   cases both features may matter. Preserve grouping and the complete goal
   through the checked context. Keep four uncited compounds with the two
   uncited quantified cases for proof-context tests. Do not split a
   disjunction into asserted facts or treat an absent proof as a premise.
3. **Narrow the context and validate types (4 + 1 + 1).** Review which
   preceding statements contribute dependencies. Test changed and missing
   prefixes. Preserve visibility, field owner, binder identity, type guards
   and checked prerequisite closure. Separate reading mathematical exports
   from staging executable callees. Recheck both pilot_head paths before
   attempting a broader Algorithm change. The next result may be another
   collection stop, as at 15728.
4. **Review individual proof shapes (2 + 1 + 1).** For the two memberships
   identify the actual initializer or transition. For tag separation supply
   an independent law. For 19886 check a theorem establishing the requested
   consequence. Preserve [pre-state reads and versioned writes](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L259-L269).
   Re-test with a different destination, a reset and the wrong producer.
   Collection would still leave the assertion proof to check.

The three tracked refusals already have candidates. Investigate their
premises separately if the goal is to close a tracked assertion. Expanding
collection coverage alone does not supply those proofs.

## Separate series and limits

[Existing joint comparison](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7857933628),
**not rerun or pooled here**. On Formal `e9c91ba7` ([input table](#inputs-and-authority)), processor
[#194](https://github.com/aabaa/mizar-evo/pull/194) at
`cc91e16f3d1763c7cc6a31c94e0a48940d32efcd`, tree
`1930ccd4c6728783d5913162a040ebbd4e8ee4c1`, had **22 collected,
11 accepted, 11 assertion refusals and 93 unreached**.
The 27 changed first diagnostics were quantified lists. 26 still stopped
during collection. Only [34488..34659](../tests/parsing/subsettrans/terms.miz#L564-L565)
moved from the single-reference stop to an unproved assertion with all five
citations. No pass changed. The 176 historical trials are outside both
115-site counts.

On #183, **one of four** tracked sites passes. Projection (11838), limits (18210)
and binding (32207) reach assertion refusal. Post-write nonzero (31790)
passes. No new local or linked theorem count. The separate local and
linked 388-item checks remain [#125 evidence](https://github.com/aabaa/mizar-evo-formal/pull/125).
[Loop obligations](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L717-L724)
**0/3** and [normal returns](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L613-L618)
**0/2** are carried forward, unmeasured here. Only probes were run.
No strict pilot execution, independent R generation, integrated P ⇒ R
validation, M1c or G3 credit. No change to source definitions, pins,
TCB, axioms, inference rules or acceptance policy.

## Small examples and controls on unmodified #183

[Control inputs and results](pilot-115-controls.tsv) are a **separate
experiment**. Each edit starts again from the same package. These are
small changes to a statement or its context with the imports retained.
They isolate gates without assuming a globally minimal import graph.

| Question | Positive or later-stage control | Negative or blocked control |
|---|---|---|
| Does the list itself matter? | Q1 at 11308, `assert for S being set holds (pilot_exact S) by PilotExactDomain;`, passes by the [universal law](../tests/parsing/subsettrans/singleton.miz#L1258-L1261). N1, its instance on L, also passes. | Q2/N2 duplicate the same citation. Both stop in collection, as does U9 with distinct citations. Qx uses only PilotCoordinates and reaches an unproved candidate. V1/V2 repeat the duplicate test on an inequality. |
| Does the outer operator matter? | N1 is the single atom `(pilot_exact L)`. | B1 conjoins that same atom with itself under one citation. B2 also duplicates the citation. Both stop. Bi/Bo/Bf/Bn give implication, disjunction, parenthesized equivalence and negation under one citation. All stop before proof. |
| Is an absent citation equivalent to a list? | Q1 passes. At 31790 W4 passes uncited after the matching write and earlier proof. | Q0 drops Q1's justification. Like 27993, it stops at intake. W5 changes W4's left side to src_object, W6 to another local, p. Both stop. W10 changes 31904's left side to row and reaches an unproved candidate. |
| Is membership enough? | W1 at 31609 uses the actual destination row and passes. | W2 changes only the subject to p. W3 duplicates the citation. Both stop. W7/W8 reproduce the declaration cases. W9 retains only PilotChosenDef at 31953 and reaches an unproved candidate. |
| Which argument is checked? | T2 uses the field I.nodes as a set and reaches a candidate. | T1 uses `pilot_nodes I, C, S` and stops on type. At 15728 even N1's goal still hits the preceding type restriction (U5). Blanking only 12599 leaves a type stop (P5). Blanking 12599..15728 exposes a citation stop (P6). |
| Is the cited symbol eligible? | N1 passes. At 19886 changing only the citation to PilotWordTransfer yields an unproved candidate (U2). | D2 changes N1's theorem to PilotTokenWordsDef and stops on citation. U7 puts the 15728 goal earlier in the file and exposes the [predicate citation](../tests/parsing/subsettrans/readings.miz#L47) as in P6. |
| Which dependency brings in head? | P1 blanks only `PilotReadyDef,` and the following space in [11963](../tests/parsing/subsettrans/terms.miz#L253-L256). The unchanged 12174 now produces a candidate and is unproved. P2 blanks the entire preceding statement with the same effect. | P3 leaves 11963 and blanks the earlier assertions. The generic stop persists. Even N1 at 12174 stops (U4). |
| Is the Algorithm path distinct? | T4 uses fol_zero in a quantified goal. U1 replaces only pilot_set with fol_zero at 30101. Both reach unproved candidates. | T3 uses pilot_set in T4's position and reproduces the staging stop. U8 and P7 try pilot_in. Their separate reference check already fails on operand type, so they give no staging evidence. |

M2 shortens the first blocked list at 11378 to PilotSplitDef. M1 uses
only PilotUnitTrace at 34488. Both yield a candidate and
`kernel.theorem.unproved`. Neither tests the original citation list.

### Reading and replaying the controls

52 calls cover 51 distinct (input, offset) pairs. Of the 52 calls,
33 stopped in collection and 19 yielded candidates. Five of those
passed release and 14 returned `kernel.theorem.unproved`. U1 and P8
repeat the same edit. Five `same` rows repeat unmodified selections. The other edits are
scratch controls only. In each fresh copy of `$W/integrated`, edit only
`src/tests/parsing/subsettrans/terms.miz` as bytes.

* `same` leaves the input intact. `blank a..b` replaces exactly bytes
  `[a,b)` with spaces, preserving later offsets.
* `old => new` replaces that unique substring within the selected statement,
  including spaces as written. Otherwise replace the full statement by
  `assert ` + edit + `;` with no line break.
* In the copy run `"$W/target/debug/application" tests.parsing.subsettrans.terms START`.
  Compare the raw stdout hash and exit. On exit 0 stderr is empty. On
  exit 1 it is `Error: "RESULT"` plus LF with the indicated result.

`references` is the probe's separate whole-module observation. `stop`
means the selected collection failed. `candidate` means collection
succeeded and the release call failed. The controls have no separate
prerequisite isolation, so the precise failing proof in a changed sequence
is unassigned. `accepted` requires release success.

## Inputs and authority

| Role | Commit | Git tree |
|---|---|---|
| Formal main, #127 launcher | `b5c689324a4c77cf86941ef455764ee7b3d2c538` | `59ca48eb978fe822d4624b5224430a50c1f1c12c` |
| Formal #125 integrated graph | `e9c91ba79614befdf6c6377a54612ccd5848b903` | `66b007b30d77c607e6ec24947b65343a3bed2ec1` |
| Comparison processor [#183](https://github.com/aabaa/mizar-evo/pull/183) | `53d49bb51143d03f3f692177904b2c00d81f3b2e` | `9fcdbb89005f3d79fee5376e82c4e9dc618cc8da` |

The edition 2026 package uses #125's **388-item** parsing.miz.
The 417-item variant is outside this survey.
The [launcher](../tests/parsing/subsettrans/comparison/pilot-115.py) checks the
[signed #125 input](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7850566142).
SHA-256 values for this replay follow.

| Bytes | SHA-256 |
|---|---|
| integrated.files | `7febb48779a34832314bc9a8ca9c877ac878717d3ddfeb4fa2b4557bccffb7f9` |
| formal/source/parsing.miz | `52e3411d5ee5ca74653477a9a099469b2637a6c62a126fdcdf843ff7f8464076` |
| [terms.miz](../tests/parsing/subsettrans/terms.miz) | `5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384` |
| [pilot-115.tsv](../tests/parsing/subsettrans/comparison/pilot-115.tsv) | `12847e85e49f3e86290e9a7895a31a7a4cd69aee1447873489c621e37f4093f1` |

At the unchanged [specification pin](upstream-spec.md), [§20.4.2](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649)
requires the formula at that program point, with optional justification.
[§14.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L15-L41)
includes compound and quantified formulas. [§16.5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L471-L486)
allows reference lists. Neither grammar nor this comparison establishes
citation eligibility, a valid proof, or faithful parsing of the entire file at the pin.

## Reproduction and checks

From a clean checkout of the Formal main commit above, with `UPSTREAM`
set to a local repository containing #183 and offline Cargo dependencies
available. Linux x86_64, Rust 1.99.1, Cargo 1.99.1, Python 3.12.3.
The launcher builds from a Git archive, with two jobs, incremental off,
debug info off and the probe lock derived from Cargo.lock
(probe lock SHA-256 `26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9`).

```sh
P=tests/parsing/subsettrans
bash "$P/test-launcher.sh"
CARGO_PROFILE_DEV_OPT_LEVEL=2 bash "$P/proof-checks.sh" --pilot-115
# Set W to the absolute path printed on the first line.
python3 "$P/comparison/test-pilot-115.py" "$W"
```

All three returned 0. The launcher matched all 115 original spans, statement
and stdout hashes, stderr and statuses against the signed baseline.
The negative checks refused changed exits, streams, swapped reasons
and unexpected releases. The [application probe](../tests/parsing/subsettrans/comparison/application.sh#L13-L80)
reports a separate module reference check. The selected collector
and the release-policy call each run on the linked graph.

### Reconstructing the site table

The new observation is the **first propagated failure** in collection.
An internal attempt which the caller ignores (e.g. an optional earlier
claim) earns no row. `root` follows the collector's removal of outer
parentheses. `by_count` counts labels in the selected text only.
`observed_span` gives the triggering expression, list, name or predecessor
in terms.miz, or the imported declaration by file and line.
`checker_line` is the #183 call or guard. A dash means no collection
failure. All paths are relative to the integrated package or the pinned
repository indicated above.

For localization only, I used another unpacked archive, the same
integrated.files and loader, and an unoptimized probe. I loaded the graph
once, sorted the 115 AssertStatement nodes by range start and called
`check_assertion_instance(&graph, id)` once per node. All 115 collection
outcomes and reasons agreed with the per-process replay. A second pass
focused on 15 sites. Neither trace substitutes for the release run.

<details>
<summary>How to repeat the branch observations without changing the checkout</summary>

Copy the launcher's `probe` and archived `processor` into a fresh scratch
directory D. Use a separate target. For example, in D copy the generated
application.rs up to (excluding) `let at =`, removing unused imports
of check_module_references and mizar_proof. Append the following in the
scratch application.rs.

```rust
    let (source, _) = graph.source(&entry).ok_or("missing entry")?;
    let mut sites = vec![];
    for (id, node) in source.arena().iter() {
        let SourceAnchor::Range(span) = node.origin().anchor() else { continue };
        if span.start >= 31904 && span.end <= 31938 {
            eprintln!("{}..{} {:?}", span.start, span.end, node.kind());
        }
        if node.kind() == &SurfaceNodeKind::AssertStatement {
            sites.push((span.start, id));
        }
    }
    sites.sort_by_key(|x| x.0);
    for (offset, id) in sites {
        eprintln!("BEGIN {offset}");
        match check_assertion_instance(&graph, id) {
            Ok(_) => eprintln!("END collected"),
            Err(e) => eprintln!("END {e}"),
        }
    }
    Ok(())
}
```

Use stderr for logging in the scratch copy of source_sequent.rs.
The following are the relevant probes by **original** line number.
They can be combined in one run. Preserve return values and order.

| Insert immediately before | Values to print |
|---|---|
| 4152 and 4316 | `r.kind(root)`, `r.range(root)` and, at the second point, `r.nodes(list)` length and `r.range(list)` |
| 143 on mismatch, 148 inside map_err | requested kind, actual kind, range and expected versus actual arity, respectively |
| 4324, 811 and 4401 | range, offending reference spelling/range and expected domains, cited law respectively |
| 4413 inside the dependency filter | entry spelling and resolved module |
| 3629 fallback and 4942 | unsupported symbol spelling and kind, staged symbol respectively |
| 1147 | entry spelling, input count and Structure owner |
| On error at 4771 and 4430 | current module path and propagation through definitions, respectively |

```sh
CARGO_PROFILE_DEV_DEBUG=0 CARGO_BUILD_JOBS=2 CARGO_TARGET_DIR="$D/target" \
  cargo build --locked --offline --manifest-path "$D/probe/Cargo.toml" --bin application
(cd "$W/integrated" && "$D/target/debug/application" tests.parsing.subsettrans.terms)
```

The focused offsets were 11378, 11963, 12174, 13460, 15728, 18048,
19644, 19886, 21853, 25574, 27993, 30101, 31904, 31953 and 38445.
The token dump at 31904 was taken separately. The recipe combines those
observations. The first logging build failed the unnecessary-parentheses
lint. Removing the extra logging parentheses allowed the build. An early
per-process trace was stopped in favor of the single-load run.

</details>
