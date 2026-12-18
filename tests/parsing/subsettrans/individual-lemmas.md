# Individual coordinate and lookup obligations (#60 R3)

Use a Git checkout containing [the frozen inputs](https://github.com/aabaa/mizar-evo-formal/tree/ee847da5223de616b3cf008236d0e5589ee7c085).
Run from the Formal candidate root with Rust/Cargo 1.99.1, the offline
dependencies of [comparison processor D3](https://github.com/aabaa/mizar-evo/commit/cfa83548dc72d28801ecbad4877794fb18fc4a76)
and UPSTREAM pointing to a Git repository containing that commit.

```sh
bash tests/parsing/subsettrans/test-launcher.sh
bash tests/parsing/subsettrans/proof-checks.sh --pilot-individual-lemmas
```

The second command prints its scratch directory first. Keep the launcher
revision separately from the frozen inputs. The [replay](comparison/individual-lemmas.sh)
archives the original parsing declarations (lines 155–176), prerequisites
and joint proofs from ee847da5. It builds each target separately, using
a small local basis or the five full dependencies through the original
imports. The linked entry contains the proofs and target together.
Each input, stdout, stderr, exit status and the three lock files are
covered by SHA256SUMS. The processor is a comparison only.

## What is proved

Under O [§10.6](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#106-correctness-conditions)
and [§16.6.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#1661-existence-and-uniqueness),
fix arbitrary set inputs and write P(x) for the entire body with x
substituted for the result. Existence requires a set x satisfying P(x).
Uniqueness compares two sets satisfying P(x) and P(y). [Left](comparison/pc_left_lemmas.miz)
and [Right](comparison/pc_right_lemmas.miz) keep the corresponding coordinate
and the non-pair default. [Get](comparison/pc_get_lemmas.miz) keeps the
common value and both missing and conflicting defaults, with no map guard.

Closed cites the existing joint theorem intact. The private solved predicate
packages exactly its two conjuncts. All carries the current input (the key
for Get) alongside the universally quantified law, so it can be specialized
before projection. At uses the same input again. The existence conclusion
is literal. The uniqueness conclusion uses a private predicate whose full
expansion the replay compares against the two substitutions. No target
functor is in scope in these proofs.

## First stops on D3

The same observations apply to all three targets on both paths.

| Stage | Local / linked items | Result |
| --- | --- | --- |
| Through existence | 23 / 210 | Checked |
| Through private-predicate uniqueness | 24 / 211 | Checked |
| Expand uniqueness in the theorem and cite its definition | 24 / 211 | kernel.theorem.unproved |
| Original body with separate citations, or explicit uniqueness unfolding | 25 / 212 | Existence passes, kernel.definition.uniqueness |
| Append the defining property for the actual application | 26 / 213 | Same target stop, use unreached |
| Omit existence or exchange citations | 25 / 212 | kernel.definition.existence |
| Omit uniqueness | 25 / 212 | kernel.definition.uniqueness, same stop as with both |
| Drop the joint citation or replace either input witness by zero | 25 / 212 | kernel.theorem.unproved before the target |

The [single-theorem reduction](comparison/quantified-guard.miz) projects
the second conjunct of a premise. The quantified guard says the candidate
belongs to some member of z. The conclusion repeats the entire guarded
uniqueness premise. It stops at kernel.theorem.unproved. Removing the
reflexive first conjunct or replacing both guards throughout by membership
in z checks. These import-free comparisons isolate a limitation without
diagnosing a unique implementation cause.

The [R2 observations](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7840060565)
remain separate. No proof-free original, pilot execution, independent R
generation or integrated P ⇒ R validation gains credit.
