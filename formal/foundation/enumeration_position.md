# Unique position in an enumeration (#39 P0)

The comparison Kernel checked [PlanEnumerationDropPosition](enumeration_position.miz#L19-L60)
with its original guards and conclusion. This is one ASSURE-06/v1 theorem
over LIB-01/v1 and FOL-01/v1. The statement matches the [drop-one draft][drop]
and the [position draft][position] after removing the open marker and
excluding the justification or terminator. Full drop-one remains open.

## Witness and uniqueness

The private functor `LibPositionsDef` separates indices inside n. An object z
must equal a set i with [fol_value(E, i, y)](../fol/syntax.miz#L213-L216).
For a set k, choosing i = k in one direction and substituting equals in the
other gives membership exactly when k belongs to n and carries y.
The private predicate `LibHasPositionDef` says this set has a set member.

The [range equivalence](collections.miz#L70-L75) at y and the given y ∈ A
prove `Found`. Within `Each`, membership supplies both facts about k.
Injectivity at k, j, y identifies every other matching index j with k.
Thus `take k` supplies the row and uniqueness together. Eliminating the
existential in `Found` against `Each` removes the local membership premise.
No extremum is needed once range supplies a member. No new assumption,
choice principle or imported theorem is used.

## Linked comparison

Formal parent `fa46ec3ec1180b32b9f53360e6a96e408d0e38b9`. The edition 2026
[comparison fixture](../../tests/parsing/subsettrans/comparison/imports.sh)
used complete parent files for `fol.syntax`, `foundation.integers` and
`foundation.collections`, then the whole new entry without rewriting.
Entry SHA-256 `08b41448ffba5dc3a916a8e1da15362bbff576c22eb96739a099e5acb6c7f2bc`.
The prebuilt probe at recorded processor `6a41df21970ca98c7549e5c134069dd03f91e567`
had SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

```sh
/usr/bin/timeout --signal=KILL 60s /data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported foundation.enumeration_position indexed
```

One offline CPU run on 2026-12-25 UTC at 15:36:41.812313, with a 60 s CPU
limit, took 0.734 s elapsed and 0.736 s child CPU. Exit 0, empty stderr,
94 items, Kernel schema 1, zero release registration views. Zero-based
rows 91–92 define the helpers and row 93 proves the target. The block
records the member as `Take(Var(1289))` and closes with facts 2 and 3
and definition 92. No older case was rerun.

Unsigned author evidence for [#63](https://github.com/aabaa/mizar-evo-formal/issues/63).
Independent audit remains pending. The [official pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (§§10.3, 16.3.3 and 16.5)
was unchanged and unrun. The [predicate notation limitation](README.md#authority-and-reuse)
remains. No local-only check, reusable receipt, semantic execution, R generation
or P ⇒ R validation. Kernel, TCB, axioms, qualification and #188 signature
hold are unchanged. #39 remains open.

[drop]: https://github.com/aabaa/mizar-evo-formal/blob/716ada15531e53087dec2e5a79ed1c0a2407c659/formal/foundation/enumeration_drop_one.miz
[position]: https://github.com/aabaa/mizar-evo-formal/blob/1faf47acbf3284121f91560e2721a98ca1b7fa18/formal/foundation/enumeration_position.miz
