# Projection, tree coverage and the three cursors

This [Formal #60](https://github.com/aabaa/mizar-evo-formal/issues/60)
experiment continues [#99](matches.md) on the
[strict importing pair](README.md#hand-expectations-for-the-coordinate-fixture)
at E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e`. The specification and
parser pin remains [O](https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en).
See §§13.8.6, 14.4 and [16.2–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
for sets, quantifiers and proofs, and [§§20.4–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md)
for normal returns and invariants.

This report records [Formal #100](https://github.com/aabaa/mizar-evo-formal/pull/100).
The replay uses that merge for the original Algorithm inputs and reference
counts. See [first matching row](hit.md) for the subsequent #158 checks.

## Evidence by stage

| Stage | Observations on [comparison processor #157](https://github.com/aabaa/mizar-evo/commit/9f9b38bd8c0107bef6d6e49e2d1592d290c6cd1c) |
| --- | --- |
| 1. Source proofs | 21 new helpers pass locally and through imports, plus a stronger PilotTreeBounds. Cumulative 112 helpers and 18 original statements, 14 in place and [four separate](loops.md#moving-the-four-proofs). No additional original closure. |
| 2. References from Algorithms | All four entry modules passed reference checks against their loaded import graphs. [terms.miz](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/terms.miz) directly cites 62 distinct helper theorems, the previous 45 plus 17. |
| 3. Proof application in an Algorithm | 0/62 established. Selected typing stops at `algorithms.unsupported_source_types` before application. |
| 4. Verified loops and contracts | 0/3 loops, 0/2 normal-return contracts in terms.miz. The new assertions and invariant are proof obligations. |
| 5. Strict execution and independent R | 0 executions, 0 R. The strict graph cannot yet be typed. Executable operations, authenticated source and environment, and lossless transport remain open. |
| 6. Integrated P ⇒ R | 0 decisions. Complete P adaptation, R, alignment, coverage and a checked same-input join are outstanding. |

Count distinct Pilot theorem names once across the two proof paths. Exclude
the original PilotZeroGraph and definition labels. The direct count uses
the intersection with names in Algorithm `by` lists. PilotByteInjective and
PilotOrderedBytes support PilotNameSeparation indirectly. The remaining
two additions belong only to the comparison client. No comparison module,
Base package or proof receipt enters the strict graph. The executable
statements, preconditions and postconditions match #99. Assertions increase
from 66 to 86 and invariants from seven to eight.

## What the proofs establish

**Decoding.** [PilotProject](projections.miz#L5-L81) takes both result
relations of [PcLeftDef and PcRightDef](../../../formal/source/parsing.miz#L155-L168).
On a known pair, its two components witness the pair test. This rules out
both fallback branches even if one component is zero. The remaining
obligation `pilot_coordinates` identifies *every* left and right witness.
[PilotTokenProjection and PilotNodeProjection](projections.miz#L83-L244)
apply this rule at two and five successive pairs of the
[SRC-01 encodings](../../../formal/source/syntax.miz#L287-L297).
Each split consumes the previous right result. They recover all three
token fields and all six node fields, including the child list.

[Two general comparison proofs](inversion.miz) use only the five public
declarations in [Base #5](https://github.com/aabaa/mizar-evo-base/blob/20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab/foundation/src/relations.miz).
PilotCoordinates transports the original pair to the equal ordered pair
and inverts either projection with the other coordinate existentially
bound. PilotExactDomain proves `pilot_exact R` for arbitrary R. For each
sequence length, intersect R with the product of the proposed domain
and the range. The graph law preserves R under this cut. A stored pair
in the product has its actual key in the domain. This discharges the
mathematical extra-key condition from [#99](matches.md#actual-lengths-and-increments)
in that comparison. [Both obligations](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/terms.miz#L240-L255) remain explicit
in the strict package. Base adoption and general Algorithm proof application
remain pending.

**Coverage.** [PilotTreeBounds](coverage.miz#L76-L223) now concludes
`S = fol_zero` for the actual missing set S. The hypotheses on the root,
parent existence, strict order and closure under children are unchanged.
[PilotNoMissing](coverage.miz#L25-L74) converts the greatest-element
clause from finiteness to a witness contradicting the no-maximum result.
No nonemptiness or cardinality test on a fixed fixture is needed.
[PilotParentExistence](reach.miz#L6-L19) projects existence from the two
parent clauses of SrcInputDef. PilotChildList extracts the complete child
clauses of SrcLinksDef. PilotValueIndex inverts a stored pair using the
exact domain. PilotChildOrder then obtains the slot bound and child below
parent at every such witness. The [Algorithm](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/terms.miz#L255-L282) still
has to recover the witnesses from SrcInput, identify child lists across
all readings of a node, show closure of each path set and classify its tags.

**Spelling.** [PilotOperandIndices](reach.miz#L111-L161) uses the actual
operand row and the token-or-failure alternative. A nonzero cursor
excludes failure. The exact node and token sequences put both keys in
range, supplying the index hypotheses of [PilotOperandRead](leaves.miz#L159).
The [one-byte proof](bytes.miz) first uses graph functionality at zero
to invert equal singleton spellings. Transitivity and irreflexivity then
separate three ordered bytes. For X, Y and the third name, this requires
a successor from X to Y, a natural third byte containing Y, index zero
in one and singleton sequence proofs for X and Y. The third name is
lower-case x for the provider and Z for the client. Establishing the
actual +1, +32 and +2 arithmetic, obtaining all the matched records and
showing that every spelling witness equals the observed bytes at
[the same Var key](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/terms.miz#L284-L327) remain open.

## Loop obligations

| Cursor | Initialization, preservation and exit |
| --- | --- |
| [Anchors j](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/terms.miz#L398-L447) | [PilotCutHalf](scan.miz#L978) supplies a natural half-index for every cut, including 0 and the exit at 6. At a live cut the only pairs are (0,0), (1,2), (2,4). [PilotPositionUnique](positions.miz#L70) gives equality of the group and **half** indices for two candidates at positions of the same spelling with distinct binder names and distinct even offsets. It uses PilotHalfUnique. The match must still supply existence and these position and half-index facts for arbitrary candidates. Establish the double via pc_add, visit preservation and exit via the failed guard. |
| [Groups i](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/terms.miz#L380-L457) | With successive ordinals 0,1,2 and list length 1 or 2, [PilotGroupBounds](scan.miz#L874) puts the successor of every active i in range or at exit. Derive the actual lengths and increments, start the unique target at zero, reset j without losing the scan relation, reconcile the two invariants and exclude duplicate and missing hits. |
| [Nodes u](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/terms.miz#L459-L493) | The empty prefix is an explicit assertion. [PilotJoinInputs](append.miz#L873) supplies all three inputs of PilotJoin from the measured lengths, result clauses of pc_concat, two exact domains, singleton sequences and successor 0→1. [PilotExtensionCases](reach.miz#L165) classifies every pair in the extended graph as an old row or exactly the new last row, including zero. [PilotBoundStep](scan.miz#L813) gives a natural successor containing u and contained in the count. Prove the stronger cursor disjunction, the actual singleton and sum facts, admissibility of the selected row and the full prefix at exit. |

These are reusable source implications. There was no generated Algorithm
VC discharge. In particular, a subset bound alone does not supply a
checked proof of the loop's membership-or-equality disjunction. Neither
normal-return proof follows from the reference counts.

## Small processor comparisons

* In the [four-item maximum example](comparison/projections.sh#L97-L138),
  raw(M) says there is b in M with every x in M equal to b or in b.
  The theorem names that same property using top. Direct citation of
  all three definitions collects four items and exits 1 at
  `kernel.theorem.unproved`. Preserve the same statement and name the
  binary order test first, then the upper-bound predicate. This collects
  four and exits 0. The proof in coverage.miz uses this separation.
* In the [three-item Structure example](comparison/projections.sh#L140-L161),
  `stored(I,x)` means `I.value = x`. The implication to that equality by
  StoredDef reaches the same Kernel refusal. With a set parameter and
  `stored(I.value,x)` the Structure, selector and conclusion remain in the
  theorem and it checks. The set-only theorem also checks. All three
  collect three items. See the [predicate expansion guard](https://github.com/aabaa/mizar-evo/blob/9f9b38bd8c0107bef6d6e49e2d1592d290c6cd1c/crates/mizar-kernel/src/checker.rs#L6280-L6290).
  Keep the passage from a Structure predicate such as `src_input I`
  to its field-level premises as a separate obligation.

These differences concern proof search on this source path. A failed
derivation does not decide the truth of the theorem.

## Reproduction

Use a Formal checkout, Bash, GNU tools, cached dependencies, Rust and
Cargo 1.99.1. Give absolute Git paths containing the processor and Base
revisions linked above. From the Formal root run

```bash
export UPSTREAM=/path/to/mizar-evo BASE=/path/to/mizar-evo-base
export CARGO_PROFILE_DEV_OPT_LEVEL=1
bash -O nocasematch tests/parsing/subsettrans/proof-checks.sh --projections-157
```

[The recipe](comparison/projections.sh) keeps the inputs, both streams and
statuses below the printed scratch path. It builds offline from the
processor archive and lock. The author used the retained #99 build of
#157 and ran the new stages separately. The combined recipe's inputs
and expectations were checked against the retained files. The shared
frontend, loader, checker and Kernel can mask common errors.

| Entry | New helpers | Items per proof path | Linked edits |
| --- | ---: | ---: | ---: |
| projections | 3 | 200 | 4 |
| bytes | 3 | 193 | 3 |
| coverage | 1 | 233 | 4 |
| scan | 3 | 90 | 3 |
| append | 1 | 260 | 2 |
| positions | 2 | 261 | 2 |
| reach | 6 | 311 | 4 |
| inversion | 2 | 277 | 2 |

The 55 cases include 16 successful proof checks. Local inputs concatenate
the indicated dependencies without import lines. Linked inputs keep the
complete modules and public imports. Success requires exit 0, empty stderr
and the exact transcript, including ordered symbols and, for imports,
Kernel basis, proof steps and zero registration views under release policy.
All 24 edited modules load and collect the same item counts as their
respective originals before exit 1 at `kernel.theorem.unproved`.
`lost-coordinate` removes the uniqueness hypothesis that the separate
comparison can prove. `no-range` removes a definition citation. These
two check proof dependencies. The other 22 edits have counterexamples
below, using finite ordinals and zero-based sequences. Each example
addresses just the altered theorem's hypotheses.

| Edit | Witness |
| --- | --- |
| wrong-side, swap-parts | Use the pair (0,1) with its true projections. The coordinates cannot be swapped. |
| lost-word, children-tag | Token kind 0, word 1. Node tag 1, child list empty. Use the actual splits in each case. |
| any-byte | x = 0 and y = 1. Equality of the first sequence with itself gives no constraint on y. |
| same-third, no-order | For the former take (x,y,z) = (0,1,1), for the latter (0,0,1). |
| allow-maximum | M = {0} has both extremes and is nonempty. |
| no-parent, no-root, open-edge | Use [the three missing-key examples](matches.md#reproduction) for the same hypotheses. Each missing set is nonempty. |
| reverse-child | Parent 1 with child list [0], node 0 with the same span as the parent, for example [0,1). Slot 0 is valid and 1 is outside 0. |
| failed-token | A Var row at 0 with anchor [0], no children, p = q = 1 and no tokens. The changed alternative admits b = 0 outside the token length. |
| key-value | R = [1] at i = 0. The payload is outside the domain. |
| stale-row | At n = 0 extend [] to [1]. The new value differs from n. |
| after-end, no-group-exit | Advance i = n = 0 to 1 for the first. For the second advance 0 to the end of one group. |
| missing-six | Length 6, j = 6. None of the active offsets names this exit. |
| collapsed-slot | four = 2, e = 2, d = 1 and r = 2. Both half claims hold. |
| different-name | Distinct f,g,h, B = f. Compare group 0 slots 0 and 2 with half-indices 0 and 1, four = 4. |
| wrong-join, wrong-offset | Append 1 to [] at n = 0. The lengths are 0 and 1, and 0 + 1 differs from 0. |

Five small processor cases appear above. The last ten cases use the
strict graph. [Selected checks](comparison/selected.sh) resolve references
in each entry module against its loaded import graph, then attempt typing
on that entry. This does not independently validate every transitive
dependency body. All four exit 1 with the diagnostic
in stage 3. Ordinary `cargo mizar check` and `cargo mizar build` with
`--offline --locked` stop at `formal: fol.syntax` with that diagnostic.
Replacing each of PilotNoMissing, PilotCutHalf, PilotNodeProjection and
PilotExtensionCases separately with NoSuchStep fails earlier at
`references: name.unresolved: NoSuchStep`.

| Entry | Imports | References |
| --- | ---: | ---: |
| whole | 12 | 504 |
| terms | 26 | 1034 |
| reference | 27 | 377 |
| check | 28 | 118 |

### Historical replay exception

The #99 audit found that the archived #155 recipe retained a blank line
preceding the removed dependency section. Its reconstructed strict
manifest had 104 bytes. The [current launcher](comparison/loops.sh)
saves and restores the original 103-byte template. The reconstructed #98
strict package matches the retained #155 strict and #157 previous packages
byte for byte. The [#99 recipe](comparison/matches.sh) now archives
`03abeaa40adf0ee11c1c74f845807ca0ec0f07fc` and still takes the earlier
graph from #98. Its inputs and 39 recorded results match the retained
files. Historical results stand. No historical verification suite was rerun.
