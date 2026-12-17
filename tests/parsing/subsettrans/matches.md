# From matched rows to scan bounds and table updates

[Formal #60](https://github.com/aabaa/mizar-evo-formal/issues/60) uses the
[SubsetTrans provider and client](README.md#hand-expectations-for-the-coordinate-fixture)
at E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e`. The language pin remains
[O](https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en).
Use O §§13.8.6, 14.4 and 16.2–5 for the source proofs and
[§§20.4–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md)
for normal returns and loop obligations.

This report describes [Formal #99](https://github.com/aabaa/mizar-evo-formal/pull/99).
See [projection and tree coverage](projections.md) for the subsequent proof
of emptiness and [first matching row](hit.md) for the #158 checks.

## What was checked

| Stage | Result on [processor #157](https://github.com/aabaa/mizar-evo/commit/9f9b38bd8c0107bef6d6e49e2d1592d290c6cd1c) |
| --- | --- |
| 1. Source proofs | 26 new helpers pass locally and through imports. [Cumulative counts](../../../README.md#match-premises-and-loop-boundaries) are 91 pilot helpers and 18 original statements (14 in place and [four separate](loops.md#moving-the-four-proofs)). No new original closure. |
| 2. Algorithm references | All four entry modules pass reference checks against their loaded import graphs. This does not check every transitive dependency body independently. [terms.miz](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/terms.miz) directly cites 45 distinct helper theorems, including all 22 from [#98](loops.md), PilotBindingExists and 22 new ones. |
| 3. Proof application in an Algorithm | 0 of 45 established. All four entries stop at the selected type check. |
| 4. Verified loops and contracts | 0 of three loops and 0 of the two normal-return contracts in terms.miz. No loop verification conditions were discharged by the Algorithm checker. |
| 5. Strict execution and independent R | 0 runs and 0 generated R. No typed strict executable, admitted operation bindings, authenticated input and environment, or lossless codec. The [older isolated projection](loops.md#isolated-execution) reads a field only. |
| 6. Integrated P ⇒ R | 0 decisions. A complete P conversion, independent R and a checked same-input join are still required. |

Count a helper once across both paths. Intersect the names in `by` lists
in the Algorithms with the pilot theorem names, excluding definition labels
and the original PilotZeroGraph. The four indirect additions are
PilotDoubleStep, PilotLengthUnique, PilotMeasured and PilotSequenceKeys.
The Algorithm bodies retain the executable statements, preconditions and
postconditions from #98. New assertions are obligations. None is a new
caller hypothesis.

## Reading the match

The [two lists of paths](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/terms.miz#L28-L119) enumerate 17 provider roles
and 20 client roles from the last node. They include both type leaves on
the provider side and both the import path and citation on the client side.
A set of roles can collapse equal keys. Its cardinality alone gives no
coverage or distinctness guarantee. The four and six argument paths
use the same child slots as the original spelling inventories.

Let K be the set for the applicable match and M the node keys outside K.
[SrcInputDef](../../../formal/source/syntax.miz#L563-L576) requires a
parent for every key below the last. With the root in K, increasing
child-to-parent indices and closure of K under child edges,
[PilotTreeBounds](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/coverage.miz#L38-L176) proves both of the following.

* No member of M bounds all members of M from above. A missing child
  would have a strictly larger missing parent.
* If M is nonempty it has both extremes, by the finite ordinal condition
  on the node count.

These facts mathematically force M to be empty. The [explicit assertion](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/terms.miz#L248-L255)
combining them still needs a machine proof. [PilotAllKeys](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/coverage.miz#L185-L210)
starts from emptiness. It puts every Var key inside K. PilotProviderCover
and PilotClientCover then reduce the domain guards to the tags inside K.
The edge ordering needs [SrcLinksDef](../../../formal/source/syntax.miz#L513-L522)
and valid child indices. Closure and classification need actual row
decoding, child sequence bounds and exclusion of Var at non-Var paths.
The matcher has yet to supply all these facts mechanically.

For either [operand](cursor.miz#L73-L95), pilot_single yields a row with
a nonzero cursor. The failure alternative of pilot_take returns zero.
The [new assertions](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/terms.miz#L262-L287) expose this disjunction and
the two result clauses for pc_get. [PilotGetRow](leaves.miz#L102-L155)
uses presence and functionality at a valid key to identify the result
even when the stored value is zero. [PilotOperandRead](leaves.miz#L159)
applies that proof to the node and Code token, tying both results to the
same anchor and spelling. It assumes the two sequence and index guards.
Projection through pc_anchors, pc_tag and pc_right, absence of extra
keys, unambiguous spelling, byte separation and unique binding positions
are still obligations at the use sites.

## Initialization, preservation and exit

The following are source-level implications available at the
[three loops](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/terms.miz#L303-L430). Each row needs its stated premises
at the actual program point.

| Loop | Initialization | Preservation | Exit |
| --- | --- | --- | --- |
| Anchors j | For lengths 2, 4 or 6 on the successor chain through 6, PilotCuts and PilotAnchorBounds admit 0 and put it in range. | PilotDoubleStep identifies two increments. PilotAnchorStep preserves the cut and supplies PilotStrideDef for target e in {0,2,4}. PilotSkip rules out the intervening odd index. PilotCursorVisit additionally needs the spelling test and the row update. | At a cut, membership is equivalent to inequality with the length. Thus a failed guard gives equality, including the shortest group. |
| Groups i | PilotScanStart gives the zero cursor for a fixed target. Producing the target still requires a unique candidate and a nonzero binding. | PilotCloseGroup uses the stopped anchor guard, a successor of i and the same-group target bound to reset j to 0 without losing coverage. | PilotCloseScan uses the failed group guard, the range invariant and a target inside L to force its nonzero row. |
| Nodes u | PilotFitsStart gives fit of the empty prefix to each proposed table. A universal fit may be vacuous. | PilotJoin and PilotUpdate need an actual singleton append, successor lengths and agreement at u for each valid table. They give the next fit. | PilotCloseTable uses the failed guard, the range invariant, fit and a full sequence to give equality. Validity of the returned prefix itself also needs a proof. |

In [scan.miz](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/scan.miz#L207-L231) the allowed cuts are 0,2 for length 2,
0,2,4 for length 4 and 0,2,4,6 for length 6. The last cut is the exit.
The [group match](group.miz#L85-L110) includes the keyword before the
anchors and the type token after them. Deriving the three anchor lengths
from those yields, identifying doubled slots, keeping i and u in range,
reconciling pilot_tracks with pilot_scan and excluding both early returns
remain necessary.

### Actual lengths and increments

[PcLengthDef and PcConcatDef](../../../formal/source/parsing.miz#L177-L198)
have default cases. [The source proofs](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/append.miz#L339-L550) use their
disjunctions at proposed outputs. PilotMeasured rules out the default
for a sequence, including the empty one. For each admitted sequence
length, pilot_exact requires that every lookup key belongs to that
length. PilotSequenceKeys supplies the reverse direction from graph
totality. Extensionality now identifies both lengths with the same domain.
PilotActualLength and PilotActualConcat give the two equalities and
lib_concat at the specified lengths. At [the actual update](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/terms.miz#L406-L425)
the prefix and singleton lengths must be u and 1. The strict package
still needs the singleton graphs and key inversion for both sequences.
No Base comparison proof is imported here.

[PilotAddTrace](https://github.com/aabaa/mizar-evo-formal/blob/03abeaa40adf0ee11c1c74f845807ca0ec0f07fc/tests/parsing/subsettrans/append.miz#L567-L574) takes the alternatives of
[PcAddDef](../../../formal/source/parsing.miz#L7-L12) at natural operands
and obtains a mathematical sum and its trace. PilotTraceZero constructs
the zero offset given the singleton graph. For +1, PilotUnitStep gives
a recurrence at 0 and proves the successor conclusion for any witnesses
of that recurrence. For +2, PilotTwoIndices provides both recurrences and
their key bounds. PilotTwoStep uses the two witness tuples and an
independently supplied first successor to identify the intermediate
value and the final successor. The uses must still combine existential
witnesses, justify the initial ordinal chain and apply those results to
the actual sums. Given two successors of u, PilotSuccessorUnique
identifies the length from PilotJoin with the separately advanced index.
This leaves the prefix predicate, the two calls and the structure result
to verify.

## Reproduction

Use a Formal Git checkout containing the #99 merge
`03abeaa40adf0ee11c1c74f845807ca0ec0f07fc` and the #98 merge
`3c171b3bf525c85c5eae1a1aba54f3d5e05abe41`, an absolute path to a
processor Git checkout containing #157, Bash, GNU tools, Rust and Cargo
1.99.1 and cached dependencies. From the Formal root run

```bash
export UPSTREAM=/path/to/mizar-evo CARGO_PROFILE_DEV_OPT_LEVEL=1
bash -O nocasematch tests/parsing/subsettrans/proof-checks.sh --matches-157
```

The [recipe](comparison/matches.sh) retains inputs, both streams and
statuses below the printed scratch directory. The probe uses the
processor archive and its lock as the starting point for an offline
build, then uses locked dependencies. The author ran the stages
separately and compared the combined recipe's inputs and expectations
against the retained bytes. The 39 cases comprise eight proof successes,
20 linked edits, the two citation cases below, one historical graph,
four current graphs, two CLI checks and two missing names. Shared loader,
checker and Kernel code can mask common errors. No Base checkout,
unmerged processor or external execution provider is used.

| Entry | New theorems | Items per successful path |
| --- | ---: | ---: |
| leaves | 2 | 201 |
| coverage | 4 | 230 |
| scan | 7 | 85 |
| append | 13 | 259 |

Local inputs remove import lines and concatenate dependencies. Linked
inputs preserve the full modules and use the release policy with zero
registration views. Check the complete transcripts, including the
ordered symbols and the linked Kernel basis, citations and steps. All
eight exit 0 with empty stderr. The 20 linked edits each collect the same
item count as the corresponding positive and exit 1 with
`kernel.theorem.unproved`. Three test proof dependencies. `no-get-proof`
and `no-skip` drop citations. `no-domain` replaces the exactness premise
for S with a duplicate for R, leaving the original argument without
that premise. A failed proof does not establish falsity.

For the other 17 edits, use finite ordinals and zero-based sequences.
The small row examples test the theorem premises in isolation. They need
not be complete source inputs.

| Edit | Counterexample to the altered claim |
| --- | --- |
| arbitrary-get | R = [0], i = x = 0, z = 1. Reading i no longer constrains z. |
| failed-read | One Var at 0 with anchor [0], empty children and detail 0, p = q = 1. The sole token is Space. Use the two actual records as results. |
| no-root | n = 1, last = 0, K and N empty. The missing root is greatest. |
| no-parent | n = 2, last = 1, K = {1}, N empty. The missing 0 has no parent. |
| open-edge | Same n, last and K. Put a node at key 1 with children [0]. The parent exists but 0 is still missing. |
| missing-var | N consists of one Var, n = 1, K empty. The Var key 0 is outside K. |
| extra-provider, extra-client | K = V = {1}, a Var at key 1, all argument keys 0. Merely belonging to K does not put 1 among the arguments. |
| odd-start | Length 2, j = 1. The added active index is outside {0,2,4}. |
| odd-target | Length 2, h = i = j = 0, k = e = 1, l = 2. The step skips its target. |
| beyond | h = i = 0, m = 1, e = j = n = 2, w = 1, r = 0. Reset would mark an unvisited target covered. |
| early-scan | h = e = i = 0, n = w = 1, r = 0. The first group has yet to be visited. |
| swapped-length | Concatenate [] and [1]. The first length is 0 and the second 1. |
| bad-offset | At n = 0 the proposed sum would give 0 + 1 = 0. |
| wrong-middle | D = [0,1,2], n = 0, k = 1, m = 2. The intermediate value is 1. |
| one-ahead | Extend [] by 1 to [1], n = 0, m = 1. A successor of m gives k = 2. |
| early-table | At u = 0 the empty prefix fits [1] of length 1 and differs from it. |

### Small citation case

In one module the following collects two items and exits 0.
The witness is x itself. The second theorem cites the first.

```mizar
theorem Reflexive: for x being set holds ex y being set st y = x proof let x be set; take x; thus thesis; end;
theorem Again: for x being set holds ex y being set st y = x by Reflexive;
```

Put the first line in `premise.miz` and precede the second in `claimant.miz`
with `import .premise;`. The imported checker loads claimant and exits 1
at `checker.definition.citation` before collection completes. See the
[explicit cross-module theorem restriction](https://github.com/aabaa/mizar-evo/blob/9f9b38bd8c0107bef6d6e49e2d1592d290c6cd1c/crates/mizar-checker/src/source_sequent.rs#L2982-L2996).
[O §12.6.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md#L228-L237)
describes loading public theorem items and
[§16.5.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L525-L543)
describes citation forms. This comparison concerns that checker path
and spelling only. It does not test every qualified form. The new proofs
that need theorem premises share a module with the cited proofs.

### Same input across processors

The [#155 run](loops.md#strict-package) at
`b724ff5ff1be454122e6193d00296d4bbe84a3ac` and #157 on the same #98
strict package give identical output, diagnostic and status for terms.
Both load 22 imports, resolve 427 references and stop with
`algorithms.unsupported_source_types`. The [intervening changes](https://github.com/aabaa/mizar-evo/compare/f69fca9922367d8674e92bc4eff21f370084e748...9f9b38bd8c0107bef6d6e49e2d1592d290c6cd1c)
affect the resolver interface and tests. The additional references
below come from the changed Formal input.

| Current entry | Imports | References |
| --- | ---: | ---: |
| whole | 12 | 504 |
| terms | 23 | 827 |
| reference | 24 | 377 |
| check | 25 | 118 |

Each selected entry exits 1 at `check_module_set_algorithm` with the same
diagnostic. The ordinary `cargo mizar check` and `cargo mizar build` with
`--offline --locked` also exit 1 at `formal: fol.syntax` with that diagnostic.
Replacing PilotAnchorStep in the cut invariant or PilotActualConcat in
the assertion separately gives `references: name.unresolved: NoSuchStep`.
Neither a reference count nor a missing-name check certifies an application.
