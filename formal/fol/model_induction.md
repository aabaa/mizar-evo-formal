# Agreement by induction on the left history

Unsigned author comparison for [#39 B](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8088421850),
2026-12-26 UTC. FOL-03/v1 over FOL-01/v1 and LIB-01/v1, Formal parent
`234c394484f8388163fa446c5c937cfc9248f2de`, tree
`d320189897b88bc18e2da0eeb8336a5c089ab2b3`. The [language references and
predicate-parentheses caveat](semantics.md#authority-and-assumptions) apply
at unchanged pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`. The pin was not run.

**The comparison Kernel checked the induction and nine supporting or
consequent theorems.** [ModelSuppliedReads](model_induction.miz#L585)
identifies two supplied values of the same judgement at a valid environment.
The hypotheses are two histories with semantic steps and a **local
preservation rule** for those histories. Agreement on earlier rows is
derived. Proving the rule for all well-formed inputs remains open.

## What the rule requires

Write L and R for the independent lengths of (E,H) and (F,J). E and F
store syntax judgements. H and J store tables. [ModelStepsDef](model_induction.miz#L195)
requires two sequences of the indicated length and a semantic step at
each index. Both histories use the same D, U, P and G. The first three
stand for the domain, function graph and predicate graph of M.

The bodies of [model_term_test and model_step](model_induction.miz#L170-L193)
and [eval_clause](model_evaluation.miz#L6-L31) match
[semantics.miz](semantics.miz#L122-L174) lines 126–130, 166–173 and
138–159 respectively by byte comparison after replacing the three fields
and the two clause calls with their set-parameter versions. This projection
retains the implication for term reads and the equivalence for formula
membership. It does not assert signature validity or syntax formation.

For each left i in L, [model_row_rule](model_induction.miz#L202-L225)
must prove agreement at i with every matching right occurrence. Its
antecedent supplies the step at i and, for every k in R, the step at k
and [model_inputs](model_induction.miz#L106-L114) for i,k. The recursive
information for that pair is restricted to **j in i and h in k**.

* At each valid d,g,b, reads of the same earlier term agree across the
  two searches. A position in an argument tuple may use any matching
  occurrence. Equality uses the same environment for both term reads.
* For each formula p and valid d,g,b, the two readings of p at such
  j,h agree. The predicate ranges over all valid environments so a
  quantifier may use the same assignment and a pushed stack at successor
  depth. Missing rows give no coverage.

The rule groups all right indices for one left step. It can be discharged
by comparing one pair at a time. It assumes neither a comparison involving
the current left row nor existence of any further row. The two finite index sets suffice. Every child pair stays within
their product by transitivity of L and R. There is no synchronization of
indices, concatenation of histories, or finiteness requirement on D or the
tables.

## Why induction closes

The [#245 descent proof][descent] separates the left indices at which
the comparison fails. The test quantifies over all matching right rows
at valid environments, including duplicate occurrences. Only the left
index needs to decrease.

| Zero-based items | Checked argument |
| --- | --- |
| [233, 234, 236](model_induction.miz#L10-L168) | If each j in i agrees with all of R, restrict to h in k using k ⊆ R. Split term and formula occurrences. [ModelOccurrenceAgreement][terms] converts the term comparisons into agreement of the original existential prior reads. Natural R gives k ⊆ R for every k in R. |
| [243](model_induction.miz#L227-L341) | For a minimum i of the dispute set, j in i implies j in L. A disputed j would force i = j or i in j, hence i in i by transitivity, impossible. Use the earlier comparisons and the two supplied sequences of steps to establish the complete antecedent of the row rule. |
| [244, 245](model_induction.miz#L343-L446) | The rule gives agreement at that very i, contradicting dispute membership. Any failure in L would give an inhabited set of minima by ModelFirstDispute and [PlanNaturalSubsetMinimum](model_push.miz#L1134). Hence every i in L agrees. Empty prefixes need no exceptional premise. |
| [246, 247](model_induction.miz#L448-L581) | Restrict to arbitrary cuts i ⊆ L, k ⊆ R. At the full left cut L, given [earlier storage and syntax children](model_environments.miz#L1179), construct the tuple from the least matching rows and identify it with any supplied right tuple for the same list and length. H has length L here. This supplies the tuple comparison used in [the atomic construction](model_atomic_tables.miz#L227). |
| [248](model_induction.miz#L583-L669) | Supply each actual table as the witness at its row. A read forces sort zero or one. Both cases give paired occurrences, so 245 identifies the values. |
| [249](model_induction.miz#L671-L755) | With a covered body p at successor e on each side, ModelPushLength preserves the required tuple depth at every push. Apply 246 at g,c and [both body equivalences][bodies]. This compares the ALL and EX prior searches with fixed p,e. |

The last result uses the same body predicates as the [quantifier candidate][quant].
It leaves the separate `quant_source` membership condition on a selected
truth set to be derived. A direct proof of membership equivalence for two
arbitrary supplied tables stopped in attempts 15–16.

## Connection to the original target

For the **uniqueness conjunct** of [ModelValueExistsUnique](semantics_lemmas.miz#L20-L28),
unpack two [semantic values](semantics.miz#L186-L196) at the same S,M,G,d,g,b,s,t.
Their final indices i,k may differ. Each [trace](semantics.miz#L176-L184)
gives the semantic history and each [derivation](syntax.miz#L327-L334)
gives the syntax sequence. Within each witness the two lengths are
successors of its final index, hence equal by PlanSuccessorUnique. Thus
i in L and k in R. With the projected steps and the row rule, the
remaining premises of 248 are exactly the common environment and the
two triples of syntax, history and table reads.

This last unpacking is an informal application. Typed admission and the
derivation of the rule from interpretation validity and syntax steps remain
open. In particular, matching constructors and arguments, obtaining child
coverage, excluding other disjuncts and assembling all term and truth
cases are still required. Results 246–249 depend on the rule and cannot
be used to justify it for those same histories. Use only strict input
comparisons when proving a local case. The **existence and range conjunct**
still needs a constructed trace and a read in the required range.
Neither ModelTraceExists nor ModelValueExistsUnique is closed.

## Reproduction of attempt 17

Keep Cargo.toml, Cargo.lock, empty src/lib.rs and complete src/fol/syntax.miz
from [atomic attempt 11](model_atomic_tables.md#exact-comparison-input).
Replace the entry by src/fol/model_induction.miz. Join these inclusive
ranges with one blank line and retain the final LF. The three comparison
files linked below are at `cc2b513dd80d7fff6c0f71c4fa5288c3fddb7ac6`
and unchanged in the quantifier candidate.

| Input | Source lines | Entry lines |
| --- | --- | --- |
| Assembled atomic entry, including #247 | 1–3598 | 1–3598 |
| [model_agreement.miz][terms] | 360–549 | 3600–3789 |
| [model_formula_agreement.miz][bodies] | 1–600 | 3791–4390 |
| [model_descent.miz][descent] | 1–195 | 4392–4586 |
| [model_push.miz](model_push.miz#L159-L185), identical to quantifier attempt 16 lines 229–255 | 159–185 | 4588–4614 |
| [model_push.miz](model_push.miz#L2048-L2077), identical to quantifier attempt 16 lines 6111–6140 | 2048–2077 | 4616–4645 |
| [New suffix](model_induction.miz) | 1–755 | 4647–5401 |

| Input or output | SHA-256 |
| --- | --- |
| Atomic entry | `31cfddf4a41a9acd698d7d63da2b2c886cc3c0d1137877ed5e5ca3790581ed76` |
| Quantifier entry | `c4b71999104027650c150b172c9b632a24df8579edf380e8ca4eebe18e584329` |
| Suffix | `f481a941dbb5eb1f636cc96cedd4e61035cb5f0411ffe27f875b21ec4ca27447` |
| Assembled entry, 196918 bytes | `2bf4110af7514fb7729879c238c85b88fbb94f73423ab3361cb6f3e372a74f72` |
| Fixed imported comparator | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Stdout | `34414c706ac7886f9a2e4bf34eba1d39b1ea4171170d6fae01f93c006307a8fe` |

The scratch package used this command with PROBE pointing to the existing
[comparison binary at 6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567).

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_induction indexed </dev/null
```

**13:26:38.495479–13:26:42.414757 UTC, exit 0.** Loaded and collected
250 items, Kernel schema 1, 82 block step records, zero registration views,
empty stderr. Linked syntax occupies 0–59. Other proofs are local to
the assembled entry. The suffix adds eight private definitions and ten
theorems. No standalone suffix check, typed import, rebuild or reuse of
proof artifacts.

## Attempts and controls

The unsigned evidence bundle contains 23 distinct inputs, source maps,
before and after hashes, UTC times, argv, environment, exit statuses,
raw streams, indexed successes and control diffs. A setup for 22 stopped
before invocation on an edit-count assertion. The corrected control
changed all three occurrences. All comparisons used less than four
seconds each of CPU and wall time.

* 01 was unproved before 02 instantiated the guarded comparison directly.
  03 added both sorts. 04–05 isolated a pairwise step, accepted in 05.
  Its attempted extension to a whole row failed in 06–07 and stopped.
* 08 used ModelDisputeDescent as a quantified implication. 09 instead
  reused its minimum argument inside ModelMinimumSources. 09–14 passed.
  15–16 failed on direct table membership and stopped. 17 used the
  independent path through body coverage. Only 17 is counted.
* 18–23 each collected 250 and exited 1 at `kernel.theorem.unproved`.
  They removed the local rule, included the current row in the induction
  premise, checked the right index against L, used J with left selections,
  repeated left coverage in place of right coverage, or compared t with
  its negation. These are refusals of the edited proofs. In particular
  an exact right graph may independently imply a missing index guard.
  The diagnostic gives neither a failing line nor a countermodel.

No original statement, upstream source, axiom, Kernel, TCB, pin, admission
or HOLD change. No semantic or pilot execution, R generation or P ⇒ R
validation. Independent audit and Draft remain with the parent.

[terms]: https://github.com/aabaa/mizar-evo-formal/blob/cc2b513dd80d7fff6c0f71c4fa5288c3fddb7ac6/formal/fol/model_agreement.miz
[bodies]: https://github.com/aabaa/mizar-evo-formal/blob/cc2b513dd80d7fff6c0f71c4fa5288c3fddb7ac6/formal/fol/model_formula_agreement.miz
[descent]: https://github.com/aabaa/mizar-evo-formal/blob/cc2b513dd80d7fff6c0f71c4fa5288c3fddb7ac6/formal/fol/model_descent.miz
[quant]: https://github.com/aabaa/mizar-evo-formal/blob/ef6bad2563b9f58a546d0c0dd0c8405b05c8f99c/formal/fol/model_quantifier_tables.md
