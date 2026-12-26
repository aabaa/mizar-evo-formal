# Earlier child rows for compound VCs

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · SRC-07/v1 · unsigned author comparison

**One new supplemental proof, zero new original targets.**
[AlgVcJoinRows](algorithm_compound.miz#L119-L168) constructs a single
relation D for arbitrary set inputs, with no premise. The linked comparison
accepted this proof at index 73 of 74. The typed composition proofs stopped.

## What the construction supplies

Write each row in [AlgVcRowDef](algorithm_vcs.miz#L77-L81) order.
The proof takes the set of the three index–row pairs below.

| Index | Context | Command | Normal | Break | Continue | Precondition | Auxiliary set |
| ---: | --- | --- | --- | --- | --- | --- | --- |
| 0 | G | u | m | b | d | a | A |
| 1 | G | v | n | b | d | h | B |
| 2 | G | c | n | b | d | w | alg_union(A, B) |

Both 0 and 1 belong to 2. They witness the two original
[alg_vc_prior](algorithm_vcs.miz#L83-L87) judgments in D. The parent
lookup holds in that same D. For every object q, membership in the
parent's auxiliary set is equivalent to membership in A or B.
The proof requires neither disjoint sets nor distinct child codes.

The [two compound clauses](algorithm_vcs.miz#L107-L119) explain the free
parameters. These are mathematical instantiations of the table.

* For sequencing choose `c = alg_seq(u, v)`, `m = h` and `w = a`.
  The right child's precondition becomes the left child's normal continuation.
* For branching choose `c = alg_if(p, u, v)`, `m = n` and
  `w = fol_and(fol_imp(p, a), fol_imp(fol_not(p), h))`.
  Both branches keep the outer continuations.

For [A31](algorithm-fixtures.md#nondeterminism-completeness-and-refusal),
if a required code occurs only at 2 it has no witness in 2. If A is
empty and B contains q, dropping B loses q. If A and B both contain q,
the union retains it once. These are hand checks. Three in-memory edits
changed the accepted bytes by moving a witness to 2, dropping the right
membership alternative or replacing the parent's union with A. Only byte
identity was tested on those edits.

The choice of c and w is unrestricted in the checked lemma. Neither
`alg_vc_compound` nor `fol_sequence(D, fol_three)` is a conclusion.
The [step and reference rules](algorithm_vcs.miz#L142-L169) still need
valid children, command and formula formation, finite closed obligations,
the static gates, a complete sequence and the root sequent. No
[AlgGenerationExists](algorithm_lemmas.miz#L109-L113), scoped exit, frame,
loop, soundness or [package coverage](algorithm_package.miz#L8-L18)
result follows. No earlier update, restore or unwind proof is used or
recounted.

## Comparison input

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
[Language pin](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
Chapters 13 and 16 and [Chapter 20 §§20.2, 20.4–5, 20.13.3](algorithms.md#authority-and-bounded-fragment).
The [pin syntax limitation](algorithm-review.md) remains.
[Comparison processor #254](https://github.com/aabaa/mizar-evo/pull/254)
`8e2656332727cea9d1db689732bab06e8b6cd202` used the supplied prebuilt
`imported` and its built-in foundation. All original definitions are unchanged.

In the isolated vocab07 package retain Cargo.toml, Cargo.lock, empty
src/lib.rs and [formal/fol/syntax.miz lines 1–351](../fol/syntax.miz#L1-L351)
as src/fol/syntax.miz. Use only the [complete new entry](algorithm_compound.miz)
as src/source/algorithm_compound.miz alongside that prefix.
The following spans are exact, in zero-based half-open bytes.

| Formal input under formal/source | Original bytes | Entry bytes | Indexed items |
| --- | --- | --- | --- |
| algorithm_flow.miz L5 | [297,318) | [221,242) | syntax import, 0–54 |
| algorithms.miz L9–13 | [530,675) | [243,388) | union 55 |
| algorithms.miz L21–69 | [835,1716) | [389,1270) | tags 56–65 |
| algorithms.miz L145–155 | [3280,3585) | [1271,1576) | sequence and if 66–67 |
| algorithm_vcs.miz L8–19 | [433,717) | [1577,1861) | contract 68 |
| algorithm_vcs.miz L77–87 | [2826,3233) | [1862,2269) | row and prior 69–70 |
| algorithm_vcs.miz L107–119 | [4056,4656) | [2270,2870) | compound 71 |
| syntax.miz L275–279 | [4831,4993) | [2871,3033) | three-slot constructor 72 |

The proof cites FolTwoDef (2), FolValueDef (41), AlgUnionDef (55),
AlgVcPriorDef (70) and SrcSeq3Def (72). The row terms use 69.
Presence of 71 gives no proof of either typed introduction.

| Asset | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| FOL prefix | `587753de903b7a50c0776d541d4863e5a50fb20dcb27e2a99f135d0aea3d35b8` |
| 5,089-byte entry | `12741816e9e6d63ed01f9ab159da4ab1048ceacd45578b9b8a28c1438e1a20ec` |
| Case 01 stdout | `0e8b25eaa7c9054fc07f8af296652af90a0091a895615cc283ba42d289a3a594` |

From each separate package, offline with one Cargo job, one Rayon and
OpenMP thread and GPUs hidden, the command was

```sh
/usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.algorithm_compound indexed </dev/null
```

## Observations on 2026-12-26 UTC

| Case | Start–end UTC | Exit | Last observation |
| --- | --- | ---: | --- |
| 01 table | 20:05:55.112950–20:05:55.731939 | 0 | 74 collected, Kernel schema 1, steps 73, zero registration views, empty stderr |
| 02 typed sequence and branch introductions | 20:06:43.048940–20:06:43.505235 | 1 | Loaded, `checker.definition.operand_type` |
| 03 separate witnesses and typed citations | 20:07:13.355242–20:07:13.856863 | 1 | 80 collected, `kernel.theorem.unproved` |
| 04 explicit disjunction | 20:07:45.618486–20:07:46.063878 | 1 | Loaded, `checker.definition.operand_type`. Stopped |
| 05 earlier lookup at 2 iff lookup at 0 or 1 | 20:08:47.462778–20:08:47.918218 | 1 | 74 collected, `kernel.theorem.unproved` |
| 06 explicit pair and cases for 05 | 20:09:13.190455–20:09:13.674386 | 1 | 75 collected, `kernel.theorem.unproved`. Stopped |

Cases 02–04 kept the original typed predicate as the goal from the
corresponding earlier child judgments. Cases 05–06 concerned arbitrary D.
None of the diagnostics supplied a failing span or proof step. No proof
credit attaches to a failed package. The local author handoff in
`evidence/author` preserves all six distinct packages, source maps,
theorem ranges, hashes, commands, environments, UTC intervals and streams.
The supplied fixture and binary are shared inputs. Independent root audit
remains pending. No official-pin or local-only check, build, qualification,
Stage 2, Algorithm execution, R generation or P ⇒ R validation. No changes
to pins, Kernel, TCB, axioms or HOLD.
