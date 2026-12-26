# Local consequence at a fixed truth set

Unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) author comparison,
FOL-03/v1 over FOL-01/v1, 2026-12-26 UTC. Formal base
`94a252c69d40df8a67623819ed0169b890e5fdd4`. The [language references
and predicate-parentheses caveat](semantics.md#authority-and-assumptions)
at pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` apply unchanged.

**The [new module](model_consequence.miz) proves 14 set-side theorems.**
The original [ModelConsequenceLaws and ModelUnsatisfiableConsequence](semantics_lemmas.miz#L93-L106)
remain open. Only the complete [fol.syntax](syntax.miz) is imported.
All nine auxiliary definitions are private to the entry.

## Checked argument

Here W records formation, H records truth at one point and F is an arbitrary
family of points. The indices are zero based in the final linked sequence.

| Rows | Result |
| --- | --- |
| [62–63](model_consequence.miz#L19-L48) | A premise of a covered theory belongs to W and H. If T ⊆ U, coverage of U gives coverage of T at the same H. The proof uses the original object-quantified `fol_subset` on each set premise. |
| [65–66](model_consequence.miz#L51-L83) | `model_unit(p)` has exactly the object p as member. Coverage is equivalent to p in H. Adding the theory guard requires exactly p in W as well. The witness p proves the set-member condition. |
| [70](model_consequence.miz#L108-L132) | Every well-formed conclusion follows from an infeasible theory. Any covering H in F would itself witness feasibility. |
| [72, 74–75](model_consequence.miz#L134-L244) | A feasible theory and a consequence give a joint witness H. This conflicts with omission of the conclusion throughout F. For `fol_false` the forward implication requires formation alone beyond the theory and infeasibility. The converse additionally requires omission. |
| [76](model_consequence.miz#L246-L286) | For each H in F covering the larger theory U, restrict to T and apply its test at H. The conclusion keeps its formation guard. |
| [77](model_consequence.miz#L289-L345) | At each H covering T, the first consequence gives p in H. That very H covers the singleton, so the second gives q in H. |
| [79](model_consequence.miz#L347-L406) | For a theory T, membership of p is equivalent to consequence for **every** F. The forward direction gives reflexivity even for empty F. For the reverse take F = {T}. The abstract point T covers itself. This gives no converse for a fixed class of models. |
| [80–82](model_consequence.miz#L408-L492) | For F = {H}, consequence reduces to the guarded implication at H, feasibility to the guarded coverage test and omission to absence from H. |

## Conditional correspondence and open lifting

Fix S,G with `fol_signature(S)` and `fol_context(G)`. Use one common
scope containing all the set members of T and U and the queried p, q and
`fol_false` as applicable. For every set x in that scope require

* x in W iff `fol_wf_formula(S, G, fol_zero, x)`.
* For one M,g satisfying `fol_interpretation(S, M)` and
  `fol_assignment(M.domain, G, g)`, x in H iff
  `fol_satisfies(S, M, G, fol_zero, g, fol_zero, x)`.

The second test uses the **same M,g** across the entire scope. H here
is a set of formula codes, distinct from a semantic trace or a table of
environments. No behavior outside the scope is needed.

Under those conditions [FolTheoryDef and FolSatisfiesTheoryDef](semantics.miz#L214-L229)
correspond to `model_theory(W,T)` and its conjunction with
`model_covers(H,T)`, respectively. Both coverage tests retain
`for p being set st p in T`. The separate `fol_set_members(T)` excludes
junk objects. The signature, context, interpretation and assignment
guards above are external to the set proofs.

[Consequence and satisfiability](semantics.miz#L231-L254) quantify over
typed pairs. To use a single F for exact equivalence, every eligible pair
must have a corresponding set H in F and every set H in F must come from
an eligible pair, with the same W and scope throughout. Sampling pairs
can lose counterexamples and witnesses. Alternatively use rows 80–82 at
each arbitrary eligible pair separately. For instance, specialize both
typed cut premises there, apply row 77 to {H}, then discharge the arbitrary
pair. For infeasibility, a covering H at any such pair would give a typed
witness. No collection of all models or all truth sets is needed in this
pointwise argument. Neither theories nor model domains are assumed finite.

This lifting is informal. Constructing W and each H on the required
scope, proving the correspondences, connecting the singleton description
to the source notation and checking the typed quantifiers remain open.
Formation of falsum and its impossibility at every eligible pair require
separate proofs. Absence of a positive falsum branch in
[FolTruthClauseDef](semantics.miz#L133-L160) alone does not exclude
another constructor with the same code or establish the required
trace-to-satisfaction inversion. No model existence or consistency follows.

## Linked comparison

The [comparison processor](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
used the existing [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L41-L81)
with the Kernel block included. Attempt 17 used a scratch Cargo package
`formal` version `0.1.0`, Rust edition 2021, Mizar metadata edition 2026,
empty `src/lib.rs` and exactly the two complete files under `src/fol/`.
No concatenation, prefix cut or private import.

| Input | SHA-256 |
| --- | --- |
| imported | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| syntax.miz | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| model_consequence.miz | `bcac4b36ed3959d7a440449ff63f59ee22dec02331b0f4d0346bdbc1cf8df547` |

From that package, offline, one thread, GPUs hidden, with PROBE the fixed binary

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_consequence indexed
```

**83 items** (60 syntax, 23 new), Kernel schema 1, release registration
views 0, empty stderr, exit 0, 0.717 s wall. This checks local proofs in
the linked sequence. No separate local run, full typed import, official
pin run, rebuild or reusable proof receipt.

Of 25 distinct inputs, 01, 03, 06, 08–11, 13 and 15–17 passed. The
literal singleton (02), combined point projection and reflexivity
(04–05), inline joint witness (07) and combined cut block (12) reached
`kernel.theorem.unproved`. The combined projection route stopped. The
accepted entry uses the membership description, named point and witness
tests, separate cut premises and the all-families characterization.
The inline quantified assumption in 14 stopped at
`subset.source.unsupported_or_inconsistent`. The named predicate in 15 passed.

Controls 18–25 each collected 83 and exited 1 at `kernel.theorem.unproved`.
They reversed inclusion, switched singleton members, dropped formation,
removed falsum omission, dropped the larger theory guard, split the cut
families, required only some family or substituted W for H in feasibility.
For example F = {{p}} and B = {{p,q}} with distinct p,q in W let the empty
theory entail p over F and {p} entail q over B while q fails over F.
Taking W = {`fol_false`}, F = {W} makes empty premises feasible and
entails falsum. These are abstract examples. The diagnostics identify
neither a failing line nor a countermodel.

The external author bundle retains all inputs, hashes, UTC times, resources,
commands, raw streams, control diffs and theorem indices. Root independent
audit remains pending. No old entry replay, pin, upstream, Kernel, axiom
or TCB change, pilot execution, R generation or P ⇒ R validation.
