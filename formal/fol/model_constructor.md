# Atomic choices under strict inputs and construction of formula priors

Unsigned author comparison for [#39 B](https://github.com/aabaa/mizar-evo-formal/issues/39),
2026-12-26 UTC. FOL-03/v1 over FOL-01/v1 and LIB-01/v1, Formal #260
`6d7f9b5e8c597bfe5c97ff868b54b8c11dbc3aeb`, tree
`0ee0f3a086e48f64d37d249361ae40db60cc97fd`. The [grammar references,
set assumptions and predicate-parentheses caveat](semantics.md#authority-and-assumptions)
apply at unchanged pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The pin was not run.

**The comparison Kernel checked 12 new theorems.** At the same atom,
two independently supplied argument and interpretation lookups give
the same truth test under [#260's strict inputs](model_induction.miz#L106-L114).
The result includes absence from the predicate extension. A separate
construction gives a prior read of either bit after writing the full
projected truth set. [ModelRowRuleDef](model_induction.miz#L210-L219),
[ModelTraceExists and ModelValueExistsUnique](semantics_lemmas.miz#L12-L28)
remain open.

## Two choices for the same atom

[ModelAtomicChoices](model_constructor.miz#L715) (297, zero based) takes
`model_inputs(D,G,E,H,i,F,J,k)`, one valid d,g,b and an interpretation
graph P on A. Consider two candidates for the [atomic disjunct](semantics.miz#L138-L140)
before testing membership.

| Supplied data | Left | Right |
| --- | --- | --- |
| Syntax | t = fol_atom(p,a) | t = fol_atom(q,c) |
| Graph lookup | P(p) = T | P(q) = W |
| Semantic argument search at g,b | (E,H) before i, list a, length n, tuple r | (F,J) before k, list c, length m, tuple s |

Both searches include the sequence condition by [FolSemanticArgsDef](semantics.miz#L113-L120).
The conclusion is **p = q, a = c, n = m, r = s, T = W** and both
`r in T iff s in W` and `not r in T iff not s in W`. No history length,
common occurrence number, carrier, or successful membership test is a
premise. D and all tables can be infinite.

1. [ModelAtomicCode](model_constructor.miz#L501) (295) compares an atom
   with any tagged pair having a pair payload. Two applications of the
   library pair code recover the tag, then the symbol and list. Applying
   this to the second atom uses FolAtomDef (25).
2. [ModelArgumentLength](model_constructor.miz#L475) (294) applies
   [PcSequenceLengthUnique](../source/parsing.miz#L3275) (261) to the same
   list. This recovers the independently bound arity even for an empty list.
3. [The guarded specialization](model_constructor.miz#L733-L752) of
   ModelInputsDef (235) at d,g,b,t supplies agreement of the strict term
   priors. ModelSemanticArgsAgreement (190) compares the tuples position
   by position. PlanGraphLookup (185) identifies T and W at the recovered
   symbol. These six direct citations of 297 are 25, 185, 190, 235, 294, 295.
   Following the recorded block citations of all twelve proofs reaches
   none of 241–249. In particular the row rule, the induction conclusion
   and its consequences supply no agreement here.

[ModelAtomicCompetitor](model_constructor.miz#L552) (296) instead builds
the left tuple with [ModelConstructArguments](model_environments.miz#L1179)
and fixes V to [#259's atomic table](model_atomic_tables.miz#L4-L17).
It needs the exact carrier C, a valid environment, left syntax children,
earlier term storage with H of length i, the strict term comparison at
d,g,b and both P lookups. The right side may choose q,c,m,s,W independently
subject to the shared atom and its own argument and lookup conditions.
The proof recovers the same five equalities, then uses ModelAtomicLookup
(194), sort separation and FolTableValueDef. At this pair V contains
the key and reads one exactly when s belongs to W. It reads zero exactly
when s is absent. [#259](model_atomic_tables.md) supplied a common symbol,
list and length. The construction still needs C.

## Strict children and finite history construction

* [285 and 289](model_constructor.miz#L236) remove a formula coverage
  premise. [ModelChildCoverage](model_constructor.miz#L4) takes j from
  the syntax prior and finds its table by graph totality since j is in
  the cut and the cut is contained in the sequence length. For one
  supplied left prior x and strict formula row agreement at d,p,g,b,
  ModelRightSearch proves that the right prior for y holds **iff x = y**.
  The right syntax prior and history sequence suffice for availability.
  ModelFormulaOccurrenceAgreement (213) compares every right witness,
  including duplicates. No premise compares the parents.
* [286–288](model_constructor.miz#L50-L232) use the concrete graph
  `pilot_push(H,n,V)` and length `pilot_succ(n)`. For H of length n,
  ModelNextHistory retains the named witnesses in the [append argument](model_prior.miz#L1042).
  It proves the new sequence, successor, lookup, exact append and
  [stability](model_prior.miz#L925-L934) of priors and tuples through
  cut n. ModelWrittenPrior takes the actual index n and V at the next cut.
  This last introduction needs only the syntax and table reads.
* ModelConstructedChild fixes V to
  `eval_extension(D,P,E,H,n,d,t,C)` given an exact C, a valid pair and
  the formula judgement at n. Success of the **whole** projected clause
  in H gives a one prior in the extended graph, failure gives a zero
  prior there. The set expression is independent of g,b. Its shape
  follows separately from [EvalExtensionExists](model_evaluation.miz#L59).
  The implications allow other prior witnesses. This does not prove the
  semantic step with the clause evaluated in the extended history.
* [290](model_constructor.miz#L315) recovers the tag and operand of
  `fol_not(p)` from equality with any pair. [291–293](model_constructor.miz#L344-L472)
  construct the binary disjunct for a true left disjunct, a false
  antecedent, or a true right disjunct or consequent. The other operand
  still needs a read. Its strict syntax prior and the bounded sequence
  supply one by 285 and ModelCoveredFormulaRead (207).
  ModelBinaryHitDef is the sole new private definition. Its body matches
  [lines 146–152](semantics.miz#L146-L152) byte for byte after stripping
  the outer disjunction delimiters. It retains AND, both alternatives
  of OR and implication, and IFF. No converse or all-connective transfer
  is claimed.

## Remaining dependencies

For a matching pair of rows, [model_sources](model_induction.miz#L202-L209)
supplies the input premise of 297 at each right index. This application
is informal. The semantic steps still have to be aligned with the actual
syntax and history reads. For atoms one must obtain candidates on both
sides, eliminate arbitrary existential choices, exclude every other truth
disjunct and use both step biconditionals to compare the parent bits.
A missing candidate is different from a tuple outside an extension.
Constructor separation, the remaining term and formula cases and
the full local rule are open.

Trace construction also requires environment collection without a supplied
cover, term tables, preservation of entire steps through append and finite
induction. The [typed import limit](model_comparison.md#controls-and-limits)
remains. No original target closed. No original definition, API, axiom,
TCB, Kernel, pin, admission or HOLD change. No product, semantic or pilot
execution, R generation or P ⇒ R validation. Independent audit remains
with the parent.

## Reproduction of case 50

Keep the [#260 attempt 17 package](model_induction.md#reproduction-of-attempt-17)
and entry name. Append the following exact source spans to
`src/fol/model_induction.miz`, with one empty line between spans and
the final LF retained. The first row is the unchanged prefix.

| Source at the parent, except the new suffix | Inclusive lines | Entry lines |
| --- | --- | --- |
| Assembled #260 | 1–5401 | 1–5401 |
| [parsing.miz](../source/parsing.miz) | 46–56, 529–535, 3148–3300 | 5403–5413, 5415–5421, 5423–5575 |
| [model_prior.miz](model_prior.miz) | 5–13, 267–708, 743–1038 | 5577–5585, 5587–6028, 6030–6325 |
| [model_constructor.miz](model_constructor.miz) | 1–839 | 6327–7165 |

| SHA-256 input or output | Digest |
| --- | --- |
| #260 prefix | `2bf4110af7514fb7729879c238c85b88fbb94f73423ab3361cb6f3e372a74f72` |
| New source | `3b612cd1c82d87b141707b7a8da4085d1fc6e179bfa8ed728c432ef07ad28769` |
| Entry, 259137 bytes | `5850e69b23c239dec531c30cf94c0b9f4cd53910877774b3e6af84ebad08f8b9` |
| Existing imported probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Stdout | `4db70ac5a3973b073a96ccc4fcc1b0b97eb2af0582e65bf5709f9a39675ea64b` |

From the comparison package with PROBE pointing to the fixed binary at
[6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
the invocation was equivalent to

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_induction indexed </dev/null
```

**14:40:24.683163–14:40:30.224067 UTC, exit 0**, user 5.446058 s,
system 0.092153 s. Loaded and collected 298, Kernel schema 1, 107 block
step records, zero registration views, empty stderr. Full syntax was
linked (0–59). The rest was checked locally in the assembled entry.
No standalone check, rebuild or proof artifact reuse.

## Attempts and controls

The unsigned evidence contains 54 distinct inputs with exact source maps,
hashes before and after, argv, UTC, resource use, statuses, streams and
indexed successes. Seventeen passes overlap. Only 50 is counted.
01–04 stopped at intake and 15 had a missing block end corrected in 16.
The remaining refusals reached `kernel.theorem.unproved`.

* 05 proved arity recovery. 06–09 stopped on application outputs and
  judgement lookup. 10 proved coverage. 11–13 stopped on strict
  specialization for operands and pushes.
* 14 and 17 stopped on combined formula append. 16 fixed the concrete
  history. 18–23 gave separate cell, child and right search proofs in
  19, 21 and 22. Combining the written read and right search stopped.
* 24–35 gave the negation code in 25. A singleton helper in 27 was
  omitted when the tag chain stopped. Two negation witnesses, transfer
  into the full clause and simultaneous common-bit extraction stopped.
* 36 stopped at the whole truth clause. 37–38 and 41 proved binary
  witnesses. 39–40 and 42–43 stopped on cross-history binary transfer.
  44–48 recovered arity, fields, competitor bits and arbitrary atomic
  choices. 49 stopped with model_sources. 50 uses model_inputs directly.
* Controls 51–54 each collected 298 and exited 1. They swapped the second
  atom's symbol and list in 297, made the zero read require membership
  in 296, repeated the first syntax prior in place of the missing second
  operand in 292, or used the unextended graph in 287. The diagnostics
  identify neither a failing proof line nor a countermodel.
