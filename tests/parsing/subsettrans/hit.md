# First matching row in pilot_terms

## First accepted application

**1/62 on [processor Draft #160][candidate].** The release proof API
accepted the [pre-write assertion at line 440](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L427-L442)
of the actual private Algorithm. It used the imported
[PilotOpenRowNonzero](tables.miz#L64-L91) on the current bindings.
[Full output](comparison/application-160.txt) · [Comparison probe](comparison/application.sh) ·
[Previous stop on #158](#the-two-citations-in-pilot_terms).

```mizar
assert pilot_open_row(g, a, t, p) <> fol_zero by PilotOpenRowNonzero;
```

The 29 strict sources still match the [#101 merge][merge] after
[#102](https://github.com/aabaa/mizar-evo-formal/commit/679a5281410df118d25fdc6bf7abb80722f3d1a0).
The recipe starts with #100 and takes terms.miz from #101. The
[nine- and ten-file ordinary packages](offsets.md#what-moved) stay separate.
The [input recipe](comparison/hit-inputs.sh) checks the listing digest
`6cf24892c7f4a1d3f0a101c4c4287c0d7b73e620ada9c6ac8f3031feca485b3b`.
The probe compares every source with the #103 merge and selects
the unique AssertStatement starting at byte 25515 of the terms entry.
Its range ends at 25584, exclusive. It preserves the imports, private
body, branches, loops and both contracts. No extracted theorem, edited
Algorithm or reconstructed program state is submitted in its place.

**Why this closes the assertion.** At [this point](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L388-L441)
g is the matched group, a the current anchor, t the first type child
and p the serial after its conditional update. The [constructor](rows.miz#L6-L11)
contains a member at key zero for *all* four set values. The proof
therefore needs neither the spelling test nor an assignment or loop
fact. This suffices in every reaching state under [O §20.4.2][assert].
The following line assigns the row. Establishing its value afterwards
requires a separate [state transition][context].

The [checker][site-check] resolves the actual arguments, functors and
single citation. Its candidate is
`Not(Eq(App(190, [Var(0), Var(1), Var(2), Var(3)]), App(0, [])))`.
The bindings are g, a, t and p in that order. The linked table sequence
identifies 190 as pilot_open_row and 0 as fol_zero. The original theorem
is slot 201 of 214 at tables.miz bytes [2757,3902).
The [Proof API][release] checks freshness and reconstructs the obligation.
The [Kernel][replay] checks the producer sequence before [matching the
whole goal][instance] against the universal theorem. In the indexed
linked output, `steps 201` cites [SrcSeq3Def](../../../formal/source/syntax.miz#L275-L279)
at 157, PilotOpenRowDef at 190 and [FolZeroDef](../../../formal/fol/syntax.miz#L8-L10)
at 0. The intermediate implication uses the local Entry and Same facts.
The release policy checks the basis. Only after the API returns `Ok(())` does the probe print
`release accepted`. This is an individual proof under that processor's
guarded TG basis. The additional obligation is separate from ordinary
control-flow VC generation. No proof artifact is issued or reused.

| Stage after #102 | Evidence for the strict application on #160 |
| --- | --- |
| 1. Source proofs | [#102](offsets.md) brings the cumulative count to 116 helpers and all 18 originals in place. No increment here. On #160 local and linked tables each check 214 items. AtWrite checks 215 with item 214 citing 201. These checks overlap. |
| 2. Entry references | 62 distinct helpers in 115 citation occurrences. All four entries pass with imports loaded (whole 504, terms 1038, reference 377, check 118). This does not certify every dependency body. |
| 3. Actual application | [1/62](comparison/application-160.txt#L1-L6) at the pre-write site. Selected typing of terms still stops. #158 stays at 0/62. |
| 4. Loops and normal returns | 0/3 loops and 0/2 contracts. The write and subsequent assertion remain open. |
| 5. Strict execution and independent R | 0 executions and 0 R. Admission of pc_add and the strict build remain blocked. |
| 6. Integrated P ⇒ R | 0 decisions. Complete P adaptation, coverage, alignment and the authenticated same-input join remain open. |

**Ten contrasts.** The [earlier citation](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L375-L376), the
[post-assignment assertion](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L442), the #100 compound assertion
and the same true assertion without its citation stop at
`subset.source.unsupported_or_inconsistent`. The single-citation
profile cannot check them. NoSuchRow fails name resolution.
Marking the theorem open still resolves 1038 references and fails at
`checker.definition.citation`.

Three candidates reach `kernel.theorem.unproved`. Reversing the
conclusion makes it false. Substituting PilotSlotTotal (slot 198)
preserves the true goal but cites a different law. The same-length
FolPairDef edit [below](#the-two-citations-in-pilot_terms) keeps the
candidate unchanged but breaks its producer proof. Making that edit
*after* loading the graph instead gives `proof.registration.stale`.

### Argument controls after #102

The [separate transcript](comparison/arguments-160.txt) uses scratch copies
at the same assertion offset. Omitting p fails with `checker.arity`.
Passing [I of type SrcInput](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L227-L230) for p fails with
`checker.operand-type`. Neither produces a candidate.

Any permutation of four set values still makes the row nonempty.
The source comparison fixes the actual order. To test [simultaneous
substitution][specialize], the probe appends a proved specialization
RepeatedGroup to the scratch tables module. It requires the first and
fourth arguments to be the same. With this citation, (g,a,t,g) passes
and the candidate repeats Var(0). Changing only the fourth argument to p
produces Var(3) and `kernel.theorem.unproved`. Both calls resolve 1038
references and select the same theorem at 214 of 215. No equality of
p and g is available. Neither scratch call earns application credit.

### Reproducing the accepted site

Use a processor checkout containing `5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97`
(tree `c349f02460d2da7f728541f986c25c73b9a99527`), Formal history
through the [#103 merge](https://github.com/aabaa/mizar-evo-formal/commit/7bc6eb3b5851f590fccdcd10a5752328885b4116), Rust and Cargo 1.99.1 and cached dependencies.
This comparison leaves [O][spec] and E unchanged.

```bash
export UPSTREAM=/path/to/mizar-evo LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash tests/parsing/subsettrans/proof-checks.sh --pilot-assertion-160
```

The author ran the stages separately. Of the original 21 probes, eight exited 0 and
13 exited 1 as expected. The first three replay the unary set controls.
Both assertions still stop at selected typing and the assertion-free
identity passes. The transcript records the eleven site calls in order,
each header followed by stdout then stderr. The script compares these
bytes and retains each stream and status in scratch. After #102 the
focused regression checked the unchanged site and linked producer
against those outputs and added the four argument controls (one exit 0,
three expected exits 1). The command above includes both sets. The mathematical
and reference probes use the same loader and local fixture snapshot.
This comparison provides no independent build authentication or audit.
Neither #160 nor this result changes the pin, M1c or G3 criteria.

[candidate]: https://github.com/aabaa/mizar-evo/pull/160
[site-check]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-checker/src/source_sequent.rs#L3824-L3929
[release]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-proof/src/status.rs#L87-L139
[replay]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-kernel/src/checker.rs#L5332-L5356
[instance]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-kernel/src/checker.rs#L5704-L5721
[specialize]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-kernel/src/checker.rs#L6280-L6312

## Historical comparison on processor #158

[Formal #60][owner] asks whether one of the 62 citations from
[Formal #100][base] proves an obligation in the actual Algorithm.
**This revision stopped before application.** Two standalone proofs
pass for the same constructor, one on a provider example and one for
the two continuing branches. The smallest Algorithm that hits the
selected typing stop needs only one argument and a reflexive assertion.

This comparison uses [processor #158][processor], the same [strict pair][pair]
at E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e` and the unchanged
[O pin][spec] `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See O
[§16.5][proof] and [§§20.1.4, 20.2.1, 20.4.2–3][algorithm] for citations,
assignment, branching and assertion obligations.

| Stage | Result at [#101][merge101] |
| --- | --- |
| 1. Source proofs | Cumulative 112 pilot helpers and 18 original statements, 14 in place and [four separate](loops.md#moving-the-four-proofs). No new closure or pilot helper. The small test theorems below stay in comparison packages. |
| 2. References | 62 distinct helpers in Algorithm `by` lists. All four entry modules pass reference checks against their loaded import graphs. This does not independently check every transitive dependency body. |
| 3. Application in an Algorithm | 0/62 verified. All four selected entries stop at `algorithms.unsupported_source_types`. |
| 4. Loops and contracts | 0/3 loops and 0/2 normal-return contracts in terms.miz. No verification condition for the actual scan discharged. |
| 5. Strict execution and independent R | 0 executions, 0 R. The isolated executable below transfers an argument. The strict build, admitted operations, authenticated inputs and lossless transport remain open. |
| 6. P ⇒ R | 0 decisions. Complete P adaptation, independent R, coverage, alignment and a checked same-input join remain open. |

## Obligation and negative controls

The [precondition](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L227-L236) identifies L from the provider
or client match. In the [scan](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L382-L448), g is the group at
i in L, A its anchors and a the binder at j in A. The token at a gives
spelling. On equality with the use name, the duplicate guard returns
early for a nonzero row. The continuing path reads child t at 0 and
selects serial p, initially s and overwritten with o on an object tag.

```mizar
assert pilot_open_row(g, a, t, p) <> fol_zero by PilotOpenRowNonzero;
row := pilot_open_row(g, a, t, p);
assert row <> fol_zero;
```

[Theorem](tables.miz#L64-L91) and [constructor](rows.miz#L6-L11)
require only set arguments. The outer triple contains the pair at key
zero even when a is zero. Thus no premise about tag separation, cursor
arithmetic or unique binding is needed at [the citation](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L440).
The post-state equality carries nonemptiness through assignment.
On a miss the saved value `previous` survives. The [join](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L446)
asserts `row <> fol_zero iff spelling = name or previous <> fol_zero`.
This change preserves the executable statements, eight invariants and
both contracts. Correct binding, exclusion of early returns, unique
position, progression and the full scan invariant still need proofs.

[The standalone tests](comparison/hit.miz) append two theorems to a copy
of tables.miz. Both the import-free concatenation and the linked module
pass with 216 items. In the latter, item 214 (ProviderX) cites 201
(PilotOpenRowNonzero). The proof steps of 215 (FirstHit) cite 201 in the
inner claim. Its top-level list is empty.

* Provider X at node 8 has use anchor 41 and binder anchor 4. The
  [hand allocation][pair] and [serial choice](reference.miz#L173) give
  (g,a,t,p) = (1,4,0,1). This example instantiates the theorem directly.
* FirstHit takes the two normal path conditions as hypotheses. A hit
  continues with previous = 0 by guard fall-through and the new row
  by assignment. A miss preserves previous. The proof allows any p.
  Deriving these paths inside the Algorithm remains the verifier's job.

Five linked edits collect 216 items then fail with `kernel.theorem.unproved`.
Removing the citation from FirstHit leaves a true claim with insufficient
evidence. The other four claims are false. The concrete row contains a
member. A stale hit can retain zero. Removing the duplicate guard allows
a hit with previous = 1, contradicting the second conjunct. A miss that
resets the row loses previous = 1. Neither the proofs nor their mutations
use open declarations.

Putting the unchanged tests in a separate client importing syntax, rows
and tables stops before collection at `checker.definition.citation`.
At #158 the [import filter][filter] skips theorem aliases and the
[module reader][mask] hides roots without an alias. Thus the [label
lookup][lookup] can already fail before the [cross-module theorem
guard][citation]. Both return the same diagnostic. The diagnostic alone
does not locate the failing branch. See [processor #30][handoff] and the
[Structure unfolding cases][fields]. This example needs no Structure.

## Minimum Algorithm input

[The selected probe](comparison/selected.sh) runs `check_module_references`
then `check_module_set_algorithm` on each entry. The following counts
are loaded import summaries and entry reference occurrences, respectively.

| Entry | Imports | References |
| --- | ---: | ---: |
| whole | 12 | 504 |
| terms | 26 | 1038 |
| reference | 27 | 377 |
| check | 28 | 118 |

Reversing the assertion to equality in terms.miz retains 1038 references
and the same typing stop. Substituting NoSuchRow fails earlier at
`name.unresolved: NoSuchRow`. Neither result says the assertion was proved.

[The reduction](comparison/anchor.sh) preserves the obligation first.
The four-argument input uses the exact assertion and resolves three
references. Dropping the contract and caller and identifying all four
variables gives this selected entry with seven imports and four references.

```mizar
import formal.fol.syntax, formal.tests.parsing.subsettrans.rows, formal.tests.parsing.subsettrans.tables;
definition
  let x be set;
  algorithm write(x) -> set
  do
    assert pilot_open_row(x, x, x, x) <> fol_zero by PilotOpenRowNonzero;
    return pilot_open_row(x, x, x, x);
  end;
end;
```

With or without the citation, selected typing stops as above. Erasing
the assertion gives `typed 10 2`. To isolate the statement form, remove
all imports, the constructor and the citation as well.

```mizar
definition let x be set; algorithm keep(x) -> set do assert x = x; return x; end; end;
```

Both `x = x` and `x <> x` give zero references and the same typing stop.
Erasing the assertion gives `typed 6 1`. The [statement filter][statements]
omits assertions. The [entry shape filter][shape] also limits the number
and kinds of blocks. The full file can stop before the statement filter.
Selected typing alone establishes no proof or execution.

## Ordinary and strict staging

Each cell below covers `cargo mizar check`, `verify` and `build`, each
with `--locked --offline`. All nine exit 1 with empty stdout. First
diagnostics match the [#98 observation][prior]. The digest covers
the C-locale sorted SHA-256 listing of all package files including the
103-byte Cargo.toml, lock and empty src/lib.rs. The inputs remained
unchanged through the three commands. No Base dependency is present.

| Input | First diagnostic after `cargo mizar: formal:` | Listing SHA-256 |
| --- | --- | --- |
| Ordinary #100 and #101, 9 .miz | `foundation.collection_lemmas: subset.source.unsupported_or_inconsistent` | `f84bc8f9ec430cccfc32a55a90a5bb4d089fc98735bccf7d538ecd040a6ac304` |
| Strict #100, 29 .miz | `source.parsing: kernel.definition.existence` | `f40327ae781b9b71de9590e21d2650ed0f1dd1613d0baaba547e72cbc0361c1d` |
| Strict #101, changed only in terms.miz | `source.parsing: kernel.definition.existence` | `6cf24892c7f4a1d3f0a101c4c4287c0d7b73e620ada9c6ac8f3031feca485b3b` |

**Ordinary.** The prefix before PlanPairInjective checks with 100 items.
Including the first open claim reproduces the source stop. Closing its
unchanged statement with only FolPairDef collects 101 items then fails
with `kernel.theorem.unproved`. At #101 the four proofs were still
[separate](loops.md#moving-the-four-proofs). The [ten-file replay](offsets.md)
checks them in place and has a different first open claim. Neither
comparison adopts Base.

**Strict.** The [first 12 lines](../../../formal/source/parsing.miz#L1-L12)
alone reach 191 items and fail on PcAddDef. Replacing addition with
`it = a` in the natural branch gives the same result. The [construction
check][kernel] has a limited set of accepted shapes. The existence
diagnostic persists even for the simple piecewise function.

[Four test theorems](comparison/addition.miz) check as relations in a copy
of append.miz (266 linked items). Both simple branches have unique
witnesses. For the actual relation the nonnatural fallback uniquely gives
zero. For natural a and b = 0, [PilotTraceZero](append.miz#L651-L677) gives
a witness a given successor 0→1 and the singleton sequence fact. Removing
that citation loses evidence. Returning a on the fallback (a = 1 and
b = {1}) or returning zero at 1 + 0 makes a false claim. All three edits
fail with `kernel.theorem.unproved`.

For general natural inputs [LibNatAddDef](../../../formal/foundation/integers.miz#L6-L15)
requires a sequence D of length successor(b), starting at a and taking
one successor step for every i in b. Use D(b) as the natural result.
Construct the singleton, extend the exact domain one slot at a time,
preserve earlier values and prove successor closure, totality and agreement
of all traces by induction. Functional admission is still open. Neither
PlanNaturalAddition nor pc_add is used in the test proofs.

## Isolated execution

Ordinary check of the four-argument input stops at
`hit: algorithms.unsupported_source_types` with the citation, its reversed
goal or the uncited assertion. Returning the constructor without assertion
or callee contract also stops there. Keeping only the contract
`ensures result = a` and returning p yields `unsupported linked verification`.

Returning a without the assertion passes ordinary check, verify and build.
[The host](comparison/anchor.rs) calls the generated Algorithm and its
relay on (1,4,0,1), (1,7,0,1) and the transport control (1,0,2,3).
Both calls preserve the binder value and the relay shares its allocation.
Changing the imported theorem to equality then fails ordinary check in
tables with `kernel.theorem.unproved`. This run constructs no row and
consumes no syntax input. Independent R still requires the entire strict
pipeline and the [pending sequent](README.md#one-pending-sequent).

## Reproduction and record exception

Use a Formal checkout containing #100 and the #101 merge, a processor checkout containing
#158, Bash, GNU tools, Rust and Cargo 1.99.1 with offline dependencies.

```bash
export UPSTREAM=/path/to/mizar-evo LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash -O nocasematch tests/parsing/subsettrans/proof-checks.sh --hit-158
```

The processor and probes use the optimized dev profile above. The test
packages use the default dev profile. The [input recipe](comparison/hit-inputs.sh)
restores the nine-file ordinary package, collection cuts and strict
baseline from [#100][base]. The second strict input takes terms.miz
from [#101][merge101], which also supplies the comparison controls.
The recipe checks the bytes against #100 and all three listing hashes above.
The [probe](comparison/hit.sh) saves streams and statuses under the
printed scratch path. Some intermediate files are overwritten, including
the unary assertions. Reconstruct these from the committed
[edits](comparison/anchor.sh) and the original inputs.
The author ran the stages separately on a fresh
processor build and compared the assembled inputs and expectations with
the retained evidence. Of 50 cases, 12 succeeded and 38 stopped at their
expected diagnostics. The selected check entry and the later strict CLI
check originally shared a log name. The former's exit, counts and diagnostic
survive in the combined log (exit 1, `loaded tests.parsing.subsettrans.check 28`,
`references 118`, `Error: "algorithms.unsupported_source_types"`). The recipe
now uses separate names. No suite
was rerun for this record defect. These paths share the frontend, checker
and Kernel, so common errors can escape detection.

[owner]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7805469734
[merge101]: https://github.com/aabaa/mizar-evo-formal/commit/1a3d1ea6e1b4de7579fa62bf04a8de0cc80dc9c0
[base]: https://github.com/aabaa/mizar-evo-formal/commit/57ead5d2d1e9c0a4fbda84a817226716aeb96534
[pair]: README.md#hand-expectations-for-the-coordinate-fixture
[processor]: https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567
[spec]: https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[handoff]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7805462299
[fields]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7805309445
[prior]: https://github.com/aabaa/mizar-evo/pull/158#issuecomment-7801987597
[filter]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3815-L3821
[mask]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3873-L3885
[lookup]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3111-L3124
[citation]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3136-L3138
[shape]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L938-L976
[statements]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L1395-L1416
[kernel]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6146-L6161

## The two citations in pilot_terms

**0/62 applications on #158.** In this [#60 follow-up][follow] the unchanged
[#101 merge][merge] supplies all 29 strict sources. Comparison processor
[#158][processor] resolves two references to the same theorem. Neither
selected nor staged typing reaches an assertion VC. The [handoff to
processor #30][next] requires the verifier to close the second occurrence
in the actual Algorithm. The [assertion rule][assert] requires its
pre-state context and admits the fact only after proof. See also the
[branch and assignment rules][context] and [evidence requirement][by].

| Source in the strict package | Half-open byte range | Role |
| --- | --- | --- |
| [tables.miz](tables.miz#L64-L91) | [2757,3902) | Declaration of PilotOpenRowNonzero |
| [terms.miz](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L375-L376) | [21262,21281) | One of five citations for an existential target |
| [terms.miz](https://github.com/aabaa/mizar-evo-formal/blob/7bc6eb3b5851f590fccdcd10a5752328885b4116/tests/parsing/subsettrans/terms.miz#L427-L442) | [25564,25583) | Sole citation in the assertion [25515,25584), before the write |

The [probe](comparison/openrow.sh) reads both original declaration
ranges through the processor's resolver. It checks all strict files
against the #103 merge. The [inputs above](#obligation-and-negative-controls)
give the substitution. At the write, g, a and t are the current group,
anchor and type child. The mutable p has the value after the tag test.
The theorem holds for either choice of p. It requires only the four set
guards. No equality about the new value of row is available yet.

| Edit to the actual graph | Entry references | Result |
| --- | ---: | --- |
| None | 1038 | Both sites resolve. Selected and staged typing stop. The separate local type check also stops. |
| Drop only the second citation | 1037 | The first still resolves. Same typing stops. The statement remains true. |
| Cite NoSuchRow there | — | `name.unresolved: NoSuchRow` before typing |
| Assert equality to zero | 1038 | Second citation moves left one byte. Same typing stops. The outer triple contains a member. |
| In the proof of the helper change the last FolZeroDef to FolPairDef | 1038 | Both ranges and the typing stops are identical. A separate producer check rejects the proof. |

All typing stops here are `algorithms.unsupported_source_types`. No edit
that stops before VC generation tests proof rejection in the Algorithm.
The last edit preserves the name, statement and even the byte offsets.
It changes the tables.miz SHA-256 from
`3144d12abdf7d38d312a8982ece9e749645ab70e45710fccaf136baa5eef8b3d` to
`daf6d02224f8b5774e3b1d862e5f1ec0ec2aa71451f559ad075491edf68eb378`.
Any use needs the checked producer and dependencies for the same inputs.

**Mathematical controls.** With imports, the unmodified producer checks
214 items under the release policy. The changed proof fails at
`kernel.theorem.unproved` after collecting 214. In a copy of the producer,
the direct universal restatement AtWrite checks at index 214 citing
[201](tables.miz#L64-L91). Removing its citation or reversing its goal
collects 215 items then fails in the Kernel. Only the reversal is false.
Moving AtWrite alone to an importing client resolves three references
then stops at [citation lookup or admission](#obligation-and-negative-controls).
These comparisons add no pilot helpers.

**What reaches VC generation.** For the unary set example above, selected
typing and single-file `cargo mizar verify --offline --locked` both stop
on either assertion and succeed without it. The separate
[local checker][local] also stops for both and for `not x = x`.
Changing the domain and return type to object in that local check gives
the following results. The two negative spellings have [the same
meaning at O][inequality]. The [local profile][equal] accepts explicit
negation of equality but requires the equality token.

| Object assertion | Local typing and VC generation | Bounded failure observation |
| --- | --- | --- |
| `x = x` | One open AlgorithmAssertion, goal 0 compares parameter 0 with itself | None |
| `x <> x` | Typing stops | Not reached |
| `not x = x` | One open AlgorithmAssertion, goal 1 negates equality 0 | VC 0 flagged |

Both open VCs have the sole premise CheckerFact 0 (Core formula 0).
The [failure observer][failure] replays the generated result. Absence of
a detected failure gives no proof. The package CLI does not use this
observation to accept an assertion.

**Four parameters.** With the [anchor](comparison/anchor.sh) and its
contract unchanged, selected typing stops even with the assertion
removed. [Staged typing][staged] returns one block for the public
assertion-free control. Restoring the assertion (cited, uncited or
reversed) or marking the assertion-free Algorithm private stops it.
The [parameter and visibility limits][parameters] and [statement
filter][statements] are separate obstacles. None of these reductions
is a substitute for the private nested scan.

### Focused reproduction

Use the same dependencies as [above](#reproduction-and-record-exception).
The new command runs only the focused comparisons.

```bash
export UPSTREAM=/path/to/mizar-evo LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash tests/parsing/subsettrans/proof-checks.sh --pilot-openrow-158
```

The author ran the stages separately with Rust/Cargo 1.99.1. The
27 probe transcripts matched the recorded stream and status expectations
(6 exits 0, 21 exits 1). The three set CLI checks above returned 1, 1
and 0 for equality, inequality and no assertion. The launcher rebuilds
in scratch from the processor lock, logs each verdict and reconstructs
the temporary edits. No full replay of #101 or #102. The probes share
the processor frontend and the fixture snapshot in imports.rs. They
cannot independently authenticate a build or prove source fidelity.
Loop and return checks, strict execution, independent R and P ⇒ R
remain at zero. M1c and G3 remain open.

[follow]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7806597565
[merge]: https://github.com/aabaa/mizar-evo-formal/commit/1a3d1ea6e1b4de7579fa62bf04a8de0cc80dc9c0
[next]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7806590680
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[context]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1707-L1722
[by]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L501-L517
[inequality]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L441-L445
[local]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/type_checker.rs#L1859-L1869
[equal]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/type_checker.rs#L2473-L2500
[failure]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-vc/src/discharge.rs#L22-L167
[staged]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L982-L1023
[parameters]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L1074-L1117
