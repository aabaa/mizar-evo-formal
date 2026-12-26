# Finite reduction witnesses

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · SRC-05/v1 ·
FOL-01/v1 · unsigned author comparison

**Seven new helper proofs passed in three assembled entries. All five
[original reduction theorems](elaboration_lemmas.miz#L88-L121) remain open.**
The [fragment and exclusions](elaboration.md#authority-and-exclusions)
follow the [Formal pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§16.2–5, 17.6.4 and
17.9.4. The comparison uses ordinary predicate calls under the pending
grammar direction. No current-spec equivalence or official-pin result.

## What checked

* [RedLeafWitness](reduction_leaf.miz) constructs D = {(0,u)}, k = 0,
  v = u before quantifying over signatures and contexts. For a well-formed
  leaf it gives the entire matrix of [RedChainDef](reductions.miz#L34-L52)
  at length one. The child condition is empty. This uses the imported
  typed `red_leaf`, `red_child` and `fol_wf_term`. The comparison did
  not check folding the matrix back into `red_chain` or `red_size`.
* [RedLiftStep and RedLiftStrict](reduction_order.miz) prove that a ∈ b
  with b natural implies S(a) ∈ S(b), where S adjoins the old ordinal.
  At b = S(h), either a = h or the inequality at h suffices. Separate
  failures in S(b). Any failure would descend to the greatest member
  of its index, contradicting bounded induction. This is the arithmetic
  for adding one common ancestor to two already ordered counts.
* [RedKeepEdge and RedExtendPrefix](reduction_trace.miz#L7-L163) work
  for **any supplied set X** of labelled transitions. An entry is
  (a,(b,q)), with source a, destination b and label q. The extra
  membership guards on the four witnesses hold by pairing. A prefix has
  k labels and n = S(k) terms. Copy each old link, insert the next
  term at n and its label at k, and use k → n for the new link.
  The proof constructs both output graphs and their lengths.
* [RedNextAttained](reduction_trace.miz#L165-L197) constructs a prefix
  witnessing any rank h recorded for that destination by a supplied
  relation B. It requires no ordering, functionality or totality of B.
  [RedNonfinalOutgoing](reduction_trace.miz#L199-L265) gives a successor
  and label for any term read below k. Graph functionality identifies
  the term with the source in the edge witness.

The new predicates and failure set are local to these proof fragments.
No existing provider, original theorem, signature or acceptance rule changed.

## Connection still required

The following is an informal argument for how the pieces would be used.
No open target supplies a citation. [#268](https://github.com/aabaa/mizar-evo-formal/pull/268)
and [#270](https://github.com/aabaa/mizar-evo-formal/pull/270) concern
projected fields and supply no typed reduction premise.

For [decrease](reductions.miz#L65-L81), the rule compares patterns before
substitution. Matching must preserve the unique occurrence of the variable
on the left. Replacing a variable leaf by a chain of length d adds d−1
nodes there and either d−1 or zero on the right. This counting argument
still needs inversion of the actual FOL rebuild and shift histories,
formation of the result, agreement of all chain lengths for the same
term and iteration of the common-ancestor argument. Determinism also
needs agreement on the deepest position, the complete match and priority
sets, strict FQN order, unique instantiated output and agreement of the
rebuilt ancestors.

For [normalization](reductions.miz#L229-L251), fix S,V,R,G,A,J,E.
To instantiate the set proof one must justify coverage of all relevant
terms and steps by sets, with X exactly the triples (a,(b,r.fqn)) for
actual steps and B exactly the corresponding size relation. In particular
each projected edge needs a real rule witness. Missing edges can create
false stops. No such sets or typed correspondence were constructed here.

The intended finite argument starts with the singleton term trace and
empty label trace. Among attainable endpoint sizes at most the initial
size, a least one would rule out a further decreasing step by prefix
extension. Proving normality additionally requires a step whenever a
match exists, including existence at each priority stage. For uniqueness,
agreement up to the shorter length would make an earlier terminal term
a nonfinal read in the longer trace. This contradicts the outgoing-step
property only after normality excludes every such edge. Label agreement
and both graph equalities still require proof. No denotation or guard
truth result follows.

## Reproduction and limits

Base `94a252c69d40df8a67623819ed0169b890e5fdd4`. The supplied vocab07
metadata identifies comparison processor
`8e2656332727cea9d1db689732bab06e8b6cd202`, imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Use a fresh copy of that package per entry. Its fol/syntax.miz is lines
1–351 of [syntax](../fol/syntax.miz). Use the following inclusive LF line
ranges in order, with no added bytes. P denotes
[tests/parsing/subsettrans](../../tests/parsing/subsettrans/).

| Run and entry under src/source | Assembly | Collected | New theorem indices |
| --- | --- | ---: | --- |
| 14 reduction_leaf.miz | Client 1–9, [syntax.miz](syntax.miz) 263–267, P/singleton.miz 11–189 and 292–715, client 10–55. Also supply [reductions.miz](reductions.miz) 1–4 and 11–52 as src/source/reductions.miz. | 77 | 76 |
| 19 reduction_order.miz | Client 1–5, P/singleton.miz 11–15 and 292–501, P/comparison/nat_add.miz 8–252, client 6–165 | 75 | 72, 74 |
| 26 reduction_trace.miz | Client 1–9, P/singleton.miz 11–21 and 292–715, client 10–265 | 78 | 72, 73, 75, 77 |

Only these assembled entries were checked. The private dependencies are
rechecked in the same entry and the imported providers are trimmed.
Use the recorded environment with Cargo on PATH. For example, run 26
used the following command from its package directory.

```sh
CARGO_NET_OFFLINE=true taskset --cpu-list 6 prlimit --cpu=60:60 -- timeout --signal=KILL 60s "$fixed/imported" source.reduction_trace indexed </dev/null
```

All three returned Kernel schema 1, zero registration views, empty stderr
and exit 0. Runs 07–09 overlap 26. Controls 30–35 removed the leaf guard,
allowed equal input ranks, copied the wrong label, shifted the label write,
ranked the label, or included the final term. All six reached
`kernel.theorem.unproved`, exit 1.

The author evidence retains all 35 distinct packages, including the
unsuccessful constructor, initial trace, selection, minimum, typed
projection, repeated lift and endpoint comparisons. The comparator
[requires a witness in block proofs](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4016-L4027).
A generic diagnostic does not identify the failing proof step.
No standalone or full-import check, reusable receipt, pilot or semantic
execution, R generation or P ⇒ R validation. Kernel, TCB, axioms,
qualification, pin and HOLDs remain unchanged. Independent audit and
owner review are pending.
