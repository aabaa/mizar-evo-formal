# Old arities and a fresh unary row at one edge

[Formal #56](https://github.com/aabaa/mizar-evo-formal/issues/56) · TR-05/v1 · SRC-04/06 v1 · FOL-01/v1 · unsigned author comparison

**Two graph lemmas passed together in a linked excerpt.** All eleven
[original targets](validation_lemmas.miz) remain **OPEN**, including
[TvStageEmbedding](validation_lemmas.miz#L34-L41). The typed application
and the lift of a full syntax step remain open. The
[proof file](validation_edges.miz) is a fragment requiring the insertion
below. No definition changed.

## What checked

In comparison 15-growth, R is the old arity graph, U the rows added and T
the resulting graph. Both proofs use the original
[def_union](source/definitions.miz#L56-L60), which quantifies over objects.
They allow arbitrary U. Neither requires a new definition of extension.

* [TvArityRigid](validation_edges.miz#L8-L45), index 61. Given
  `def_union(R,U,T)`, `fol_graph(T,A)` and an actual row
  `z = fol_pair(x,n)` in R, take **n itself** as the new read.
  The union puts z in T. Lookup puts x in the target carrier A and
  forces every competing read m there to equal n. This works for
  nullary symbols too. It requires neither a separate inclusion of
  carriers nor a read in T as a premise.
* [TvUnaryGrowth](validation_edges.miz#L50-L141), index 62. Here A and B
  are respectively the exact domains of R and T. Given the same union,
  h outside A and `z = fol_pair(h,fol_one)` in U, take **z itself**.
  That pair belongs to T. Membership in R would put h in A by lookup.
  The target lookup puts h in B at arity one. The pair and key witness
  T ≠ R and B ≠ A separately. This rules out an unchanged field pair
  for the growing sort. The proof does not assume a carrier union.

Each cites only DefUnionDef (56), FolValueDef (41) and PlanGraphLookup
(60), using ordinary logical and set reasoning on the comparator's
built-in basis. Row 60 uses FolGraphDef (42), FolValueDef, FolPairDef (4)
and LibMembersDef, LibCodeDef and LibRowsDef (57–59). It is the existing
[lookup proof](foundation/collection_lemmas.miz#L148-L188), counted zero
times as new work. Neither lemma relies on an open theorem, model reduct,
semantic trace, earlier validation comparison or premise history.

## How the results apply to the schedule

**Informal specialization and remaining proof.** In
[TrStageScheduleDef](source/staged_origins.miz#L159-L171) an event outside
E keeps S = N. An event in E uses the actual extension X at that event,
with D = X.declaration and h = D.symbol. For
[DefSignatureDef](source/definitions.miz#L63-L78) keep both
[signature guards](fol/syntax.miz#L261-L275), freshness, the carrier union
with {h}, and U = {fol_pair(h,fol_one)}. The following substitutions use
the graph clauses of those guards. Use B as the target carrier argument
called A in row 61.

| D.kind | R and T | A and B in row 62 | Unchanged fields |
| --- | --- | --- | --- |
| zero or three | S.predicate_arities, N.predicate_arities | S.predicates, N.predicates | functions and function_arities |
| one or two | S.function_arities, N.function_arities | S.functions, N.functions | predicates and predicate_arities |

For an old read, [FolValueDef](fol/syntax.miz#L213-L217) supplies exactly
the pair for row 61. For row 62 the added pair is in the displayed
singleton. The graph lemmas alone would also allow other additions.
They cannot certify that a supplied update is an authorized fresh edge.

To lift an old [derivation](fol/syntax.miz#L277-L351), keep its table,
last key, context, depths and all node codes. At an application or atom
use the old head and n from the same witness. Row 61 supplies the two
signature-dependent tests in the growing sort. In the other sort use the
field equalities. The argument sequence still has length n, including
when n is zero. Each argument read and its earlier term judgment keep the
same index. All other constructors use signature-independent step data,
including the successor depth for quantifiers. Thus the intended lift
uses the original final formula p. The checked results do not assemble
these existential witnesses or establish induction across the schedule.
Connecting adjacent edges also needs consistent signature reads from the
one boundary graph and the natural successor order.

[Background formation](validation_lemmas.miz#L43-L51) still needs the
old theory and licensed closed axioms transported from their own
signatures. Only an edge e in i may witness an added formula at i under
[TrStageBackgroundDef](source/staged_origins.miz#L173-L181). Equal formula
codes can have earlier origins. Excluding a future witness alone cannot
exclude such a code. Also account for the set-member guard in
[FolTheoryDef](fol/semantics.miz#L214-L219) when using a biconditional
quantified over sets. No axiom truth or backward model validity follows.
[Whole-sequent closure](source/translation.miz#L132-L155) still needs the
same premise enumeration, implication and binding history in the same G.
Stage-local rules, consequence, coverage, transfer and composition stay
open. The #39 schedule, trace and translation obligations remain separate.

## Reproduction and negative checks

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [pin](../docs/upstream-spec.md)
is `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the pinned
[Chapter 16 proof rules](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
and [SRC-04 authority](source/definitions.md#authority-and-selected-fragment).
Parenthesized predicates retain the pending authoring direction.
Only the supplied [#254 comparison](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
ran, using imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

To reconstruct 15 use Cargo.toml, Cargo.lock and the empty src/lib.rs
from fixed/vocab07/package. Map formal/ to src/. Retain the inclusive
lines below byte for byte, truncate after the last LF indicated and mask
other bytes with ASCII space except LF. Byte intervals exclude the upper
bound. These are the only providers.

| File | Lines | Original bytes |
| --- | --- | --- |
| [fol/syntax.miz](fol/syntax.miz) | 1–351 | [0,9781) |
| [source/definitions.miz](source/definitions.miz) | 5, 11–22, 56–60 | [296,317), [402,681), [2390,2533) |

Start src/validation_edges.miz with lines 1–5 of the fragment. Append
[collection_lemmas.miz](foundation/collection_lemmas.miz) lines 115–128
and 148–188 in order with one blank line after each. These are original
bytes [5202,5727) and [6306,7656), starting at entry offsets 184 and 710.
Append the fragment from line 6 through EOF. The assembled entry has
5840 bytes and SHA-256
`c40c15bcceba06b874b017bad0a28e580ab593ba9c4627b4026dd9ce88bba520`.
Excerpt block numbers, package identity and lookup visibility can differ
from the complete graph.

The actual command in each new package used null stdin, offline Cargo
metadata, hidden GPUs and one thread. IMPORTED denotes the supplied
absolute path in the invocation record.

```sh
/usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" validation_edges indexed
```

The author handoff in `../evidence/author` retains each package, provider
map, invocation, driver, UTC times, resource measurements, before/after
inventories, stdout and stderr. All 18 entries differ. Pass means exit 0,
Kernel schema 1 and zero registration views. Other cases exited 1.
Intake denotes `subset.source.unsupported_or_inconsistent` after load.
Unproved denotes `kernel.theorem.unproved` after collection. No failing
leaf was identified. The successful prefixes overlap.

| Cases | Question | Observed result |
| --- | --- | --- |
| 01–02 | Typed predicate update with and without original lines 61–78 in the provider | `checker.definition.loci`, then unproved 58 |
| 03–04 | Direct singleton inversion and off-key agreement via pair decoding | Both intake |
| 05–06 | Two-edge arity path and inclusion | Unproved 58, intake |
| 07–08 | Old read, then explicit pair witness | Unproved 62, pass 62 |
| 09–11 | Atom arguments, including pointwise attempts | Intake, twice unproved 63 |
| 12–13 | Freshness after an earlier addition | Both intake |
| 14 | Direct typed function-field application of row 61 | Unproved 63 |
| 15 | Both graph proofs | Pass 63 |
| 16–18 | Invalid changes to 15 below | Each unproved 63 |

Case 01 includes the original declaration order S,N,D and predicate order
S,D,N. Its diagnostic does not establish a failing source span. Case 02
also adds the remaining predicate-branch guards to the caller, so the
two cases do not isolate a single change. No
permutation was repaired by editing the definition. Case 14 explicitly
supplied the target graph clause and the literal function arity union.
Even this application remained unproved. No full typed import, stopped
prior proof entry or original target was run.

The controls use fragment line numbers before insertion. These hand
counterexamples explain why rejection was expected independently of the
comparator.

* 16 replaces T by R in the graph premise at lines 10 and 15. Give x
  arity zero in R on {x} and add (x,1). T now has two reads. Take m = 1.
* 17 removes `not` at lines 52 and 58. Let R = T = U = {(h,1)}
  and A = B = {h}. Reinsertion changes neither field.
* 18 replaces fol_one by fol_zero only in the conclusion at line 55.
  Start with empty R and A and add exactly (h,1). The new graph has no
  nullary read at h.

These are linked source comparisons only. Independent audit, admission and
actual production evidence remain outstanding. No standalone local check, processor
rebuild, pilot run, reference generation or P ⇒ R validation took place. No Kernel, TCB, pin, signature, acceptance
rule or hold changed.
