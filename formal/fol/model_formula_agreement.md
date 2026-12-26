# Agreement at earlier formula occurrences

Unsigned author comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
FOL-03/v1 over FOL-01/v1, 2026-12-26 UTC. Formal parent
`48a28d185e0b06b699708cb79cf02839adf4b7bb`, tree
`492b2ff572cd5497b013269654bbbd60468e81ff`. The [language references and
predicate-parentheses caveat](semantics.md#authority-and-assumptions) at
pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` still apply.

**At fixed body p and successor depth e, the universal and existential
truth tests agree between two histories** under two separate hypotheses.
The [set-only proofs](model_formula_agreement.miz) compare (E,H) before i
with (F,J) before k. Each history must contain a strict earlier syntax row
for the same formula at the required depth, with a table stored at that row.
At every relevant environment, any two such formula occurrences across
histories must give equal values. This second hypothesis is a local
induction condition. Proving it for arbitrary derivations remains open.

## From stored rows to truth

The indices below are zero based in the assembled entry.

| Index | New theorem | Proof step |
| --- | --- | --- |
| 174 | [ModelCoveredFormulaRead](model_formula_agreement.miz#L17) | Open [coverage](model_formula_agreement.miz#L4-L9) at j in i. For that very table V, [ModelFormulaBoolean](model_table.miz#L99-L182) provides a bit at (g,b). Reuse j and V in [FolSemanticPriorDef](semantics.miz#L105-L111). |
| 177 | [ModelFormulaPriorOccurrence](model_formula_agreement.miz#L91) | Expose the strict index of a formula prior and retain its actual table read with sort one. |
| 180 | [ModelFormulaOccurrenceAgreement](model_formula_agreement.miz#L151) | Apply the [row hypothesis](model_formula_agreement.miz#L143-L149) to the two indices j in i and h in k. The indices may differ. |
| 181 | [ModelFormulaPriorAgreement](model_formula_agreement.miz#L215) | For any proposed x, use 174 on the other history at the **same** d,p,g,b. By 180 the bit found there equals x. Reverse the argument for the converse. |
| 184 | [ModelPushedTruthAgreement](model_formula_agreement.miz#L320) | Apply 181 at e,p,g,c and x = one. Each direction takes the source c for that same v. |
| 186 | [ModelAllBodyAgreement](model_formula_agreement.miz#L426) | Apply 184 to every v in D in each direction. |
| 188 | [ModelExBodyAgreement](model_formula_agreement.miz#L501) | Open the outer existential, apply 184 and reuse v. |
| 189 | [ModelNegationAgreement](model_formula_agreement.miz#L575) | Keep t = fol_not(p) and specialize 181 to zero, as in [lines 144–145](semantics.miz#L144-L145). |

The [original formula read](semantics.miz#L96-L103) tests membership of
the pair for one and absence for zero. A missing table supplies neither
witness. Coverage specifies no bit and needs no proposed environment in
its definition because the Boolean law applies to **every** pair for a
given table. This does not certify table shape, environment validity or
the semantic step. The [earlier term proofs](model_agreement.md) concern
sort zero and supply no formula agreement.

## Quantifier correspondence

In [FolTruthClauseDef](semantics.miz#L133-L160) fix D = M.domain, d,e,p,g,b.
Keep the common constructor tests t = fol_all(p) or t = fol_ex(p) outside
the respective comparisons. [ModelBodyRowsDef](model_formula_agreement.miz#L303-L311)
requires fol_successor(d,e), both coverages at e,p and the row condition
at (g,c) for every v,c satisfying the [original push](semantics.miz#L67-L76).
There is no restriction to a sample of D.

For the first history, [model_pushed_truth](model_formula_agreement.miz#L313-L318)
abbreviates the following exact inner test.

```text
ex c being set st fol_push(D, d, b, v, c) &
  fol_semantic_prior(E, H, i, fol_one, e, p, g, c, fol_one)
```

[ModelAllBodyDef](model_formula_agreement.miz#L420-L424) binds v universally
with the guard v in D (lines 154–156). [ModelExBodyDef](model_formula_agreement.miz#L495-L499)
binds v existentially (lines 157–159), leaving c under that binder.
Push already requires v in D. Only E,H,i change to F,J,k. The proof
transports supplied witnesses without needing push existence or uniqueness,
a finite domain, an enumeration or a choice of pushes.

These results stop before constructor inversion, the outer choice of p,e,
typed clause collection and trace induction. The [typed collector
boundary](model_comparison.md#controls-and-limits) was left untouched.
**No original target closed.** In particular [ModelTraceExists and
ModelValueExistsUnique](semantics_lemmas.miz#L12-L28) and the
[universal and existential satisfaction laws](semantics_lemmas.miz#L77-L91)
remain open. No change to original declarations, definitions, pin,
upstream, Kernel, axioms or TCB.

## Reproducing the accepted entry

Use the [12-transport package and prefix map](model_agreement.md#reproducing-attempt-12)
with the same complete linked fol.syntax. Its entire entry of 97,195 bytes
is the prefix of the new src/fol/model_formula_agreement.miz. Use one
blank line between consecutive ranges and no extra line at the end.
Paths below are relative to formal/fol, except for the assembled prefix.

| Input | Inclusive source lines | Entry lines | Indices |
| --- | --- | --- | --- |
| 12-transport entry | 1–2772 | 1–2772 | 0–167 |
| model_table.miz | 73–182 | 2774–2883 | 168–170 |
| semantics.miz | 67–76 | 2885–2894 | 171 |
| model_formula_agreement.miz | 1–600 | 2896–3495 | 172–189 |

| Input | SHA-256 |
| --- | --- |
| 12-transport | `1cd6463d6872ff198ecda850b60dc8212f8f3d3dc51130b04bcdb63b07a6373f` |
| New suffix | `8e909504598a10aea5b70b21cc7416d4f87dc434af3b0821813596c2e8a3e5d8` |
| 10-negation full entry | `c4cba370f1fd6e95e5ba704f4f46e1e73ea1be5a858468c6e7900242673e68c8` |
| Frozen imported probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |

The existing comparison probe at
[6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
ran from each scratch package offline on CPU 5, one thread, GPU visibility
disabled. PROBE denotes that binary.

```sh
/usr/bin/taskset --cpu-list 5 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_formula_agreement indexed
```

**Attempt 10 collected 190 items, Kernel schema 1, release registration
views 0, empty stderr, exit 0.** The new suffix contains eight proved
theorems and ten private predicates. The four intervening items reuse
existing source, including the Boolean proofs with their dependencies.
The probe checked the assembled proofs locally with linked syntax.
No standalone suffix check, full typed import, pin run, rebuild or
standalone replay of earlier inputs.

## Attempts and limits

Of 20 distinct new inputs, 02, 03, 04, 06, 08, 09 and 10 passed.
01 and 05 reached `kernel.theorem.unproved`. The corrections kept the
Boolean witness in the order supplied by the theorem and separated the
prior step (02), then instantiated the row condition at each actual push
with its guard (06). The inline universal premise in 07 stopped at
`subset.source.unsupported_or_inconsistent`. Naming the universal test
and introducing each domain member in a separate claim passed in 08.

The optional binary matrix with both operands (11–12, 193 items) and
equality with four supplied term reads (13–14, 192 items) each remained
unproved after one correction. Separating the two child transfers and
specializing the guarded term comparisons respectively did not close them.
Both branches stopped. Their sources remain in evidence only.

Controls 15–20 each collected 190, reached `kernel.theorem.unproved`
and exited 1. No failing line or countermodel is reported by the probe.

| Control | Reason the change can break agreement |
| --- | --- |
| 15 Compare only true left reads | A false left and true right read escape comparison. |
| 16 Cover the destination at d | There may be no earlier body at e. |
| 17 Compare at b | Truth sets can differ at c despite agreement at b. |
| 18 Compare pushes only for zero | Another domain member can give different reads. |
| 19 Replace the right existential by a universal | Both histories may be true for just one of two values. |
| 20 Replace the right false read by true | Identical false children give opposite negation tests. |

The unsigned author bundle retains exact packages, maps, hashes, UTC
times, resource usage, argv, output streams and exit records, including
failed originals and control diffs. Independent root audit remains pending.
Comparison only under #188 HOLD/NO-RETEST. No pilot execution, R
generation, P ⇒ R validation, push or merge.
