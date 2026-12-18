# Keeping the quantified uniqueness law intact (#60)

**D3 checks the expanded law alongside a reflexive equality for all three
targets. Projecting the law on its own fails.** The same distinction occurs
locally and through imports. The staged proofs below leave PcLeftDef,
PcRightDef and PcGetDef unadmitted.

This is the Formal comparison requested in [#60](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7841488871),
paired with the [Kernel investigation](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7841489211).
It adds observations to the [signed #121 result](https://github.com/aabaa/mizar-evo-formal/pull/121#issuecomment-7840589487).
The historical inputs and expectations stand.

## What the proof must deliver

Under O [§10.6](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#106-correctness-conditions)
and [§16.6.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#1661-existence-and-uniqueness),
fix arbitrary set inputs I. Write P(x) for the entire [frozen body](https://github.com/aabaa/mizar-evo-formal/blob/ee847da5223de616b3cf008236d0e5589ee7c085/formal/source/parsing.miz#L155-L176)
with x substituted for `it`. Each candidate has its own bound variables.

| Joint proof | I | Reflexive equality T | Cases retained in P |
| --- | --- | --- | --- |
| PcLeftObligations | z | z = z | First coordinate or zero for a non-pair |
| PcRightObligations | z | z = z | Second coordinate or zero for a non-pair |
| PcGetObligations | R, k | k = k | Common value or zero for a missing or conflicting key |

Use the following mathematical abbreviations for set variables.

- E is ∃x P(x).
- M(x,y) is (P(x) ∧ P(y)) ⇒ x = y.
- U is ∀x,y M(x,y).

Each joint proof establishes ∀I (E ∧ U). Reuse #121's `Closed`, `All`,
`Here` and `At` unchanged. In particular `At` carries the actual input
via `take z;` or `take k;` with R fixed. The solved predicate expands
to E and the private uniqueness predicate. Cite both definitions to
recover the complete U without selecting any pair or value witness.
No map premise is available for Get.

The first new intermediate goal is **T ∧ U**. Only after establishing it as
`Keep` do we introduce arbitrary x and y and ask for **T ∧ M(x,y)** as
`Step`. Reflexivity contributes no hypothesis. Both forms, universally
closed over their free variables, are mathematically equivalent to ∀I U.
The declaration still requires its own exact uniqueness judgment.

## First stops

The [#121 replay](https://github.com/aabaa/mizar-evo-formal/blob/33c2a71ebaf357dbef4752ec4000f3029302f7f6/tests/parsing/subsettrans/individual-lemmas.md)
checks existence and private-predicate uniqueness. Its fully expanded
theorem stops at `kernel.theorem.unproved`. Both the separate citations
and the explicit unfolding in the definition stop at
`kernel.definition.uniqueness` after existence.

For each fresh theorem probe replace only the last theorem in the
corresponding `*-expanded-{local,linked}.miz`. Keep the prefix through
existence. In the first two probes use the implication shown as the
entire test at arbitrary inputs. In the others keep the original proof
through `At`. Each row collects 24 local or 211 linked items.
**Unproved** means `kernel.theorem.unproved`.

| Probe | Conclusion or change | Left | Right | Get |
| --- | --- | --- | --- | --- |
| direct | U ⇒ U | Pass | Pass | Pass |
| conj | (T ∧ U) ⇒ U | Unproved | Unproved | Unproved |
| retain | T ∧ U by `At, Pc…SolvedDef, Pc…UniqueDef` | Pass | Pass | Pass |
| retain-again | Repeat T ∧ U by Keep | Pass | Pass | Pass |
| project | U by Keep | Unproved | Unproved | Unproved |
| no-step, no-wrap | After `let x, y be set;`, ask for the remaining implication by Keep, using `st` or explicit `implies` | Unproved | Unproved | Unproved |
| specialize | T ∧ M(x,y) by Keep | Pass | Pass | Pass |
| check-step, check-matrix | Prove Step by Keep, finish T ∧ M(x,y) by Keep or by Step, Keep | Pass | Pass | Pass |
| specialize-again | Same statements, finish T ∧ M(x,y) by Step alone | Unproved | Unproved | Unproved |
| close | After Step, finish the original U with x and y introduced, citing Step alone | Unproved | Unproved | Unproved |

The first failure after establishing Keep is `thus thesis by Keep;`
with U as thesis.
In the second route, changing only the last citation from `Keep` to
`Step` changes the verdict even for the same displayed T ∧ M(x,y).
This isolates a failure to reuse the specialized implication. Successful
construction of `Step` alone cannot settle the original goal.

For definition probes start separately from #121's `*-unfold` copies.
Preserve the frozen body, existence citation and `Law` proof. Derive
`Keep` from `Law` and the corresponding `Pc…UniqueDef`. The first
diagnostics coincide across the three targets.

| Uniqueness proof after Law | Local | Linked |
| --- | --- | --- |
| Keep, then finish by Keep (`def-project`) | kernel.definition.uniqueness | kernel.definition.uniqueness |
| Also claim U by Keep, then cite that claim (`def-nested`) | kernel.definition.uniqueness | kernel.definition.uniqueness |
| Instead claim ∀x,y (T ∧ M(x,y)) by Keep, then cite it (`def-all`) | kernel.definition.uniqueness | kernel.definition.uniqueness |
| Introduce x,y directly after Law (`def-let`) or after Keep before Step (`def-close`) | missing source witness | frontend Syntax("missing_end") at `let` |

The first three routes collect 25 / 212 items. The diagnostic identifies
the correctness clause. It does not locate a failing nested statement.
The last two stop before collection. In the linked inputs the first
diagnostic starts at the `let` token on lines 462 / 473 for Left and
Right and 447 / 460 for Get, respectively. The standalone theorem accepts the same introduction. See O [§16.3.3](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#1633-skeleton-decomposition-rules)
and [§16.8](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#168-complete-syntax-ebnf)
for the proof skeleton and block grammar. No use of a pending functor
was needed.

## One-theorem reduction and controls

The [import-free Project](https://github.com/aabaa/mizar-evo-formal/blob/33c2a71ebaf357dbef4752ec4000f3029302f7f6/tests/parsing/subsettrans/comparison/quantified-guard.miz)
uses P(x) = ∃a (a ∈ z ∧ x ∈ a). The original (T ∧ U) ⇒ U fails.
Deleting T from the premise passes. Keeping T and replacing P(x) and
P(y) throughout by x ∈ z and y ∈ z also passes. The one-item variant below
passes with the original existential guards on both paths (line breaks
added for readability).

```mizar
theorem Project:
  for z being set st z = z &
    (for x, y being set st (ex a being set st a in z & x in a) &
      (ex a being set st a in z & y in a) holds x = y)
  holds for x, y being set holds z = z &
    (((ex a being set st a in z & x in a) &
      (ex a being set st a in z & y in a)) implies x = y);
```

Renaming the existential binders to b in the conclusion passes for
U ⇒ U and (T ∧ U) ⇒ (T ∧ U). Five negative variants reach
`kernel.theorem.unproved` on each path.

- From U(z), conclude U(w) for arbitrary w, or drop either result
  guard in the conclusion. The former lets w have a larger union.
  A dropped guard leaves one candidate arbitrary.
- Replace z by the bound x in the second guard of the conclusion.
  For y = ∅, x = {{y}} and z = {{x}}, U(z) holds but the changed
  guards allow distinct results.
- Require one shared witness a in the premise and independent witnesses
  in the conclusion. With z = {{0},{1}}, each member is a singleton
  while their union contains two elements.

Three further controls per target also fail at the theorem. Omit
`Pc…UniqueDef` in retain, remove P(y) in specialize, or replace the
input z (Get's key k) by `fol_zero` only in P(y). For the last mutation
choose a pair with a nonzero selected coordinate or a relation storing
a nonzero value only at a nonzero key. The second candidate is zero.

These contrasts are consistent with D3's [goal opening](https://github.com/aabaa/mizar-evo/blob/cfa83548dc72d28801ecbad4877794fb18fc4a76/crates/mizar-kernel/src/checker.rs#L5847-L5875)
before [normalization and conjunct processing](https://github.com/aabaa/mizar-evo/blob/cfa83548dc72d28801ecbad4877794fb18fc4a76/crates/mizar-kernel/src/checker.rs#L6700-L6736).
The outer conjunction lets the quantified goal reach that later stage
intact. The pair and lookup guards also contain disjunctions. The
Formal probes cannot establish a single internal cause for all stops
or rule out other proofs.

## Reproduction and scope

The document base is `45532d0bb79f4c220402fb2a7cc690cdb42e73d3`. Run the [launcher and comparison files](https://github.com/aabaa/mizar-evo-formal/blob/33c2a71ebaf357dbef4752ec4000f3029302f7f6/tests/parsing/subsettrans/comparison/individual-lemmas.sh)
from a separate checkout of `33c2a71ebaf357dbef4752ec4000f3029302f7f6`
containing Git object `ee847da5223de616b3cf008236d0e5589ee7c085`.
Use Linux x86_64, Rust/Cargo 1.99.1, Python 3.12.3 and offline
dependencies. Export UPSTREAM pointing to a repository containing
`cfa83548dc72d28801ecbad4877794fb18fc4a76` for comparison only.
Save the reproduction block in the accompanying Draft PR as `r4.py`
in the scratch checkout.

```sh
bash tests/parsing/subsettrans/proof-checks.sh --pilot-individual-lemmas > replay.log
W=$(head -1 replay.log)
(cd "$W" && sha256sum --quiet -c SHA256SUMS)
python3 r4.py "$W"
```

Each path copies the launcher's unit. Each probe writes
one entry and invokes `direct sample indexed` on `src/sample.miz` or
`imported source.parsing indexed` on `src/source/parsing.miz`. The
linked proofs share the entry with the target after the five original
dependencies. The one-item reductions have no imports. The launcher rebuilds offline
and repeats the build with `--locked`.

The #121 replay matched 16 passes and 62 refusals. The new matrix
has 20 cases per target and eight reductions per path. **Per path**
21 exit 0, 32 stop at the theorem, nine at definition uniqueness and
six before collection (47 exit 1). That gives 136 invocations across
both paths. Counts include controls and repeated prefixes. A second
run using the consolidated recipe matched all 136 inputs, stdout,
stderr and exit statuses byte for byte.

No original declaration, pin, axiom, Kernel rule or admission criterion
changed. No original proof credit follows. Assertions remain 1/4,
loops 0/3 and normal returns 0/2. No strict Algorithm execution,
independent R generation or integrated P ⇒ R validation. M1c and G3
remain open.
