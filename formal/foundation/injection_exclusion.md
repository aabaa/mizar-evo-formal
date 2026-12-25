# Excluding the last value at a retained key (#39 P0)

[PlanInjectionExcludeLast](injection_exclusion.miz#L12-L42) proves that if
k is the successor of m, i ∈ m and R stores y at m, then R cannot store
**that same y** at i under the [original injectivity clause](collection_lemmas.miz#L409).
[LibRowInjectiveDef](injection_exclusion.miz#L6-L10) names that clause
without key guards so the proof can introduce its premises without
repeating a quantified binder. Its body matches [#199's predicate](injection.miz#L70-L74).
No graph, enumeration or range hypothesis is needed.

[Successor](../fol/syntax.miz#L206-L211) gives m ∈ k and naturalness of k.
The [member clause](../fol/syntax.miz#L192-L196) then gives m ∉ m.
If both rows store y, injectivity gives i = m. The retained key i would
witness a member of m equal to m, a contradiction. For a hand check,
the constant graph on 0 and 1 with value y violates the conclusion at
i = 0, m = 1, k = 2 if injectivity is omitted.

## Connection to restriction

Fix a witness P from [PlanInjectionRestrict](injection.miz#L86-L92)
under its hypotheses and a supplied last row `fol_value(R, m, y)`. For each
i ∈ m, specialize the equivalence at **x = y**. A row
`fol_value(P, i, y)` would imply `fol_value(R, i, y)`, which the new
lemma excludes. This is a mathematical consequence for the same P and y.
The comparison below checks only the lemma on R.

The private `LibPrefixRowsDef` declarations in [#197](enumeration_cut.miz#L3-L12)
and [#199](injection.miz#L77-L83) have distinct module owners. Both modules
import fol.syntax and foundation.collections. Neither imports the other.
At the comparison revision the [resolver](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-resolve/src/imports/interface.rs#L574-L592)
skips private exports. The [collector](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3866-L3895)
masks hidden names and labels before checking each module for duplicate
labels. This static reading gives no reason to rename either declaration.

## Linked comparison

ASSURE-06/v1 over FOL-01/v1, Formal parent
`a3b08c7bbc86ba1fe09ec76474c6287b125f951b`. The entire new module
(SHA-256 `ba6bcfdb8e7d0bafa440f06cead5b2b201353d9a69b0c25b00067184e1affeab`)
ran once in an [edition 2026 package](../../tests/parsing/subsettrans/offsets.md#reproduction-and-scope)
with only the complete parent [fol.syntax](../fol/syntax.miz).
Recorded comparison revision `6a41df21970ca98c7549e5c134069dd03f91e567`,
binary SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

```sh
/usr/bin/timeout --signal=KILL 60s /data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported foundation.injection_exclusion indexed
```

On 2026-12-25 at 21:38:43.160710–21:38:43.675592 UTC the offline CPU
run exited 0 with empty stderr and 60-second wall and CPU limits.
The comparison Kernel accepted 62 items under schema 1 with TG basis
`e19dce4eaaedd99d18b5efe76083fbf1f8eb4df2d8eec96281d5c2e0afa24335`.
Indices 0–59 belong to fol.syntax, 60 to the predicate and 61 to the
proof. The release check reported zero registration views.

[PlanFiniteInjectionBound](collection_lemmas.miz#L406-L410) remains open,
as do last-value existence, DropOne, successor monotonicity and induction.
No combined module check, local-only run, reusable proof receipt, pilot
execution, R generation or P ⇒ R validation. This is unsigned author
evidence for [#63](https://github.com/aabaa/mizar-evo-formal/issues/63).
The [official pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` was not run. Its
[notation limits](README.md#authority-and-reuse), Kernel, TCB, axioms,
qualification, #188 signature wait and HOLD are unchanged.
