# Closing the sole parameter of a definition

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39), SRC-04/v1 over FOL-01 and FOL-03.
Unsigned author comparison. **All 15 [original targets](definition_lemmas.miz) remain open.**

For arbitrary sets D, x and g the [comparison proof](definition_unary.miz#L275-L327) gives

```text
fol_push(D, 0, 0, x, g)  iff  fol_assignment(D, 1, g) & fol_value(g, 0, x).
```

Here 0 and 1 denote the finite ordinals. For each x in D, the proof
constructs g as [src_seq1(x)](syntax.miz#L263-L267), the graph containing
just (0,x). Both sides force this same graph. D may be infinite.
Only the graph for a single parameter is finite.

## What checked

The six theorem rows below belong to case 16. One private predicate
at row 191 names the existential over the pushed stack in
[FolTruthClauseDef](../fol/semantics.miz#L153-L156) for fixed body p,
empty assignment, empty initial stack, depth zero and successor depth one.
No existing definition or statement changed. No open theorem was used.

| Index | Proof | Argument |
| --- | --- | --- |
| 186 | [DefUnaryDecode](definition_unary.miz#L3) | A unary tuple reading x at 0 has x in D. Transfer the singleton graph's only row to that tuple and apply graph extensionality on the common domain. |
| 187 | [DefUnaryContext](definition_unary.miz#L87) | Compute the successor of zero and derive the one-name context from the empty context. |
| 188 | [DefUnaryClose](definition_unary.miz#L153) | From x in D alone, construct the free environment (g,0), its read, the push and the bound environment (0,g). No environment or table witness is supplied. |
| 189 | [DefUnaryPushAssignment](definition_unary.miz#L223) | Successor uniqueness fixes the unknown length of any first push. The resulting tuple is an assignment and row 186 identifies its graph. |
| 190 | [DefUnaryCorrespondence](definition_unary.miz#L275) | Conversely, the assignment and read give a tuple and its coordinate. Use 186 and 188 to realize the push with the original graph. |
| 192 | [DefUnaryHit](definition_unary.miz#L340) | At a fixed push, existence of a pushed stack with an earlier true body read is equivalent to that read at the given stack. Both pushes give the same graph. Keep E, H, i, depth, body, assignment and truth value fixed. |

### Use in the closure argument

[DefForallDef](definitions.miz#L80-L94) closes ID 0 in the one-parameter
case. [DefDomainHoldsDef](definitions.miz#L286-L295) uses precisely the
singleton assignment above. In the universal truth clause the graph
occupies the **stack** position. Row 192 concerns the earlier read of
the already closed body at that position. Arbitrary E and H need not
be traces. The equivalence supplies no earlier read on its own.

By hand, for each assignment on 1, graph totality at 0 gives x.
Row 190 gives a push, hence x belongs to D. Use 192 at x. Conversely,
for every x in D use 188 to obtain an assignment and push together.
This reindexes the universal test over assignments. The quantified
proof stopped in cases 17–19. Even this hand argument leaves the
change of formula under capture-avoiding closing and the passage
between prior reads and satisfaction unproved.

[PR #275](https://github.com/aabaa/mizar-evo-formal/pull/275) treats
empty obligation graphs. [#289](https://github.com/aabaa/mizar-evo-formal/pull/289)
covers fresh symbol writes and a singleton predicate.
[#319](https://github.com/aabaa/mizar-evo-formal/pull/319) appends at
the far end and constructs a nullary function table.
[#327](https://github.com/aabaa/mizar-evo-formal/pull/327) uses a supplied
environment carrier. Here the result connects the two positions of
a unary environment directly. There is no collection of all tuples,
total unary function table, typed interpretation extension, old-language
preservation or conservativity proof.

## Reproduction

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[SRC-04 authority](definitions.md#authority-and-selected-fragment),
especially §§9.4–5, 10.3, 14.7 and 16.9, and the
[FOL-03 assumptions](../fol/semantics.md#authority-and-assumptions).
The parenthesized predicate caveat remains. Supplied comparison
[#254](https://github.com/aabaa/mizar-evo/pull/254) metadata identifies
processor `8e2656332727cea9d1db689732bab06e8b6cd202`.

Use the saved #289 case 14 edition 2026 package. Keep its imports,
manifest and lock. Replace only src/fol/binding_finite_leaves.miz by
these inclusive slices in order with one extra LF between slices.

| Provider | Lines | Byte offset |
| --- | --- | --- |
| #289 case 14 entry | 1–2266 | 0 |
| [semantics.miz](../fol/semantics.miz) | 54–76, 96–111 | 73532, 74300 |
| [#246](https://github.com/aabaa/mizar-evo-formal/pull/246) model_assignment_extension.miz | 23–67, 421–486, 1208–1227 | 74926, 76153, 78034 |
| [definition_unary.miz](definition_unary.miz) | 1–412 | 78643 |

From the assembled package, with IMPORTED the supplied comparison
binary and the exact offline, single-worker environment in case 16 result.json, run

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_finite_leaves indexed </dev/null
```

2026-12-26 23:29:07.658630–23:29:10.604200 UTC. Exit 0, 193 collected,
Kernel schema 1, zero registration views and empty stderr. The proof
blocks are local to this linked entry. No standalone suffix, full typed
import or official-pin check. No build, semantic execution, R generation,
P ⇒ R validation or qualification change. Independent root audit pending.

| SHA-256 | Digest |
| --- | --- |
| IMPORTED | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| #289 entry | `87f0af73d71736810361260156ade1158ee40fa5cf46e5bd79cc20f3af349515` |
| #246 source | `3957f1337b101d4b6f841258f927f63ebfdf6c0ece62621f45e0b27b02fedf6c` |
| Proof suffix | `d0139c8c6588a9b8c3b665abcc764999b150a2e9e5c5d578da09984cf8abe314` |
| Case 16 entry | `444a8d5e37367b6bd0caf5b193ec6c3a622e606f5596ec5ab48613c664737675` |
| Case 16 stdout | `72e3f10d45e28ab7cfd115a75bcf61dd4339e0fbf2702203674d311c9a9268db` |

## Stops and controls

The separate unary evidence archive retains all 23 distinct inputs,
sources, byte maps, commands, UTC intervals, exits, raw streams and hashes.
Only 16 counts. Cases 02 and 12–15 overlap it. All other cases exited 1.
Intake denotes `subset.source.unsupported_or_inconsistent` and unproved
denotes `kernel.theorem.unproved`. No failed leaf was identified.

| Cases | Outcome |
| --- | --- |
| 01–02 | Decode unproved, then checked with explicit coordinate transport. |
| 03–04 | Characterizing all unary tuples by an existential code remained unproved. |
| 05–06 | Direct image and proposed singleton cover both stopped at `kernel.definition.existence`. |
| 07–08 | Guarded scalar completion remained unproved. It used elements of D as keys. A function table needs tuple keys. |
| 09–10 | Restricting a radix table by a scalar selection set stopped at intake. |
| 11–12 | Context stopped at intake, then checked with an explicit context witness. |
| 17–19 | Universal reindexing stopped at intake, then twice unproved after naming the quantified tests and separating their instances. |

Controls 20–23 each changed one conclusion line, collected 193 and
were unproved. Hand counterexamples use D = {1}, x = 1 and g = [1].
The tuple differs from [0] (20). The empty free graph misses key 0
(21). The pushed graph has no key 1 (22). For 23 take i = 1, E with
only row 0 storing judgement(1,1,p), and H with only row 0 storing
the singleton containing (0,g). The existential true read holds.
The mutated zero read would require that same pair to be absent.
