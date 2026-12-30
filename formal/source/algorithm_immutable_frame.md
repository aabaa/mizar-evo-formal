# F22 · Preserving a read outside the write set

**Hand derivation only. Full imports and comparison remain STOP.**
The missing step in the [trace induction sketch](../soundness.md#L242-L247)
is to recover write permission after a continuation resumes.
`alg_step` takes no W. Keep the original formation history available
for every command saved on the stack, including the loop head itself.

## Fixed target and prior work

[Formal #39 F22](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8217831448),
SRC-07/v1 at [#383](https://github.com/aabaa/mizar-evo-formal/pull/383),
commit `1fa9b9a3fc7c1d8de362843dc55d40f3d5454783`, tree
`cf690ee035f76953b08954fb1ea8043dbaa59a16`. The [original](algorithm_lemmas.miz#L44-L47)
occupies bytes [2481,2780) including the final LF, SHA-256
`b89c1891999375aafa814823e054efdf8e96fb0997d410c51a008d18a7ecab13`.

```mizar
open theorem AlgImmutableFrame:
  for S being FolSignature, M being FolInterpretation, G, W, c, g, h, o, v, x, z being set st
    alg_command(S, G, W, c) & x in G & not x in W & fol_value(g, x, z) &
    alg_reachable(S, M, G, c, g, alg_config(alg_skip, fol_zero, h, o, v)) holds fol_value(h, x, z);
```

I found the sketch above and the [#37 plan](../proof-plan-inventory.md#L74),
but no earlier argument carrying this invariant through all transitions,
or comparison verdict on this exact goal, in the records screened.

* [#269](https://github.com/aabaa/mizar-evo-formal/pull/269) constructs
  one update with exact reads. [#291](https://github.com/aabaa/mizar-evo-formal/pull/291)
  restores a constructed update. [Snapshot binding][snapshot] starts
  with an extended assignment. Its four-row path, live-write preservation
  and arbitrary-update projections stopped. [#304](https://github.com/aabaa/mizar-evo-formal/pull/304)
  constructs VC rows, which cannot supply execution steps.
* [#272](https://github.com/aabaa/mizar-evo-formal/pull/272) at
  `f830b4ed868260a9d7ceae56b9cd04f3928eef5c` has identical original
  lemma, Algorithm and FOL syntax, binding and semantics blobs. On
  comparator `8e2656332727cea9d1db689732bab06e8b6cd202`, [trial 33][paths]
  checked 97 items. Row 90 constructs the break example, 94–95 construct
  two-frame break and continue paths preserving reads, and 96 restricts
  incoming status. [Trials][stops] 08–10 and 16–18 stopped on frame and
  configuration coordinates, 11–12 on the original continue example,
  13–15 on copy, 31–32 on normal dispatch after writing, 34–35 on
  arbitrary unwind stores and 36–37 on empty stacks. None supplies a
  lemma here. The rejected break mutation in 38 gives no inversion law.
* [#380](https://github.com/aabaa/mizar-evo-formal/pull/380) and
  [#385](https://github.com/aabaa/mizar-evo-formal/pull/385) concern
  static flow. F16's formation plan treats a root assignment. F17
  screens the two unwind examples. The local F18 and F19 notes cover
  Pick freshness and failure, assertion failure and a free-variable
  return. These examples leave arbitrary nested continuations open.

## Two histories, one write set

Fix exactly the stated inputs. Keep [S](../fol/syntax.miz#L252-L259)
and [M](../fol/semantics.miz#L33-L59) typed throughout. Use the set
field M.domain as D in updates. Write 0 for fol_zero and
T[i] for the unique read at an in-domain sequence index.

Take G and W contexts, W ⊆ G and **one** E,q,N from
[AlgCommandDef](algorithms.miz#L183-L215). Say a command occurs if it
is read in E at some i ∈ N. Since N succeeds q, c occurs at q.
The formation law applies at every such i. Each prior witness j ∈ i
lies in N by transitivity, so both children of a sequence or conditional
and the body of a while occur in that same E.

To see why this also holds for the operands chosen by a run step, use
[pair injectivity](../foundation/collection_lemmas.miz#L130-L146) on the
[actual codes](algorithms.miz#L21-L181). Distinct tag heights cannot
agree, since stripping common singleton layers would equate 0 with
a singleton. Decode the outer pair to force the matching formation
arm, then the successive payload pairs to identify the children,
or the target y of assignment or Pick. In either write case y ∈ W.
This applies even if a command occurs more than once.

Independently take T,n and m from [reachability and trace](algorithms.miz#L315-L333).
They give fol_interpretation(S,M), fol_assignment(D,G,g), m succeeding n,
the sequence T on m, the initial read at 0, every step for i ∈ n and
the stated final read at n. The two histories need no common indexing.

## Invariant at a trace row

The row has code `alg_config(d,k,s,r,w)` with the following properties.

1. s is an assignment on G into D and `fol_value(s,x,z)`.
2. d is skip or occurs in E. Administrative skip need not occur in E.
3. Some set A contains 0 and k. Every nonzero member of A is
   `alg_frame(t,u,l)` with t a command or loop frame tag, u occurring
   in E and l ∈ A. All three coordinates are sets.

Initially take d = c, k = 0, s = g, r = active, w = 0 and A = {0}.
On a push, adjoin the new frame to A. Its tail k already belongs to A,
and all old witnesses remain valid. A pop can keep A unchanged.
By [the encodings](algorithms.miz#L241-L251), a frame is a nonempty
pair containing the singleton of its first coordinate. Thus a pop
cannot match 0. Two pair decodings identify its tag, saved command
and tail with the witnesses in A. This argument needs no recursive
stack predicate or bound on the number of loop visits.

For an actual [step](algorithms.miz#L303-L313), decode the input
configuration's four nested pairs to identify all five witnesses with
d,k,s,r,w. Retain its interpretation, context and assignment guards.
Consider whichever disjunct holds. In the active disjunct, skip cannot
match any other constructor, so every non-skip command used below occurs.

| [Run arm](algorithms.miz#L253-L288) | Output command, stack and status | Store |
| --- | --- | --- |
| Skip, true assertion | skip, k, normal | s |
| Assignment, successful Pick | skip, k, normal | updated s′ |
| False assertion | skip, 0, assert error | s |
| Empty Pick, fail | skip, 0, failed | s |
| Return | skip, 0, returned with the evaluated value | s |
| Break, continue | skip, k, broken or continued respectively | s |
| Sequence | left child, push right child as command, active | s |
| If | selected child on either truth branch, k, active | s |
| While true | body, push **d** as loop, active | s |
| While false | skip, k, normal | s |

All result fields except return are 0. For either write, the step
itself supplies `alg_update(D,G,s,y,b,s′)` for its chosen value b.
Since x ∉ W and y ∈ W, x ≠ y. Apply the [last conjunct](algorithms.miz#L217-L223)
at a = x and w = z using x ∈ G and the old read. It yields
`fol_value(s′,x,z)`, and the same update gives the new assignment.
In successful Pick the output uses s′. The extended assignment f
serves only to witness the choice.
This covers every allowed choice without constructing an update,
assuming uniqueness or deciding any evaluation or truth premise.

In the [unwind disjunct](algorithms.miz#L290-L301), use the decoded
frame above. Every output uses l as stack, s as store and 0 as result.

| Frame | Incoming status | Output command and status |
| --- | --- | --- |
| Command | normal | u, active |
| Command | broken or continued | skip, same status |
| Loop | normal or continued | u, active |
| Loop | broken | skip, normal |

Thus even a restart after many discarded commands uses a command
occurring in E. Keeping just the read and current command would lose
this fact on a pop. An arbitrary command frame could dispatch an
assignment to x because the unwind relation checks no W.

## Why this reaches the specified h

Use [the original ordinal and graph clauses](../fol/syntax.miz#L172-L235)
and ordinary [set separation](../fol/semantics.md#authority-and-assumptions).
Graph shape and pair injectivity give 0 ∈ m from the initial read.
If some row fails the invariant, take the least failing j in the
subset of m of such indices. The initial row rules out j = 0.
Transitivity gives j ⊆ m, so j has a greatest member i by FolNaturalDef
on m. Every member of j is a set equal to i or in i. Conversely, j
contains i and all of i by transitivity. Thus j = i ∪ {i}. Since
j ∈ m means j ∈ n or j = n, transitivity of n gives i ∈ n in the
first case and the second gives it directly.

The trace clause at i gives a successor index with precisely those
members, hence j by extensionality. Functionality of T identifies both
step endpoints with T[i] and T[j]. Minimality gives the invariant at i,
so the step analysis gives it at j, a contradiction.

In particular n ∈ m. Functionality at n identifies its row with
`alg_config(alg_skip,fol_zero,h,o,v)`. Decoding through command and
stack to the store gives s = h, hence **`fol_value(h, x, z)`**.
For n = 0 the initial and final reads already coincide and h = g.
No `alg_body`, terminal status, zero payload, progress or VC hypothesis
was added.

## Mechanical boundary

F20's [release dependency](definitions.miz#L253-L261) plays no role in
the argument. The [full entry](algorithm_lemmas.miz#L5-L6) still imports
[proof_obligations](proof_obligations.miz#L3-L5), hence definitions,
including the [Structure in a set-key slot](structure-set.tsv#L2).
The [reordered arguments](types.miz#L246-L252) also conflict with the
[positional collector][loci]. Neither S nor M is passed as a set here.
The [mixed binder limitation](inventory_projection.md#L112-L129),
[explicit witness requirement][take] and [six-atom propositional limit][limit]
on comparison revision `b909a5faba5cb31877c17e0d6f6359db3972eb55`
remain. The [pinned syntax rejection](algorithm-review.md#L72-L90)
and [F15 comparison STOP](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8217831448)
stand. These are historical constraints, with no F22 diagnostic inferred.
Typed imports, witness and code inversions, stack set formation, all
step cases and the least-index argument still require mechanical checking.

Static inspection used GitHub issue and PR reads, `git log --all -G`
(including the 642-commit F19 archive), `git show`, `git ls-tree`,
`rg`, `sed`, Python byte slicing and SHA-256. All 468 entries in the
local #272 author manifest matched with `sha256sum --check --quiet`.
Language authority remains [Chapter 20][spec] at
`22d63fd0673b9b00e589ef4c363f67ca350277ec`.
No F21 retest, comparator, replay, build, solver, local or linked proof
check, execution, R generation or P ⇒ R validation. The original remains
open. No admission, definition, rule, Kernel, TCB or pin change.

[snapshot]: https://github.com/aabaa/mizar-evo-formal/blob/4265293fe1e0a4c28439f666cb1fadf02842b281/formal/source/algorithm_loop_trace.md
[paths]: https://github.com/aabaa/mizar-evo-formal/blob/f830b4ed868260a9d7ceae56b9cd04f3928eef5c/formal/source/algorithm_unwind.md#L17-L42
[stops]: https://github.com/aabaa/mizar-evo-formal/blob/f830b4ed868260a9d7ceae56b9cd04f3928eef5c/formal/source/algorithm_unwind.md#L97-L111
[loci]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L4024-L4031
[take]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3996-L4007
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[spec]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
