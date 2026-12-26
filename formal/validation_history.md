# A conjunction history for a fixed premise listing

[Formal #56](https://github.com/aabaa/mizar-evo-formal/issues/56) · TR-05/v1 · SRC-06/v1 · LIB-01/v1 · unsigned author comparison

**[TvAllPrefixes](validation_history.miz#L488-L548) constructs a history
for every prefix of any given sequence, including its full length.**
Eight new theorems passed together in a linked excerpt. All eleven
[original targets](validation_lemmas.miz) remain open.

## Exact result

Assume just `fol_sequence(R,m)`. For every k in m or equal to m, there
exist H, s and c with the following properties.

* `fol_successor(k,s)` and `fol_sequence(H,s)` hold.
* H stores Not(False) at zero and c at k.
* For every i in k there are j, a, b with `fol_successor(i,j)`,
  R[i] = a, H[i] = b and H[j] = And(b,a). Reads denote
  [fol_value](fol/syntax.miz#L213-L235).

This expands the private predicates in the [fragment](validation_history.miz)
and the existing `pilot_succ(m)`, whose members are precisely m and
its elements. The witnesses are inside the quantifier over k. This
supplies no single family of histories, uniqueness or ordering of a set.
No output graph, endpoint, induction hypothesis or signedness test is a
premise. For example the full history for R = [a,a] has three positions
with values T, And(T,a), And(And(T,a),a), where T = Not(False).
This is a hand instance with a repeated premise.

| Indexed rows in 05 | Construction |
| --- | --- |
| [166–167](validation_history.miz#L24-L124) | Preserve both stored reads for each earlier step. At i = n use j = m, the actual R[n] and the old endpoint. Only H grows. |
| [169](validation_history.miz#L135-L197) | Prove [lib_append](foundation/collections.miz#L47-L55) and the next history for the same output, using the existing push at m. Its domain is the successor of m. |
| [171–172](validation_history.miz#L205-L286) | Identify the old history length with the next prefix length by successor uniqueness. Totality of R supplies the premise at the next position. |
| [174–176](validation_history.miz#L288-L548) | Separate the failing lengths inside the successor domain. The seed uses a single push of T. A failing length must have a predecessor, which must also fail by row 172. The minimum clause of naturalness excludes this descent. |

Five private predicates name the row, its existential witnesses, all
steps, the history and its existence. The private separation
`tv_missing` only collects candidate failures for the induction. It
constructs no new sequence or formula representation. The singleton
membership guards used to distinguish existential variables hold for
every set. No public definitions changed.

## Application and limit

For [TrConjunctionDef](source/translation.miz#L118-L130), choose the very
E,n of its enumeration. The theorem applies with R = E and m = k = n,
so the supplied enumeration and its exact image are undisturbed. A
different enumeration of the same premise set could change the code.
The result constructs the structural part of H. The typed tests on
each a and on c remain obligations. The comparison loaded the three
original translation definitions at 115–117. The proof does not cite
them as a source of well-formedness.

In particular, [TvStageSequentClosure](validation_lemmas.miz#L52-L59)
fixes **q**. Constructing some c does not identify it with the c inside
an arbitrary witness for q. One must retain that c and the whole
Imp(c,p), establish formation at the other signature and transport the
[closing steps](source/translation.miz#L132-L155) with exactly the same G,
enumeration, no-repeat condition, `fol_close` witnesses and final sentence.
No binder history or reverse validity inference follows. The
[ledger](source/staged_origins.miz#L129-L158) supplies an existential
old-stage sequent, without identifying that arbitrary q. Background
admission and semantic transfer remain separate.

[PR #266](https://github.com/aabaa/mizar-evo-formal/pull/266) at
`510c3c9d` concerns row and projection laws. [#279](https://github.com/aabaa/mizar-evo-formal/pull/279)
at `743fcd3c` constructed stationary histories and background subsets.
[#281](https://github.com/aabaa/mizar-evo-formal/pull/281) at `a076136b`
constructed the paired basis graph. Their stopped selector, background,
signature and seven-witness routes were left untouched. The prior #39
registration construction allowed a new listing of signed facts at each
prefix. Here E itself stays fixed and its entries are used directly.
The append and descent proofs adapt that work. No prior result is counted.

## Reproduction and stops

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification pin](../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`, including the
[functor](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [proof](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
rules. Predicate parentheses remain pending. Only the prebuilt
[#254 comparator](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
ran, imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
The shared binary, probe and fixture snapshot are trust assumptions.

Use the 10-stationary package from #279 with its Cargo files, lib.rs and
all providers byte-identical. Replace only the entry and add the original
full foundation/collections.miz provider under src. For src/validation_history.miz
start with these imports and one blank line.

```text
import .fol.syntax, .fol.binding;
import .source.syntax as SrcSyntax, .source.translation, .source.proof_obligations;
import .foundation.integers, .foundation.collections;
```

Append [source/parsing 46–223](source/parsing.miz#L46-L223), one blank
line, then lines 13–20, 229–699, 821–833, 1142–1438, 1681–1922 and
2204–2248 of the preserved #39 08-descent entry
`prior/registration_conjunction.miz` (SHA-256
`1749252e7fed223609dcb9b74d62b70e68752cf054782e6b38ad61d768dfcb1d`).
Append the complete [new fragment](validation_history.miz). All intervals
are inclusive with LF. Entry 05 SHA-256
`31eb9a3b7251ca9be073863906915533047b07efd9765d7a1b7db638a5d5f5e4`.
From each fresh package the command was

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" validation_history indexed </dev/null
```

Three of 15 distinct inputs exited 0 with Kernel schema 1, zero release
registration views and empty stderr. Only 05 counts. All stops exited 1.
U means `kernel.theorem.unproved` without a reported leaf. Intake means
`subset.source.unsupported_or_inconsistent`. Counts include dependencies.

| Trials | Scope and results in order |
| --- | --- |
| 01–03 | Step proofs passed 168. Append and position stopped at intake. Explicit output and index witnesses passed 173. The [collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4018-L4026) requires a take in each block proof. |
| 04–05 | Prefix descent U 177. Specializing the singleton law and separating the seed reads and steps passed 177. |
| 06–07 | From finite A alone, choose E,n and build the history. Direct and named conclusions U 179 and U 180. Both included TvFixedHistory. Neither that separate specialization nor the finite wrapper has individual credit. |
| 08–09 | Exact singleton coverage, no repeats and finiteness, then explicit key equations. Both U 178. No singleton closure claim. |
| 10–11 | Recover the next read at specified coordinates from a step, then group the coordinates in a row. Both U 178. Agreement between independently supplied histories remains open. |
| 12–13 | Reverse the new endpoint operands or require append at the listing length. Both U 177. |
| 14–15 | Allow one extra prefix. Changing the statement alone stopped at intake. Matching the proof's key assumption reached U 177. Only 15 counts as a Kernel control for this case. |

For 12 use the first step with a = 0. The initial T is nonempty,
so exchanging the two operands changes the pair. For 13 the initial
history already has length one, while the first listing index is zero.
For 15 use a one-entry listing. A second step would require a nonexistent
read at one. These are hand counterexamples. Rejection alone proves none.

The separate author archive includes all 15 packages, stopped candidates,
source spans, hashes, argv, environment, UTC intervals, exits and raw
streams. From the checkout `python3 ../evidence/research/verify.py`
checks the records without another comparison. Independent root audit and
Draft review remain pending. No standalone local or pin check, build,
solver, pilot or Checker execution, R generation, P ⇒ R validation,
qualification, Stage 2, Kernel, TCB, axiom, HOLD or release change.
