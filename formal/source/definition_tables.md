# Interpretation tables for old symbols

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39), M, local candidate 1.
Unsigned author comparison for independent root audit. **Every nonempty
set-coded domain admits a total nullary function table.** Case 11 also
checks a construction of an inhabited predicate extension at a successor
arity given an argument tuple and one more domain value. All 15
[original SRC-04 targets](definition_lemmas.miz) remain open.

## Proof coverage

The [proof suffix](definition_tables.miz) uses the existing FOL-01,
FOL-03 and SRC-01 definitions. The sole new definition, private
`def_has_constant` at index 183, names the exact existential in the
last theorem. No existing definition or theorem changed. No open theorem
was imported. Indices refer to the linked comparison entry.

| Index | Checked result |
| --- | --- |
| 180 | [DefTupleRead](definition_tables.miz#L3-L36) recovers v ∈ D from any read of an n-tuple over D. Graph lookup establishes the key guard. |
| 181 | [DefTupleAdjoin](definition_tables.miz#L40-L144) takes an n-tuple a, a successor m of n and y ∈ D. It constructs b by adjoining the pair (n,y), proves that b is an m-tuple and that {b} is a predicate extension containing b. For **every** i,v, b reads v at i iff a reads v there or i = n and v = y. |
| 182 | [DefConstantTable](definition_tables.miz#L148-L229) proves that for any x ∈ D, [src_seq1(x)](syntax.miz#L263-L267) satisfies the entire [function table definition](../fol/semantics.miz#L15-L24) at fol_zero. A read at a with value v occurs iff a = fol_zero and v = x. |
| 184 | [DefConstantExists](definition_tables.miz#L239-L288) supplies x ∈ D, that table and its actual read from only fol_set_members(D) and D ≠ fol_zero. D can be infinite. |

The constant construction uses the fact that the only graph on the
empty domain is empty. Every admissible argument is therefore the key
zero of the one-row graph. Graph totality and functionality at that
key give the two lookup obligations. The shape proof checks **all**
objects in the table. In 181 the operation is an append at the far end.
It leaves old tuple indices unchanged and does not implement binder push.

## Connection to SRC-04 by hand

[DefSignatureDef](definitions.miz#L62-L78) introduces a unary symbol.
Constants and binary predicates may already occur in the old signature.
For example, [the FOL fixture](../fol/semantics_examples.miz#L19-L50)
uses the constant table of 182 at x = 0. For x,y ∈ D, the unary table
in [#289](https://github.com/aabaa/mizar-evo-formal/pull/289) contains
the tuple [x]. Taking n = fol_one and m = fol_two in 181 gives the
singleton relation containing [x,y]. By the displayed pair codes this
tuple has the rows of [src_seq2](syntax.miz#L269-L273) and of the
assignment in [DefRelationHoldsDef](definitions.miz#L298-L305).
The specialization, code equality and assignment judgment have no
mechanical credit here.

For an old symbol, [DefReductDef](definitions.miz#L277-L286) supplies
a common table V. Functionality of each [interpretation graph](../fol/semantics.miz#L41-L52)
forces any table read at that symbol to equal V. Thus if V is the
constant table above, both sides have exactly its empty-tuple read.
This argument assumes the reduct. The checked equivalence in 181
concerns tuple coordinates only. No old-symbol map equivalence, typed
reduct, defining axiom, model expansion, old-formula preservation or
total positive-arity function construction was checked.

## Reproduction

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
[Spec pin](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
See [FOL-03 authority](../fol/semantics.md#authority-and-assumptions)
and [SRC-04/v1](definitions.md#authority-and-selected-fragment), especially
§§9.1, 10.3, 16.1 and 16.9. The parenthesized predicate extension remains
outside the pinned grammar. The supplied #289 report identifies comparison
[processor #254](https://github.com/aabaa/mizar-evo/pull/254) as
`8e2656332727cea9d1db689732bab06e8b6cd202`. The supplied executable was
hash-checked before and after every invocation. No rebuild or pin check.

First verified saved #289 case 14-restrict by hashes, source ranges,
the 177 indexed rows and the four proof step hashes. The first 65,192
bytes and the final 8,339 bytes reconstruct the saved entry exactly.
No prior input was executed. Use that edition 2026 package unchanged
except for src/fol/binding_finite_leaves.miz. To reconstruct case 11,
concatenate these byte-preserving slices with one extra LF between
successive slices. Line ranges are inclusive. Prior files below are
relative to `evidence/prior/extension/author/14-restrict/`.

| Source | Lines | Entry byte offset |
| --- | --- | ---: |
| Prior package/src/fol/binding_finite_leaves.miz | 1–2266 | 0 |
| Prior source/model_assignment_extension.miz | 458–486 | 73532 |
| [formal/fol/semantics.miz](../fol/semantics.miz#L15-L24) | 15–24 | 74328 |
| Prior source/model_table.miz | 867–872 | 74749 |
| [formal/source/definition_tables.miz](definition_tables.miz) | 1–288 | 74967 |

Run directory was the assembled package. The environment was identical
to the saved case 14 environment, offline and single worker. IMPORTED
denotes the absolute path to `evidence/prior/imported`.

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_finite_leaves indexed </dev/null
```

Case 11 ran 2026-12-26 20:55:54.108831–20:55:56.312565 UTC. Exit 0,
185 collected, Kernel schema 1, zero registration views, empty stderr.
Only the four new proofs count. The original entry, ModelZeroGraph and
ModelLookupDef are reused. No standalone suffix check, solver, semantic
or pilot execution, R generation or P ⇒ R validation. No change to
Kernel, axioms, TCB, imports in the project, binding, activation or HOLD.

| SHA-256 | Digest |
| --- | --- |
| IMPORTED | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Prior entry | `87f0af73d71736810361260156ade1158ee40fa5cf46e5bd79cc20f3af349515` |
| Suffix | `78bdee7915e4df2dd7b1e48674e1aef8507c620e8aaa05873e231a1c73c8bed3` |
| Entry | `217bfede087221c6df99be119810441fceac5a3baab9708fe2f8971db6fb1fbe` |
| Stdout | `e359c8bfed42b1f06e315a84ba988f42a5d3dbb3dec8c0f1b173002a0e536b5b` |

## Stops and controls

The shared audit workspace retains `evidence/binary/` with prior checks,
drivers, attempts.tsv, theorems.tsv and all 15 distinct new cases.
Each has the full package, candidate, source map, start and result JSON,
streams and hashes. Cases 03, 07 and 11 passed with overlapping proofs.
The others exited 1. Intake denotes `subset.source.unsupported_or_inconsistent`.
Unproved denotes `kernel.theorem.unproved`, which identifies no failing leaf.

| Cases | Observation |
| --- | --- |
| 01 | Direct src_seq2 sequence and read proof unproved. |
| 02–03 | Tuple append unproved, then checked with explicit graph lookup and range witnesses. |
| 04–05 | Binary specialization stopped at intake, including after separating the ordinal proof. |
| 06–07 | Direct constant proof unproved, then checked by reducing totality to lookup on fol_one. |
| 08–09 | Induction to produce a singleton extension at every natural arity unproved, including with the full invariant carried through the step. |
| 10–11 | Domain existence unproved, then checked with direct singleton membership for the read. |
| 12–13 | Old-symbol equivalence stopped at intake, including in a separate suffix also seeking key inclusion. |

Both invalid controls collected 185 and were unproved. Case 14 changes
x ∈ D to x ∉ D in 182 and its assumption. With D = {0}, x = 1 the
only result violates the range condition. Case 15 deletes the old-read
alternative from 181's conclusion. Appending 0 to [0] still reads 0
at index 0, which differs from the last index 1. These counterexamples
are hand arguments. The refusals alone establish no counterexample.
