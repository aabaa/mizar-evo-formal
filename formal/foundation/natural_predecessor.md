# Natural members and predecessors (#39)

This unsigned ASSURE-06/v1 comparison extends the [#194 bridge](natural_predecessor_bridge.md)
at Formal `5f1da74bea2e49235b06c8494f974b3f8c375ceb`. The two statements in
[natural_predecessor.miz](natural_predecessor.miz) match the
[earlier draft](https://github.com/aabaa/mizar-evo-formal/blob/f28099850345dd4b41e35b93a544e6f40864952f/formal/foundation/natural_predecessor.miz)
verbatim. Only these two theorem results are new.

- **PlanNaturalMember.** For any set `i in n`, [FolNaturalDef](../fol/syntax.miz#L192-L204)
  gives transitivity of i. Transitivity of n gives i ⊆ n. Inclusion transfers
  transitivity and irreflexivity for each member and comparability for each
  pair. For nonempty A ⊆ i, every object of A belongs to i and hence n.
  The [two clause lemmas](natural_extrema.miz#L22-L30) supply both extrema
  of the same A. The witness j = i reassembles all four clauses.
- **PlanNaturalPredecessor.** For a nonzero natural n, `PlanNaturalSelfMaximum`
  gives a set member above every other member. Following the
  [separation pattern](../../checker/rup_transition.miz#L8596-L8616),
  `LibInhabitedDef` names existence of a set member and private `LibMaximaDef`
  separates the greatest members of n. The equality z = i supplies a set
  as the right operand of membership. For any such m, the first theorem
  gives naturalness and [PlanGreatestMemberSuccessorLaw](natural_successor_law.miz#L12)
  gives the equivalence for every object, named by `LibSuccessorShapeDef`.
  The same m witnesses `m in n & fol_successor(m, n)` by
  [FolSuccessorDef](../fol/syntax.miz#L206-L211). No maximality premise was added.

## Exact comparison scope

The [comparison collector](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3081-L3164)
rejects imported theorem citations. Each check linked the unchanged
`fol.syntax` and placed theorem dependencies in the entry itself.
The repository's three-import form is untested. No cross-module theorem
reuse is claimed. In the [bridge fixture](natural_predecessor_bridge.md),
construct `src/foundation/natural_predecessor.miz` by concatenating these bytes.

1. **Member.** Take `natural_extrema.miz` up to but excluding
   `theorem LibExtremaMinimum:`, then [lines 6–74](natural_predecessor.miz#L6-L74)
   including the final LF.
2. **Integration.** Take all of `natural_extrema.miz`, then everything after
   the import line of `natural_successor_law.miz` including the blank line,
   one LF, and [line 6 through EOF](natural_predecessor.miz#L6).

The fixed `imported` binary from the bridge ran offline on CPU with a 60 s
CPU limit and `timeout --signal=KILL 60s "$tool" foundation.natural_predecessor indexed`.
Each new entry ran once on 2026-12-25 UTC. Both loaded, passed comparison
Kernel schema 1 and reported zero release registration views, exit 0 and empty stderr.

| Entry | UTC start → end | Items / final index | Entry SHA-256 |
| --- | --- | --- | --- |
| Member | 15:26:03.019672 → 15:26:03.569048 | 65 / 64 | `0bc525fc090c9c6c020729c640e53e06bae395b75c71b685b08ac12d86144d56` |
| Integration | 15:29:07.741654 → 15:29:08.390048 | 75 / 74 | `2dc0f928939470a369247c73f0cfad9797b611c714d090c98df8c58d0896ddcc` |

The integration block cites rows 67, 69 and 70. The earlier results and
the included member proof receive no additional count. Independent audit
is pending. The [official pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 14 and 16)
was unchanged and unrun. The [predicate notation limitation](README.md#authority-and-reuse)
remains. No change to axioms, Kernel, TCB or qualification. No pilot execution,
R generation or P ⇒ R validation. #39 remains open and #188 awaits signature.
