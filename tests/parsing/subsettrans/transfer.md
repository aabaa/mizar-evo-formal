# Conditional proof steps in pilot_terms

[Issue #60][request] · [#103 baseline][baseline] · [release transcript](comparison/transfer-160.txt)

**Five of 66 cited helpers now have an accepted application on comparison
processor [#160][processor].** Four are new equalities in the real private
Algorithm. They isolate the mathematical step from a premise to its
conclusion. **None of the four original state-dependent or quantified
assertions has passed.** The [last two tests](comparison/transfer-160.txt#L260-L272)
show why that distinction matters.

## What the equality proves

For a proposed value v, form the set containing v exactly when the
premises hold. Filter that set by the required conclusion. Equality of the
two sets proves that every supported candidate survives. When the premises
fail both sets can be empty. A proof using the equality therefore needs
a **membership** proof as well. The three mathematical proofs below
exhibit the relevant members under explicit hypotheses. The corresponding
membership assertions in the Algorithm are still open.

The eight new set functors use bounded separation and extensionality.
Their descriptions bound x by equality to a given set or by membership in
an already constructed set. This supplies the existence and uniqueness
required by [O §10.3.2][means] and [§10.6][conditions]. Three predicates
specify payload agreement, universal agreement and the serial choice. These are mathematical
definitions in Mizar-evo. The only changes to [the Algorithm](terms.miz)
are six [ghost constants][ghost] and assertions. Runtime statements,
contracts and all earlier assertions are preserved.

### Scale and the exit index

[At the cut](terms.miz#L328-L337) the ghost constant four names pc_four.
The values five and six come from two pc_add terms.
[PilotScaledDef](scan.miz#L1083-L1095) keeps six under [all six successor conditions](scan.miz#L210-L216).
PilotLimitedDef additionally requires pilot_limits(four, six).
[PilotCutTransfer](scan.miz#L1097-L1113) specializes [PilotCuts](scan.miz#L287-L298)
at all three values. Its existential gives n = six together with the
limits at n. Equality elimination gives the limits at six, with no choice
of a different endpoint. [PilotScaledLimits](scan.miz#L1116-L1135)
then takes six as the member and recovers the predicate. The Algorithm
still owes the actual successors, including the results of pc_add.

### Nested token read

The [original quantified assertion](terms.miz#L243-L254) remains intact.
[At the read](terms.miz#L355-L364) the actual name is the right projection
of the right projection of the token. The ghost values name the token,
its left and right fields and the left field of that same tail.
[PilotSplitWordsDef](projections.miz#L246-L274) requires **both** splits
with a common intermediate r. PilotTokenWordsDef keeps only words agreeing
with every decomposition satisfying the two coordinate conditions.
[PilotWordTransfer](projections.miz#L276-L329) uses [PilotProject](projections.miz#L40-L75)
to identify the outer span, then [PilotTokenProjection](projections.miz#L83-L133)
on the nested pairs. It projects `word = B` from the three conjuncts.
The inner s is the token span, independent of the Algorithm parameter s
for a predicate serial. [PilotReadPayload](projections.miz#L332-L365)
keeps word and specializes the quantified result at s, k, B.

The API sees five current set bindings. The nested terms and quantifiers
are checked in the producer proof. Establishing the two actual splits,
the coordinate laws and the token decomposition, or specializing a
quantifier directly inside the Algorithm, remains open.

### Assignment and tag selection

[At the write](terms.miz#L438-L461) the [old theorem](tables.miz#L64-L91)
still applies for **any** p. [PilotWriteTransfer](tables.miz#L272-L299)
transports its nonzero conclusion to a candidate r using
`r = pilot_open_row(g, a, t, p)`. The right side reads no row. The previous
value is deliberately absent. Under [O §20.13.3][state], retain the other
bindings, discard the old row fact and introduce the new equality.

[PilotBindingTransfer](tables.miz#L301-L342) compares two descriptions
of r in both directions. PilotSerialDef requires distinct tags, one of
the two allowed tags, and the normal join of p initialized to s and
overwritten by o on the object branch. Under these guards
[PilotBindingDef](rows.miz#L13-L18) is equivalent to the write equation.
This proof uses that definition directly. It neither specializes
[PilotSelectedRow](tables.miz#L39-L60) nor establishes the tag from
[PilotGroupTag](leaves.miz#L68-L73).
[PilotWrittenBinding](tables.miz#L346-L371) exhibits r in both input
sets from the serial and write hypotheses. It uses one equality for
nonemptiness and the other for binding. The actual branch join and assignment
are still program obligations.

## From source to acceptance

[O §20.4.2][assert] requires the assertion to hold at the selected point.
A theorem valid for every valuation suffices there. [O §16][by] requires
checked evidence. The [#103 probe](comparison/application.sh) selects one
complete AssertStatement by its starting byte. [Collection][collect]
resolves the single imported theorem and both functors, checks the
arguments and reuses the same variable for a repeated binding.
The [release API][policy] reconstructs the candidate with freshness
checks. The [Kernel][replay] checks the entire producer sequence, including
later items, then [matches the unsimplified goal][instance]. Only successful
return under the release policy prints `release accepted`. The fixture
snapshot and guarded TG basis remain shared assumptions. No reusable proof
artifact is issued.

Byte ranges are half-open. Slots start at zero within each linked sequence.
The last column identifies the two functors, followed by key proof
dependencies. The candidate variable order is the left argument order,
repeated on the right for each equality.

| Assertion in terms.miz | Producer and theorem bytes | Slot / items | Linked dependencies |
| --- | --- | --- | --- |
| [451](comparison/transfer-160.txt#L1-L6) [26256,26325) | tables [2757,3902) | 201 / 222 | 190 ≠ 0, via SrcSeq3Def 157, PilotOpenRowDef 190 and FolZeroDef 0 |
| [336](comparison/transfer-160.txt#L7-L12) [18294,18384) | scan [34638,35178) | 92 / 94 | 90 = 91 via PilotCuts 76 |
| [362–363](comparison/transfer-160.txt#L13-L19) [19918,20056) | projections [10546,12817) | 204 / 206 | 200 = 203 via 159, 196, 197, 198, 201, 202 |
| [454](comparison/transfer-160.txt#L20-L25) [26466,26555) | tables [10752,11228) | 216 / 222 | 214 = 215 via PilotOpenRowNonzero 201 |
| [458–459](comparison/transfer-160.txt#L26-L32) [26773,26908) | tables [12097,12827) | 220 / 222 | 218 = 219 via PilotSerialDef 217, PilotBindingDef 191 and PilotWritesDef 214 |

The separate indexed checks retain the complete `steps` records, including
local facts and witnesses. In scan, 93 cites 92. In projections, 205
cites 204. In tables, 221 cites 216 and 220. Replaying later items in
the same module does not make them premises of earlier proofs.

## Refusals and limits

* [Thirteen original and supporting sites](comparison/transfer-160.txt#L33-L105)
  stop during collection. Nine report `subset.source.unsupported_or_inconsistent`,
  including the original projection, limits, post-write nonzero and binding.
  Three membership checks report `checker.operand-type` under the [set-only
  restriction][set]. The consistency assertion cites a definition and
  reports `checker.definition.citation`. None reaches Kernel rejection.
* [Four controls per new equality](comparison/transfer-160.txt#L106-L201)
  all exit 1. Removing the citation stops at unsupported intake. Replacing
  the producer by an open theorem fails citation admission with the entry
  references intact. Reversing equality to inequality and changing only
  the right arguments both reach `kernel.theorem.unproved`.
  For the latter, use four in place of six, kind for name, previous for
  row or exchange o and s. The two sides must use one simultaneous
  substitution. A consistent renaming on both sides could still be valid.
* [Five broken proofs](comparison/transfer-160.txt#L202-L233) leave the
  application candidate unchanged. Remove the cited PilotCuts,
  PilotTokenProjection, PilotOpenRowNonzero or PilotBindingDef at its
  proof step, or repeat #103's same-length edit to the nonzero proof.
  Each fails in the Kernel.
* [Four mathematical controls](comparison/transfer-160.txt#L234-L259)
  change only the final consumer of the corresponding module.
  Dropping scale allows four = six, contradicting the required membership
  and nonmembership. Without the inner split, take a token with distinct
  kind and bytes and choose its kind as the arbitrary word. A reset to
  zero contradicts nonemptiness. On the object branch with o = 0 and
  s = 1, exchanging serials still constructs a nonempty row but changes
  the [predicate symbol](../../../formal/fol/syntax.miz#L97-L99) in the
  third field. Each changed sequence fails in the Kernel. These are hand
  counterexamples under the intended set interpretation. The diagnostic
  alone does not prove falsity.
* **Changing only the preceding program** to reset row or swap serials
  [preserves acceptance of the respective equality](comparison/transfer-160.txt#L260-L272).
  The API assumes no path facts. A reset loses the write membership,
  and swapping serials can lose the choice premise. Neither scratch
  acceptance adds credit. A future state-aware verifier must reject the
  affected membership or downstream conclusion on those paths. It must
  also check preceding premises in order and preserve binder scope.
  These inputs reproduce the boundary for [processor #30][upstream].

## Reproduction and progress

Start from this Formal head with history through [#103][baseline], Rust
and Cargo 1.99.1 and cached dependencies. The processor comparison is
`5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97`, tree
`c349f02460d2da7f728541f986c25c73b9a99527`. O remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, the [pair](README.md)
remains E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e`.

```bash
export UPSTREAM=/path/to/mizar-evo LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash tests/parsing/subsettrans/proof-checks.sh --pilot-transfer-160
```

The [recipe](comparison/transfer.sh) uses the archived processor and
offline build seeded from its lock. All 40 external probe dependencies
matched by name, version, source and checksum. It verifies the [earlier
input](comparison/hit-inputs.sh) against the #103 merge, replaces just
scan, projections, tables and terms, then compares all 29 strict sources
to the checkout. Sorted package listing SHA-256
`5010470793fbfca6b0f71e2e8be7e34a02d299f488471816b3fe75ae1806915c`.
The printed scratch directory holds per-call stdout, stderr and status,
`linked-*.out`, and the combined site transcript. Reconstruct overwritten
controls from the edits in the recipe. A shared loader, resolver, checker
or Kernel defect can affect both the positive and negative observations.

The focused run has 55 calls. Of 45 site calls, seven exit 0 including
the two program controls and 38 exit 1. The six mathematical checks
and three reference-only checks exit 0. Selected typing of terms exits
1 after reporting 1076 references. The [#103 regression][prior] also
ran separately on the base. Its two transcripts matched.

| Stage | Strict SubsetTrans result |
| --- | --- |
| 1. Mathematical proofs | 116 + 7 = **123** cumulative helpers, **18** originals in place. Complete local and linked checks overlap at 94, 206 and 222 items respectively. |
| 2. Citations | **66** distinct helper theorems in **119** occurrences, up from 62 in 115. Count theorem names in Algorithm by lists, excluding definitions. Loaded entry reference checks **4/4** with 504, 1076, 377 and 118 references in whole, terms, reference and check. |
| 3. Proof applications | **5/66** on comparison #160. Of the earlier 62, only PilotOpenRowNonzero has a direct application. The other four applications are new. No credit for a transitive dependency, consumer, unsupported site or mutation. |
| 4. Loops and normal returns | **0/3** and **0/2**. Whole-entry typing stops at `algorithms.unsupported_source_types`. |
| 5. Strict execution and independent R | **0** and **0**. The [prior pc_add admission stop](hit.md#ordinary-and-strict-staging) remains unresolved. No new staging or execution claim. |
| 6. Integrated P ⇒ R | **0**. Complete adaptation, alignment, coverage and the authenticated same-input join remain open. |

[Issue #60][request] stays open.
[M1c](../../../docs/migration-assurance.md#readiness-and-acceptance-observations)
and [G3](../../../docs/migration-assurance.md#continuation-and-release) remain unmet. The comparison changes no pin, processor, Base, policy or host semantics.

[request]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7808548729
[baseline]: https://github.com/aabaa/mizar-evo-formal/commit/7bc6eb3b5851f590fccdcd10a5752328885b4116
[prior]: https://github.com/aabaa/mizar-evo-formal/pull/103#issuecomment-7808539744
[processor]: https://github.com/aabaa/mizar-evo/commit/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97
[upstream]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7806590680
[means]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#L159-L180
[conditions]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#L303-L324
[ghost]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L161-L197
[state]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1668-L1722
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[by]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L501-L517
[collect]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-checker/src/source_sequent.rs#L3824-L3929
[set]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-checker/src/source_sequent.rs#L797-L805
[policy]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-proof/src/status.rs#L87-L139
[replay]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-kernel/src/checker.rs#L5332-L5356
[instance]: https://github.com/aabaa/mizar-evo/blob/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97/crates/mizar-kernel/src/checker.rs#L5704-L5721
