# Canonical alpha equivalence for Formal #39 B

**The linked comparison proved the full four-field projection of
[BindingAlphaEquivalence](binding_lemmas.miz#L7-L13).** The
[fragment](binding_alpha.miz) adds 11 private predicates and four
structural theorems for FOL-01/v1 and FOL-02/v1 under ASSURE-06/v1.
All 19 original typed targets remain open. The [#231 collector
rejection](binding_results.md#source-and-comparison-boundary) stands.
This check establishes no typed correspondence and did not retry those
statements. No original declaration, pin, axiom, Kernel rule, trusted
base or binding semantics changed.

## Static comparison with the original source

Expand the [four set fields](syntax.miz#L252-L259) in declaration order.
Use `F` for `S.functions`, `P` for `S.predicates`, `FA` for
`S.function_arities` and `PA` for `S.predicate_arities`. Replace the
signature binder and each leading argument S by those four sets, even
in steps that read only two fields. For just the rows below change the
label prefix `Fol` to `Binding` and the predicate prefix `fol_` to
`binding_`. All other calls, including `fol_prior`, `fol_judgement`,
`fol_context` and `fol_occurs`, use the imported definitions unchanged.

| Index | Original | Private projection | Retained conditions |
| --- | --- | --- | --- |
| 412 | [FolSignatureDef](syntax.miz#L261-L275) | [BindingSignatureDef](binding_alpha.miz#L7-L21) | Finite symbol sets, tagged natural IDs, arity graphs on the exact domains and natural values |
| 413 | [FolTermStepDef](syntax.miz#L284-L294) | [BindingTermStepDef](binding_alpha.miz#L23-L32) | Free ID in G, natural index in d, or declared application with the right arity and prior terms at every slot |
| 414 | [FolFormulaStepDef](syntax.miz#L296-L314) | [BindingFormulaStepDef](binding_alpha.miz#L34-L51) | Declared atom with arity and prior arguments, equality, false, negation, four binary connectives and both binders with prior body at successor depth |
| 415 | [FolStepDef](syntax.miz#L316-L325) | [BindingStepDef](binding_alpha.miz#L53-L61) | Natural row depth and stored judgement paired with its matching step |
| 416 | [FolDerivationDef](syntax.miz#L327-L333) | [BindingDerivationDef](binding_alpha.miz#L63-L68) | Sequence D of length successor of k, every row justified |
| 417–418 | [FolWfTermDef, FolWfFormulaDef](syntax.miz#L335-L351) | [BindingWfTermDef, BindingWfFormulaDef](binding_alpha.miz#L70-L84) | Valid signature, context, natural d and derivation ending at k with exactly the requested code and depth, sort zero or one respectively |
| 419 | [FolWfNodeDef](binding.miz#L8-L14) | [BindingWfNodeDef](binding_alpha.miz#L86-L91) | Sort selects the corresponding formation judgement |
| 420 | [FolAlphaDef](binding.miz#L17-L22) | [BindingAlphaDef](binding_alpha.miz#L93-L97) | Left node well formed and t = u |
| 421–422 | [FolFvDef, FolFreshDef](binding.miz#L49-L62) | [BindingFvDef, BindingFreshDef](binding_alpha.miz#L99-L110) | Both require formation. FV requires a context with exact occurrence membership. Freshness requires a natural ID and nonoccurrence. |

Reversing these substitutions and removing `private` recovered all 11
original definition blocks byte for byte. Restoring the typed quantifier,
predicate names, original theorem header and terminator recovered the
original statement after collapsing whitespace runs. Its raw SHA-256 from
`open theorem` through the semicolon is
`a62a275f369d8637c46acff346270b26e8170a0a2ebeaae192fa0ca81c9e1af3`.
This is a source comparison. The Kernel checked the set statements only.

## Checked proofs in order

- [423, BindingAlphaEndpoints](binding_alpha.miz#L114) takes t as the
  common well-formed code. Equality transports the entire judgement to u
  with the same signature, G, depth and sort. The final row still names
  the same code. Unequal codes cannot be alpha related.
- [424, BindingProjectedAlphaEquivalence](binding_alpha.miz#L136)
  uses formation for reflexivity, 423 for symmetry and the middle code u
  as the shared witness for transitivity. The three conclusions occur
  together under the original single formation premise.
- [425, BindingAlphaCongruence](binding_alpha.miz#L181) transports actual
  occurrence and projected freshness and FV in both directions for the
  same ID and candidate context.
- [426, BindingAlphaFvUnique](binding_alpha.miz#L201) extracts the two
  supplied exact supports, transports the second to t and invokes
  [BindingSupportUnique](binding_results.miz#L4746) at index 325.
  FV existence, containment in G and fresh-name existence remain open.

## Reproduction and limits

Formal parent `d4af65149017e659a9cc6d176e15eabd3d23366d`, tree
`f306540552577a13cdeb59f372d8b5201052bdd1`. The [F0 specification
references](binding.md#authority-and-scope) retain the language pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§9, 10, 12–14 and 16
and the pending parenthesized predicate extension.

For each input copy the seven-file [#236 trial 18 package](binding_formula.md#exact-linked-input).
Append one LF followed by all fragment bytes to `src/fol/binding_results.miz`.
The other six files stayed byte identical. Use the existing indexed
comparator at `6a41df21970ca98c7549e5c134069dd03f91e567`, SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
From the package directory with the exact stripped environment from
#236 trial 18, the command was

```sh
/usr/bin/taskset --cpu-list 8 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_results indexed </dev/null
```

| Trial on 2026-12-26 UTC | Wall / CPU seconds | Exit | Result |
| --- | --- | --- | --- |
| 01, 04:47:42–04:47:55 | 13.344 / 12.821 | 1 | Loaded, then `subset.source.unsupported_or_inconsistent` before Kernel checking |
| 02, 04:48:37–04:48:51 | 14.078 / 14.059 | 0 | 427 collected, Kernel schema 1, zero registration views, empty stderr |
| 03, 04:49:10–04:49:23 | 13.095 / 13.071 | 1 | 427 collected, `kernel.theorem.unproved` on the negative control |

Trial 01 lacked explicit witnesses. The [comparison collector](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3568-L3577)
requires a `take` in each theorem proof block, including nested claims.
Trial 02 changed only the proofs. Trial 03 replaced the alpha premise
and matching assumption of 423 with `t = u` alone. For example, take
`s = fol_two`, `t = u = fol_false` and the remaining arguments empty.
Neither sort branch holds. The rejection gave no failing line.

| Artifact | SHA-256 |
| --- | --- |
| Supplied base entry, 454885 bytes | `6496fc8a68ecd6535688e9ce97cff2e838bb0b036697712892dfa22942affc6d` |
| Trial 02 fragment, 8835 bytes | `eaa72c423026fa1e42f080dd1d99b254628b17a30b3ace63d13ddf9cba6d5980` |
| Trial 02 entry, 463721 bytes | `52d4849fea372f43ebd8c22dfa8de9a95a12d9df523fa10aac3342c79ac20471` |
| Trial 02 stdout | `0b5f96797f2124dd04ac70b73dda869425950fbfe020a3399d688e6d33b69d49` |
| Author index for all three trials | `eff292aea5d778e2060cc93094c733d0686921357013bc29ed0ea0720f4e992a` |

The adjacent author evidence includes `index.tsv`, per-trial packages,
original statements, projections, commands, streams, exit records and
manifests. Trial 02's `order.tsv` associates each new statement with its
indexed proof trace. An initial output filter omitted the foundation
module. Checking the saved output with both namespaces confirmed all
427 indices in order. The first 412 declaration rows match #236 exactly.
Those prerequisites receive no new credit. There was no standalone run,
build, pilot execution, R generation or P ⇒ R validation. No pin acceptance
or reusable proof artifact is claimed. Independent root audit is pending.
