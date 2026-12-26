# Constructing the translation of negated falsum

Unsigned author comparison for [Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39),
ASSURE-06/v1, SRC-06/v1. **Three new auxiliary proofs** checked in the
linked entry. All 19 [typed targets](translation_lemmas.miz) remain open.
Independent root audit is pending.

## What the graph contains

[TrNegateFalse](negation_graph.miz#L147-L254) takes just N, c and u.
It requires `env_kind(N,c,src_false)`, `env_kind(N,u,src_not)`,
`env_slot(N,u,fol_zero,c)` and u ≠ c. It constructs a finite graph H
on exactly {c,u} with both rows below. No input table, child code,
parent code or formation proof is supplied.

| Occurrence | Value in H | [TrFormulaClauseDef](translation.miz#L66-L82) |
| --- | --- | --- |
| c | `fol_false` | Line 67 at this value, with the false kind |
| u | `fol_not(fol_false)` | Lines 76–77 with witnesses c and `fol_false` read in H |

The proof starts with the empty map. The first write establishes the
child read at [lines 171–189](negation_graph.miz#L171-L189). Distinctness
makes u fresh. The proof applies the general negation construction and
recovers the child read after the second write. The two rows use the
[original FOL codes](../fol/syntax.miz#L126-L163).

* [TrInstallNegation](negation_graph.miz#L23-L72) works for any finite
  map T on D with a read T[c] = t, u outside D, the negation kind at u
  and slot zero pointing to c. It constructs the actual write of
  `fol_not(t)` at u. [LibPutDef](../foundation/collections.miz#L87-L109)
  gives the exact enlarged domain and preserves every prior read in
  both directions. The proof supplies the existential witnesses in
  the output graph.
* [TrNegationCode](negation_graph.miz#L74-L135) fixes the code within
  a graph H given H[c] = t and an exact slot zero at u. Any witnesses
  for the negation arm give p = `fol_not(t)`. The fixed-slot condition
  says that a slot witness is equivalent to equality with c. Singleton
  membership guards here range over all sets. Whole-graph uniqueness
  remains open.

The four private predicates name the row, existential arm, site and
two-row conclusion. Expanding the [first two](negation_graph.miz#L4-L15)
selects the negation disjunct with N for I.nodes. The parenthesis
alternative has a different kind and returns t. This comparison of
formulas is by inspection. [Kind and slot](environments.miz#L39-L51)
are separate existential tests. The local theorem does not require N
to be functional. Distinctness is explicit, consistent with the
[child-before-parent requirement](syntax.miz#L519-L527).

The [typed relation](translation.miz#L85-L103) still needs alignment,
context, exact coverage of all term and formula occurrences, sorts,
FOL formation and the full clauses at every read. No derivation of the
local hypotheses from those inputs, exclusion of other arms or proof
of [translation existence or uniqueness](translation_lemmas.miz#L6-L15)
is claimed. The independent [source truth test](meaning.miz#L64-L71)
reads the child's false bit at an assignment. A formula code is no
such observation. [Source meaning](meaning.miz#L87-L110) and
[semantic preservation](translation_lemmas.miz#L17-L37) remain open.

## Reproduction

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The unchanged
[specification pin](../../docs/upstream-spec.md) is
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the
[fragment authorities](translation.md#authority-and-fragment),
especially §§14.5.2, 14.7, A.14 and Chapter 16. The predicate
parentheses caveat remains. Dependencies use SRC-01/v1.1, SRC-02/v2
with E1, FOL-01 and LIB-01.

Copy the complete archived case 10 package from
[Formal #287](https://github.com/aabaa/mizar-evo-formal/blob/b3fead0bfd14681fc48ab5a8d4795abd6aeb3e7f/formal/source/equality_graph.md).
Keep the entire 112561-byte `src/fol/binding_finite_leaves.miz`, append
one LF and then [the complete proof suffix](negation_graph.miz) at
offset 112562. All other package bytes stay unchanged. This checks
the dependencies in the same entry. There is no standalone suffix,
typed source package or official-pin verdict.

Case 07 used `python3 -B ../evidence/negation/run.py 07-falsum` from
the Formal checkout. The driver ran the following from the assembled
package with the stripped environment in `invocation.json` and IMPORTED
denoting the supplied [comparison #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
binary.

```sh
/usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_finite_leaves indexed </dev/null
```

Offline, one worker, 2026-12-26 20:18:43.812928–20:18:47.170147 UTC.
Exit 0, 267 collected, Kernel schema 1, zero registration views and
empty stderr. Indices 263, 264 and 266 have proof steps in the order
TrInstallNegation, TrNegationCode and TrNegateFalse. The last cites 263.

| Asset | SHA-256 |
| --- | --- |
| Supplied probe | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Unmodified entry | `869b3d06f462176536f721fb731337e450268b239d40038151302ef61c365313` |
| Suffix | `9c0d750d4ac356b354e4b1df4d05e57c8865e62dc83a3a8e78bf6f280a4afa54` |
| Entry 07 | `069e9e52ccf6edbc6c03d71a6179fd06af573f5336196fcce0e5a9ead8d1a8e1` |
| Stdout 07 | `7524beaca73857ae609f9a9ebc84c789c286642626e3f0aef5c31dedc3123b43` |

## Stops and controls

Ten distinct comparisons. Case 01 overlaps 07 and adds no separate
credit. All failures exited 1. The checker gave no failing proof line.

| Cases | Observation |
| --- | --- |
| 02–03 | Combined existence and uniqueness, then separate agreement and a named existential. Both reached `kernel.theorem.unproved` at 268 and 270 collected. Stopped. |
| 04–06 | Transfer of the equality arm across a fresh write stopped at `subset.source.unsupported_or_inconsistent`. Explicit witnesses reached `kernel.theorem.unproved` at 267. Direct intermediate claims stopped at intake. Stopped without a composition result for equality. |
| 08–10 | Each control collected 267 and returned `kernel.theorem.unproved`. |

The control arguments are by hand. In 08, demanding p = t in the code
lemma fails for t = `fol_false` because the two tag coordinates differ.
In 09 a child at slot one alone provides no slot zero witness. In 10
removing u ≠ c allows a relation N with two node rows at one key,
one false and one negation pointing to itself. A graph H cannot store
both distinct codes there. Neither malformed input is a valid S0 tree.

The unsigned `../evidence/negation` archive retains the original package,
source spans, candidates, commands, environments, before/after hashes,
UTC timings, exits, raw streams and theorem offsets. The prebuilt probe
and shared fixtures may share errors. No independent rebuild, semantic
execution, R generation, P ⇒ R validation or Stage 2 check occurred.
No change to original definitions, pin, Kernel, TCB, axioms, HOLD,
eligibility or qualification.
