# Fresh symbol reads and exact recovery

Local Draft for [Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39).
SRC-04/v1 over FOL-01, FOL-03 and LIB-01/v1. Unsigned author comparison.
All 15 [typed targets](definition_lemmas.miz) remain OPEN.

## Checked field laws

[The proof suffix](definition_extension.miz) adds four proofs and two private
predicates. The two predicates name shared reads and the conjunction of
the original Put contract with the exact row and shared-read laws.
No existing definition or statement changed.

| Index in case 14 | Theorem | Result |
| --- | --- | --- |
| 171 | [DefFreshRows](definition_extension.miz#L6-L46) | For any graph R on A and k outside A, reading x at i after writing v at k is equivalent to the old read or (i = k and x = v). Neither finiteness nor i ∈ A is required. |
| 174 | [DefGrow](definition_extension.miz#L48-L122) | For a finite map and fresh k, the concrete graph lib_write on lib_adjoin(A,k) satisfies lib_put, that same equivalence and a shared value witness for every old key. |
| 175 | [DefSingletonPredicate](definition_extension.miz#L124-L184) | For x ∈ D the singleton containing the length-one tuple [x] is a valid unary predicate extension on D and contains [x]. |
| 176 | [DefRecoverGraph](definition_extension.miz#L186-L256) | For every finite map and every k,v, lib_remove of k from the concrete write has the original graph and domain as outputs **iff** k was fresh. This includes overwrites by the same value. |

The write first separates retained rows, then adjoins the new pair.
Pair decoding gives the two alternatives. Graph lookup puts every old
read in A, excluding collision. Totality supplies the common value at
each old key. For recovery, deleting k must exclude k from the result
domain. Conversely, freshness makes the remaining keys exactly A over
all objects, and the retained reads give the original graph as a witness.
The unary tuple proof checks every coordinate against D using PilotSingleRow.

### Connection to the declaration

For the predicate arm of [DefSignatureDef](definitions.miz#L62-L78), take
A = S.predicates and k = D.symbol. The declaration supplies freshness.
[FolSignatureDef](../fol/syntax.miz#L261-L275) supplies finiteness and
the arity graph. [FolInterpretationDef](../fol/semantics.miz#L41-L52)
supplies the predicate graph over the same keys. Thus the two old
maps satisfy the [finite map condition](../foundation/collections.miz#L89-L93).
Apply DefGrow separately with the arity graph and value fol_one, and
with the predicate graph and any table T. The latter common value is
exactly the predicate-table clause of [DefReductDef](definitions.miz#L277-L286).
The choice of T cannot change an old read. DefRecoverGraph applies to
either write. These field instantiations are a hand argument.

The singleton demonstrates a nonempty table. A particular definiens may
require a different extension. The checked results do not identify T
with old formula truth, construct a typed signature or model, establish
the defining axiom or transfer evaluation or satisfaction.

[PR #275](https://github.com/aabaa/mizar-evo-formal/pull/275) checked the
empty obligation graph. Its lookup and signature drafts supply no proof
here. [#216](https://github.com/aabaa/mizar-evo-formal/pull/216) already
proved finite Put, including guarded retention. [#246](https://github.com/aabaa/mizar-evo-formal/pull/246)
extended assignments. [#287](https://github.com/aabaa/mizar-evo-formal/pull/287)
preserved operand reads for translation. Reused rows receive no new credit.

## Reproduction and stops

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
[Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, especially
[§§9.1, 9.4–5 and 16.9](definitions.md#authority-and-selected-fragment).
The supplied [comparison #254](https://github.com/aabaa/mizar-evo/pull/254)
metadata identifies processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
The local definition-extension-research archive retains the historical
probe source, build metadata, lock, prior package, each complete assembled
package, candidate, driver, byte mapping, argv, environment, UTC, exit,
raw streams and hashes. Root audit and Draft review pending.

Case 14 uses the #287 prior edition 2026 package. Preserve all files except
the entry src/fol/binding_finite_leaves.miz. Concatenate these inclusive
ranges in order with one extra LF between slices. U denotes the prior entry.

| Provider | Lines |
| --- | --- |
| U | 1–706, 1280–1302, 2356–2408, 2932–3477, 3680–4117 |
| formal/fol/semantics.miz | 8–13, 26–31 |
| formal/source/definitions.miz | 56–60 |
| formal/source/syntax.miz | 263–267 |
| tests/parsing/subsettrans/singleton.miz | 23–189 |
| U | 924–927 |
| #246 model_assignment_extension.miz | 1130–1168 |
| formal/source/definition_extension.miz | 1–256 |

From the saved package, using the exact environment in result.json
(offline, single worker), the command was

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_finite_leaves indexed </dev/null
```

2026-12-26 18:18:39.827680–18:18:42.272824 UTC. Exit 0, 177 collected,
Kernel schema 1, zero registration views, empty stderr. Each new proof
has indexed steps. No standalone or official-pin check, solver, build,
pilot execution, R generation or P ⇒ R validation. HOLD unchanged.

| SHA-256 input or output | Digest |
| --- | --- |
| IMPORTED | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| U | `56caff6ac0fe72d6a367b4289d8e008de2da52a164b8caa771d7f6e326cb99b7` |
| #246 source | `3957f1337b101d4b6f841258f927f63ebfdf6c0ece62621f45e0b27b02fedf6c` |
| Suffix | `7a2307f2cc9d9fe0a7ba77de4f6179ea1e91bc911610c68b08bc26b5db7a16ac` |
| Entry | `87f0af73d71736810361260156ade1158ee40fa5cf46e5bd79cc20f3af349515` |
| Stdout | `6fea431a86e49b2712c9f128d04d6f533b4f8bbdf24027fc4cbc9d8f889eb9c9` |

Of 18 distinct packages, 02, 04, 09 and 14 passed with overlapping
prefixes. Count only 14. Case 01 stopped at
`subset.source.unsupported_or_inconsistent` before an explicit witness
was introduced. Case 03 returned `kernel.theorem.unproved` before the
shared existential was named. The following routes each stopped after
the repair returned the same Kernel diagnostic. It identifies no failing
leaf. None of those continuations is in the checked suffix.

| Attempts | Unproved step |
| --- | --- |
| 05–06 | Every matched arity and interpretation read after both writes meets the predicate extension condition. |
| 07–08 | All-object def_union of the old graph with the singleton pair for lib_write. |
| 10–11 | One existential constructs the paired graphs and an inhabited unary table from the old field clauses. |
| 12–13 | Transfer the atom membership test after quantifying out its table witness. |

Each negative control collected 177 and exited 1 at
`kernel.theorem.unproved`. Hand counterexamples follow.

* 15 drops freshness. Overwriting the only row with a different value loses the old read.
* 16 asks for sharing on the enlarged domain. From an empty map the new key has no old value.
* 17 takes x outside D. The tuple at zero then reads a value outside D.
* 18 reverses the freshness test. Deleting the only newly added key from an initially empty map recovers that map.
