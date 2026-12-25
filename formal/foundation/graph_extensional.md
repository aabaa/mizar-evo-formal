# Graph extensionality for #39 P1

The comparison Kernel checked the [original formula](collection_lemmas.miz#L215-L217)
as the **first conjunct** of [PlanGraphExtensionalForms](graph_extensional.miz#L158-L179).
The second conjunct proves that [lib_row_transfer](graph_extensional.miz#L5-L10)
is exactly the original quantified premise for every R, T and A. This adds
no hypothesis. [PlanGraphEquality](graph_extensional.miz#L124-L156) proves
the same implication with that premise named. These cover one mathematical
target. The standalone declaration `PlanGraphExtensional` remains open in
the original module. No admission of that declaration or its proof body
is claimed.

## Argument

- [Forward](graph_extensional.miz#L20-L61) starts with any object p in R.
  [FolGraphDef](../fol/syntax.miz#L213-L229) supplies set coordinates x, y
  with x in A and p equal to their pair. The private singleton binds y
  without restricting its range. Transfer copies this very value to T.
  [FolSubsetDef](../fol/syntax.miz#L179-L183) covers all objects.
- [Backward](graph_extensional.miz#L63-L123) starts with a T row at x in A.
  Totality of R at x gives v. Transfer gives T the value v there, so T
  functionality identifies v with y. Taking v witnesses the R row with
  value y. Applying the forward theorem with the graphs exchanged uses
  T's shape to include every object of T in R.
- Both inclusions give the same members for R and T. Take R as the
  representative and use extensionality. The last proof takes R as the
  common graph and unfolds the guard for the closed formula.

For empty A, shape forces both graphs empty. On one key, an empty R would
make transfer vacuous without totality. Two different T values at that
key would defeat the reverse argument without functionality. With junk
objects, matching pair rows alone would miss members. These are hand checks.

## Comparison scope

Unsigned ASSURE-06/v1 author observation against FOL-01/v1 at Formal
`97ccc1832ad08119cf3efb27e66540755130b25d`. The [language pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. The supplied
[comparison processor](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
used executable SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The final linked check used the complete new module and only the unchanged
`fol.syntax` dependency. No collection prefix, imported theorem citation,
Base dependency or local flattening was required.

```sh
/usr/bin/timeout --signal=KILL 60s "$imported" foundation.graph_extensional indexed
```

On 2026-12-25 UTC the final run exited 0 in 0.5864 s wall time with a
60 s CPU limit, offline on CPU. It reported Kernel schema 1, zero release
registration views and rows 0–65. The two definitions occupy rows 60–61
and the four proof blocks occupy 62–65. Module SHA-256
`fa29fae619d83d74005fa56714fb78fe5af78855eb07ee4c11d0e98f1d74aa9a`.
The separate author evidence records all five distinct inputs and outcomes.
Independent audit and official-pin checking remain outstanding. No change
to the Kernel, axioms, TCB, qualification or holds. No runtime, reference
generation, P ⇒ R validation or reusable proof receipt follows.
