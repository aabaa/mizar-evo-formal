# First matching row in pilot_terms

[Formal #60][owner] asks whether one of the 62 citations from
[Formal #100][base] proves an obligation in the actual Algorithm.
**The verifier still stops before application.** Two standalone proofs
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

The [precondition](terms.miz#L227-L236) identifies L from the provider
or client match. In the [scan](terms.miz#L382-L448), g is the group at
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
arithmetic or unique binding is needed at [the citation](terms.miz#L440).
The post-state equality carries nonemptiness through assignment.
On a miss the saved value `previous` survives. The [join](terms.miz#L446)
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
