# An atomic truth table from selected term rows

Unsigned author comparison for [#39 B](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8088421850),
2026-12-26 UTC. FOL-03/v1 over FOL-01/v1 and LIB-01/v1. Formal parent
`68795b6589c4e0c7f2d21f28cbf9e7b0aafe1dfd` (#247), tree
`0d989ea0a3ef0947e73ec45c496f0496c2e95ce7`. The [independent rules and
language references](semantics.md#authority-and-assumptions) include the
predicate-parentheses caveat at pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The pin was unchanged and was not run.

**The comparison Kernel checked six new theorems.** The
[construction](model_atomic_tables.miz#L4-L17) separates a single set V
inside the supplied [exact carrier C](model_evaluation.miz#L46-L57).
Fix the predicate extension T and the child index sequence R before
varying the environment. For each pair (g,b), put

```text
r(g,b) = model_arguments(D,R,H,i,g,b,n)
(g,b) in V  iff  (g,b) in C and r(g,b) in T.
```

No other truth clause is consulted. D, the carrier and the tables may be
infinite. The same `eval_space(D,G,d,C)` interface is used by
[#255's carrier construction](https://github.com/aabaa/mizar-evo-formal/blob/cc2b513dd80d7fff6c0f71c4fa5288c3fddb7ac6/formal/fol/model_carrier.md)
and the quantifier tables at `ef6bad2563b9f58a546d0c0dd0c8405b05c8f99c`.
Here C is given. No cover or quantifier result is required.

## Checked implications

* [192–194](model_atomic_tables.miz#L13-L82) give the pair law, construct
  V with `fol_semantic_table(D,G,d,fol_one,V)` and replace pair membership
  in C by `fol_environment(D,G,d,g,b)`. Shape excludes junk objects.
  These laws work for arbitrary sets R and T. Outside C the pair is absent,
  so [the formula read](model_table.miz#L99-L182) gives zero there without
  establishing a valid environment.
* [195](model_atomic_tables.miz#L85-L152) takes the least matching indices
  `model_indices(E,i,d,a,n)`. The [children](model_environments.miz#L299-L303)
  supply a sequence a of length n and a strict prior for every position.
  [Earlier storage](model_environments.miz#L399-L417) requires H of length i
  and a valid term table at each earlier depth-d term judgement. At any
  valid environment, [ModelConstructArguments](model_environments.miz#L1179)
  (142) gives `fol_semantic_args` for exactly r(g,b). The one read is
  equivalent to r(g,b) in T and the zero read to its absence. No current
  row, trace, duplicate agreement or positive arity is assumed.
* [196–197](model_atomic_tables.miz#L154-L225) recover environment validity
  from table membership. With the same children and storage, t = fol_atom(p,a),
  `fol_value(P,p,T)` and `fol_predicate_extension(D,n,T)`, the proof
  takes p, a, n, r(g,b), T in the [original atomic disjunct](semantics.miz#L138-L140).
  Its body matches the private `atomic_matrix` byte for byte after removing
  the enclosing parentheses and substituting D for M.domain and P for
  M.predicate_values. The extension guard records the interpretation
  requirement. The introduction itself uses the lookup and membership.
* [198](model_atomic_tables.miz#L227-L316) compares V with **any supplied**
  `fol_semantic_args(D,F,J,k,d,g,b,a,n,s)` and `fol_value(P,p,W)` at
  the same valid environment, symbol, list and length. Require the same
  construction data, `fol_graph(P,A)`, `fol_value(P,p,T)` and the
  [local agreement hypothesis](https://github.com/aabaa/mizar-evo-formal/blob/cc2b513dd80d7fff6c0f71c4fa5288c3fddb7ac6/formal/fol/model_agreement.miz#L4-L9).
  For each term, any sort-zero prior read before i in (E,H) and any
  before k in (F,J) at this d,g,b must agree. ModelSemanticArgsAgreement
  (190) gives r(g,b) = s. PlanGraphLookup (185) gives T = W. Thus
  **(g,b) in V iff s in W** even across different prefixes. The comparison
  requires no extension shape to prove these equalities.

For duplicate occurrences take F = E, J = H and k = i. Agreement then
compares every two matching earlier reads, including distinct rows.
Informally, for fixed p,a,n this gives equivalence to the existential
search over s,W. On a hit use the constructed r and T. Conversely apply
198 to the witnesses of any hit. Without agreement, a different earlier
row could put a tuple in T when the selected one falls outside.

**Limits.** The packaged existential equivalence and recovery of p,a,n
from arbitrary syntax witnesses remain unchecked. No equivalence to the
full five-witness `atomic_matrix` or to [eval_extension](model_evaluation.miz#L6-L44)
is claimed. The latter also needs exclusion of other constructors.
Deriving the premises from typed interpretations and earlier steps,
constructing and extending histories, and proving agreement by induction
remain open. No original target closed, including [ModelTraceExists and
ModelValueExistsUnique](semantics_lemmas.miz#L12-L28). No typed theorem,
semantic or pilot execution, R generation or P ⇒ R validation. No upstream,
original source, type, admission, Kernel, axiom, TCB or HOLD change.
Independent root audit remains pending.

## Exact comparison input

Use [#247 attempt 31](model_evaluation.md#portable-assembly-and-comparison)
with Cargo.toml, Cargo.lock, empty src/lib.rs and complete src/fol/syntax.miz
unchanged. Replace the entry by src/fol/model_atomic_tables.miz. Concatenate
the following inclusive ranges verbatim with one empty line between ranges
and retain the final LF. Paths are relative to formal/fol at the parent
except for the linked #233 source and the new suffix.

| Input | Lines | Entry lines | Zero-based items |
| --- | --- | --- | --- |
| #247 assembled model_evaluation.miz | 1–2841 | 1–2841 | 0–176 |
| semantics.miz | 26–31 | 2843–2848 | 177 |
| model_push.miz | 5–157 | 2850–3002 | 178–182 |
| model_table.miz | 548–552 | 3004–3008 | 183 |
| ../foundation/collection_lemmas.miz | 148–188 | 3010–3050 | 184–185 |
| [model_agreement.miz at #255](https://github.com/aabaa/mizar-evo-formal/blob/cc2b513dd80d7fff6c0f71c4fa5288c3fddb7ac6/formal/fol/model_agreement.miz) | 1–230 | 3052–3281 | 186–190 |
| model_atomic_tables.miz | 1–316 | 3283–3598 | 191–198 |

| Input or output | SHA-256 |
| --- | --- |
| #247 entry | `19b2bb4588d86a472eb5bc63eec38150583a1f73b0e8d62c594d25cfb5a0642a` |
| #233 source, complete file | `84b546642095ebc07160a31a231e4c7554c8ac01eb6fde47aa5fb710a843d37a` |
| New suffix | `2b70d58cb825844b5e4c6439d5305bf7cae77c3d983e229483c5efb0de0411f3` |
| Attempt 11 entry, 129628 bytes | `31cfddf4a41a9acd698d7d63da2b2c886cc3c0d1137877ed5e5ca3790581ed76` |
| Existing imported comparator | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Attempt 11 stdout | `1f4e773fdd13b063c41f678e90f27403f41f4243194ad0ff580842b346ed493e` |

From the scratch package, PROBE was the existing imported binary at
[6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567).

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_atomic_tables indexed </dev/null
```

**11, 13:10:34.126031–13:10:36.595497 UTC, exit 0.** Loaded and collected
199 items, Kernel schema 1, registration views 0, empty stderr.
Syntax was linked (0–59). The remaining sources were checked locally
in the assembled entry. No standalone suffix check, full typed import,
rebuild or reuse of proof artifacts.

## Attempts and controls

The unsigned evidence directory contains 17 distinct packages with
range maps, before/after hashes, UTC times, argv, environment, exits, raw
streams, indexed rows on success and control diffs. Passes 01, 03, 05 and
11 overlap. Only 11 is counted. 02 and 04 failed before splitting the
bit proofs and introducing the matrix explicitly. Attempts 06–07 at
syntax inversion and 08–09 at existential search stopped after repeated
`kernel.theorem.unproved`. The direct use of ModelAtomAgreement in 10
also failed. Attempt 11 proved the two equalities separately. The probe
gives no failing line or countermodel.

Controls 12–15 and 17 each collected 199 and exited 1 with
`kernel.theorem.unproved`. Control 16 changed only the header of 198,
leaving a mismatched assumption. It exited 1 at
`subset.source.unsupported_or_inconsistent` and gives no Kernel evidence.

| Control | Change to 11 | Boundary |
| --- | --- | --- |
| 12 | Drop C from 192 | A tuple can belong to T at a key outside C. |
| 13 | Remove negation in the zero test in 195 | A hit reads one. |
| 14 | Take P in place of T in 197 | The graph need not be its value at p. |
| 15 | Compare the first prefix only with itself in 198 | An unrelated second prefix can supply a different term value. |
| 17 | Read W at a instead of p in both statement and assumption of 198 | Graph functionality compares values only at the same key. |
