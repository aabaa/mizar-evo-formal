# From SRC-01 fields to the table contract

For [#60](https://github.com/aabaa/mizar-evo-formal/issues/60), use the
[original provider and client](README.md#hand-expectations-for-the-coordinate-fixture)
at E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e`.
[O](https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en)
§§13.8.6, 14.4 and 16.2–5 govern set expressions, quantifiers and proofs.
[O §§20.4–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md)
give the contract and invariant obligations. See [the earlier report](../../../README.md#field-projections-and-original-statements)
for the #154 counts and execution limits. See [the #155 update](loops.md)
for the current Algorithms. No production binding or generated FOL
enters these predicates.

## Proof dependencies

The following connections use the mathematical conclusions of separate
source proofs. The probe checks each submitted proof with its definitions.
It does not import earlier theorem receipts. A single proof starting at
`pilot_ready` and the two match predicates remains open.

1. **Read the Structure.** [PilotInputProjection](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/project.miz) takes
   `fol_sequence(I.nodes,n)` from the [input conditions](../../../formal/source/syntax.miz#L548-L578).
   It derives natural length, set membership of the Var keys V and the
   exact dictionary lookup using **I.nodes and I.tokens**. A missing
   spelling cannot silently remove a key from V. PilotLeafRead takes a
   Term/Var node, a read at anchor zero and a Code token at that same
   index. It puts the key in V and supplies the spelling witness. Use
   N = I.nodes and T = I.tokens in the set-valued lemmas.
2. **Construct D.** PilotProviderReadings and PilotClientReadings use
   the [four or six leaves and the two domain guards](README.md#from-the-two-spelling-inventories-to-tables).
   PilotSpellingGraph constructs D as a union of three products.
   Every value is one of the three binder spellings. With distinct
   names and unambiguous leaf reads this proves `pilot_words`, the premise
   of [PilotClassify](spellings.miz) and [PilotThreeVisits](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/walk.miz).
   Reading unambiguity, the listed leaves, the exclusion of extra Vars
   and binder byte inequalities still need derivation from the matches.
   The fixed indices name hand coordinates. The [Algorithm](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/terms.miz)
   reads actual edges.
3. **Recover an arbitrary candidate.** [PilotInputCandidate](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/slots.miz)
   uses `pilot_at_slot(I.tokens,A,U,d,e,a)` with the actual group, leaf
   and type records. The node sequences, in-domain reads and the first
   child force the records and the anchor a, including for an arbitrary
   witness of the existential. PilotSlotWitness recovers **both** token
   indices for arbitrary expanded witnesses. Apply PilotCodeUnique at
   each in-domain token. Equality of the token rows forces equal spans
   and equal byte sequences by two pair projections. Thus a candidate
   has the observed binder and use spellings. [PilotMatchedBytes](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/walk.miz)
   gives the forward direction. This argument still needs the projection
   of `pc_get`, `pc_anchors`, `pilot_child` and `pc_add(d,d)` at the call site.
4. **Exhaust the positions.** PilotGroupLists inverts both actual list
   constructors at arbitrary keys. PilotEvenBounds specializes the six
   successor laws at e. Excluding 1, 3 and 5 leaves just 0 below 2,
   0 and 2 below 4, and 0, 2 and 4 below 6. Thus the provider uses
   (0,0), (0,2), (1,0) and the client uses (0,0), (0,2), (0,4).
   PilotVisitDomain gives the exact domain of `pilot_position` with
   either last coordinate. PilotSeenExactly reduces existence of a
   previous hit to coverage at the unique position at **any** loop
   boundary. It proves cursor equivalence with the hit bit and stored
   value, and agreement for every earlier match. PilotBindingNonempty
   in [complete.miz](complete.miz) supplies the nonzero row condition.
   The arithmetic still has to exclude odd doubles, recover d uniquely,
   realize both increments and establish the actual list and anchor
   lengths. The stored value w must be the binding at that position.
5. **Check the whole table.** Use X, Y, Z from PilotClassify for the three
   matches and N for the remaining keys. Here N denotes the non-Var
   class. For each hit use the corresponding row from
   [PilotInputRows](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/columns.miz). Under the partition, PilotCompleteIff
   proves, for every proposed sequence R, that requiring a hit and
   agreement with **all** hits at each Var, and zero elsewhere, is
   equivalent to `pilot_fits(R,pilot_options(...),n)`. The extra guard
   r ∈ {i,r} holds for every r. Off-domain pairs are impossible by
   PlanGraphLookup. This is the projected form of
   [PilotTermPrefixDef](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/terms.miz#L76-L98). Equivalence with the
   original quantifiers over decoded groups and tokens still depends on
   the preceding links and correct type tags.
6. **Append and return.** [PilotFitsStart](occurrences.miz) proves
   initialization without a naturalness premise. [PilotAppendFits](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/append.miz)
   requires a successor, a sequence of that length, the new row at n
   admitted by A, and exact old-key preservation. Its guarded preservation
   formula gives both directions of the old lookup law in
   [LibAppendDef](../../../formal/foundation/collections.miz#L47-L55).
   It derives `lib_append` and preservation of `pilot_fits` together.
   [PilotAllTables](complete.miz) uses a witness P fitting functional A
   on a nonempty domain and the projected private postcondition.
   It constructs the **entire** family {P}, proves membership iff validity
   for arbitrary T, and excludes a zero return. This supplies the family
   for [PilotCall and PilotBothCalls](tables.miz#L204-L270) on each reached
   branch. It still needs PilotConstruct's witness, tag separation and
   the actual private postcondition. Neither `pc_concat(R,src_seq1(x))`
   nor the two Structure-valued returns have been verified.

[Scan](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/scan.miz) now uses FolSuccessorDef directly. [PilotFitsFamily](occurrences.miz)
and [PilotSequenceExt](unique.miz) use membership equivalence and TG
extensionality directly. This removes the conditional `pilot_ext` clause
left in PilotFitsFamily and the intersection proof of the already
established unconditional result. These edits replace proofs in the
original helper inventory.

## Reproduction

Set UPSTREAM and BASE to absolute paths to Git repositories containing
[processor #154](https://github.com/aabaa/mizar-evo/commit/b67a00b92663999a15f65fb713aa96cdb300ab8e)
and [Base #5](https://github.com/aabaa/mizar-evo-base/commit/20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab).
Use Bash, GNU tools and the cached Cargo dependencies. Run from the Formal root.

```sh
P=tests/parsing/subsettrans
CARGO_PROFILE_DEV_OPT_LEVEL=1 bash -O nocasematch "$P/proof-checks.sh" --fields-154
```

[fields.sh](comparison/fields.sh) builds the 2026 scratch client. The
Foundation examples stop before AppendAndAt. All other entries are complete.
The ten data rows give the expected item counts and SHA-256
of each imported and local transcript. The imported checks use complete
dependencies, the Kernel and the release policy. The local check concatenates
the specified files without imports. Require exit 0 and empty stderr for
each positive. The printed directory retains the sources, locks, streams
and statuses. The 118-item examples sequence includes the cited definitions
and the examples prefix. The complete imported collection lemma file
is present on disk. Its theorem proofs are outside that sequence.

The original targets in [base_graph](../../../formal/foundation/base_graph.miz)
and [zero](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/zero.miz) can be compared from the line after the label up
to, but excluding, `proof` with [collection_lemmas](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/formal/foundation/collection_lemmas.miz)
and [singleton](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/singleton.miz). Only the original statements count.
PilotZeroGraph counts as an original goal.

### Negative controls

Each edit must reach the **same linked item count** and then return 1
with `kernel.theorem.unproved`. This establishes only rejection of the
submitted derivation. The mathematical distinctions below are independent
of that result. Seventeen edits below have counterexamples.
Numbers denote finite ordinals and brackets denote
zero-based sequences. Examples concern the premises of the changed law,
which need not include a whole matched input.

| Changed proposition | Counterexample |
| --- | --- |
| false-some | The empty sequence at 0 returns None. Some(0) has a different first coordinate. |
| swapped | Both pairs (0,1) are equal and the cross coordinates differ. |
| no-top | For n = 0 the only key of [0] is the new key 0. |
| wrong-field | A singleton Var leaf at 0 with anchors [0] and a Code token at 0 with spelling f. Choose node span 0. The first component of the node’s inner pair then differs from the Code tag in the token’s inner pair. |
| missing-provider, missing-client | Give the omitted use (10 or 13) a fourth spelling. Keep all other distinct keys and their reads. The new reading premise repeats 7 or 9. |
| mixed-graph | In PilotInputProjection set B = g. Use a single Var spelling g with f, g and h distinct. The changed dictionary stores f and lacks the required g. This refutes the lookup equivalence. It need not invalidate the weaker pilot_words conclusion alone. |
| wrong-child | Use a group at 1 with first child 0, a Var at 2 and singleton anchor lists [0] sharing token 0. A candidate exists and the first child differs from the group. |
| extra-group | Set i = 1 and q = h. The two-entry list includes that row. |
| odd | Take e = 5 with ordinary successors through 6. |
| missed-last | The provider's last position (1,0) has spelling h. |
| empty-hit | B = f, distinct names, last position (1,0), cursor at (1,0) and w = r = 0. The first hit is covered but the nonzero test fails. |
| no-preservation | Use R = [0], T = [1,0], A = [0,0], n = 1 and x = 0. Comparing R with itself leaves the changed first value unconstrained. |
| no-last | Use R empty, A = [0], T = [1], n = x = 0. |
| wrong-plain | Take a single non-Var, R = [0] and a = 1. The options still require zero. |
| empty-family | At length zero take A, P and r empty. The valid return is zero. |
| phantom | The only key is 0, which witnesses a lookup missing from the edited right side. |

Nine edits change only proof steps and leave the statements intact.
`wrong-enumerator` supplies the nonempty set `fol_one` as an invalid
sequence witness at length zero.
`wrong-shape` uses key 1 for the singleton. `lost-range`, `no-successor`,
`no-agreement`, `no-extrema`, `no-graph`, `no-token` and `lost-identity`
omit facts or definition citations used to derive the cut, successor
instances, extensionality, naturalness, token coordinates or row membership.

### Strict package

Use the same archived processor in a separate comparison, with no Base
dependency in the input package. The following is a reconstruction from
the Formal root using the directory printed above as W. The author used
a separate build of the same probes. For the commands below, start from
the [#97 source tree](https://github.com/aabaa/mizar-evo-formal/tree/82b1a6057670cb3a5f87285f550f2aabad5223db)
used by `--fields-154`. Keep the strict source files intact.

```bash
P=tests/parsing/subsettrans
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
(cd "$W/processor" && CARGO_TARGET_DIR="$W/target" cargo build --locked --offline -p mizar-driver --bin cargo-mizar)
mkdir -p "$W/tracer/src"
sed '/^\[dependencies\]/,$d' "$W/unit/Cargo.toml" > "$W/tracer/Cargo.toml"
cp --parents "$P"/{head,group,words,cursor,restricted,whole,rows,terms,reference,check}.miz "$W/tracer/src/"
(cd formal && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/{syntax,parsing}.miz "$W/tracer/src/")
cd "$W/tracer"
touch src/lib.rs
cargo generate-lockfile --offline
export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/tracer-target"
for entry in whole terms reference check; do
  rc=0
  refs tests.parsing.subsettrans."$entry" > "$W/$entry.out" 2> "$W/$entry.err" || rc=$?
  echo "$rc" > "$W/$entry.status"
done
for command in check build; do
  rc=0
  cargo mizar "$command" --offline --locked > "$W/tracer-$command.out" 2> "$W/tracer-$command.err" || rc=$?
  echo "$rc" > "$W/tracer-$command.status"
done
```

On #154, `whole` resolves 504 references and exits 0. The other three
entries exit 1 with `references: checker.unsupported-application`. The
ordinary commands both exit 1 with
`cargo mizar: formal: tests.parsing.subsettrans.rows: name.unresolved: Rows`.
Reference resolution, the source checks above and executable verification
are distinct stages. The unresolved local label blocks this package before
execution. The original Algorithms and the input and environment
authentication obligations remain open.
