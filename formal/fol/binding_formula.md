# Formula reconstruction determinism for Formal #39 B

**48 new auxiliary theorems passed the linked comparison in trial 18.
All 19 [original statements](binding_lemmas.miz) remain open.** This
[proof fragment](binding_formula.miz) extends [#231](binding_results.md)
for FOL-02/v1 under ASSURE-06/v1. Its 16 private definitions name proof
conditions and a set of bad prefix lengths. No existing source, signature,
axiom, Kernel rule, TCB or pin changed.

## Result and proof

[BindingFormulaUnique](binding_formula.miz#L4613) compares two witnesses
of `fol_rebuild` at sort `fol_one`, the same input and the same local
cutoff. Their outputs agree if their leaf graphs agree at every shared
key `fol_pair(e, x)` for every cutoff e. The graphs can have different
domains and unused entries. The traces can differ in length and order.

[BindingCloseFormulaUnique](binding_formula.miz#L4758) and
[BindingShiftFormulaUnique](binding_formula.miz#L4881) discharge this
compatibility condition from two closing or two shifting certificates
with the same name or amount. At root cutoff zero these certificates
are exactly the existential graph clauses of [FolCloseDef and
FolShiftDef](binding.miz) at formula sort, including the object-level
shape condition on every graph entry. The proofs use the original leaf
rules at the depth of each lookup. They neither build a certificate nor
establish signature-dependent formation or totality. No opening,
freshness, inverse, FV or substitution result follows here. In particular
the reverse inverse still requires freshness on the original open fragment.

| New theorem indices | Proof obligation |
| --- | --- |
| 348, 350–362 | Recover the unique outer tag by pair injectivity. Lift inequality from the empty tag along the singleton chain in [syntax.miz](syntax.miz), covering all 45 pairs of formula constructors. |
| 363–368, 371–375 | Invert both input payloads. Atoms use the same predicate and ordered argument graph via `BindingRewriteArgsUnique`. Equality compares two term rows. Negation and the four connectives compare formula rows. A common wrapper fixes the output tag. `BindingQuantifierEquality` identifies the body and successor cutoff for the two binder witnesses. |
| 378–384, 387–389 | Project actual input heads and exclude every pair of distinct rule families. [BindingFormulaStepUnique](binding_formula.miz#L3739) starts from both full formula steps. It needs earlier term agreement at the current cutoff and earlier formula agreement at all cutoffs. False returns the constant. |
| 390–391, 395–397, 399 | Decode the stored formula judgement by sequence functionality, excluding sort zero. Restrict agreement to each matching position of the second run. [BindingMixedTraceAgreement](binding_formula.miz#L4407) inducts on the first prefix against the entire second run. It advances term agreement at every cutoff via #231 and formula agreement via the new step. A bad successor would have a bad predecessor, and zero is good. |
| 401–403, 406–407, 410–411 | Read both final rows, eliminate both traces and specialize reconstruction to closing and shifting. |

## Exact linked input

Formal parent `203e324161f342072eed1973c220f1063960d848`, tree
`3b1c272c61d21ca0c6554c1305b8f8ba826bc8ef`. The [binding specification](binding.md#authority-and-scope)
records the F0 language pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
§§9, 10, 12–14 and 16 and the pending parenthesized predicate exception.
The original statement file retains SHA-256
`4ded4f1b4cdc007802f6b321bb76cb18653456108cfe841be9aba915c5f7998d`.

Start with a fresh copy of the supplied seven-file `base-package` for
each trial. Its [#231 assembly](binding_results.md#exact-assembly-and-reproduction)
is the complete prerequisite entry. Append one extra LF and then all
bytes of the new fragment to `src/fol/binding_results.miz`. Keep the
other six files identical. Private helpers require this same entry.

| Input or output | SHA-256 |
| --- | --- |
| Base package manifest `base-package.sha256` | `5abd67c7fca94a16ca012a40081664ad0a054ea01b47da520938ad2c6ea9d477` |
| Base entry, 292376 bytes | `a119810e5501a5ad51f6a68ba0fefb55414a3e76a0138101b820d94c8a2e78f7` |
| `binding_formula.miz`, 162508 bytes | `7ef587cf7cb4c011cdbb097eac3238756486e3620727d554e676fd55b98145a6` |
| Trial 18 entry, 454885 bytes | `6496fc8a68ecd6535688e9ce97cff2e838bb0b036697712892dfa22942affc6d` |
| Trial 18 stdout | `d09138c8261bbf3f3d4cadc1ad9886272c882512e6cb44745e8385b94f68338f` |
| Trial 18 manifest | `e2f784974adaa41e08c796b0629c66403e38af0fa21dda974e7100b503572e11` |

Used the existing indexed comparator at
`6a41df21970ca98c7549e5c134069dd03f91e567`, binary SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
From each package directory with the exact stripped environment in
`old-started.json`, empty stdin and one job at a time, the invocation was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_results indexed
```

Trial 18 ran 2026-12-26 04:25:32–04:25:47 UTC, 14.396 s wall and
13.858 s CPU. Exit 0, empty stderr, 412 collected items, Kernel schema 1,
zero registration views. Each new theorem has an indexed proof block.
The first 348 items include the 81 historical binding results and
receive no new credit. No standalone check, build, pilot execution,
independent R generation or P ⇒ R validation was run. No pin acceptance
or reusable proof artifact is claimed. Independent root audit is pending.

## Controls and custody

Both mutations changed only the new fragment. Each collected 412 items
and exited 1 with `kernel.theorem.unproved`. These counterexamples are
mathematical explanations of the expected refusals.

- Trial 19 replaced `binding_shared(P, Q)` in the statement and assumption
  of `BindingFormulaUnique` with compatibility at c alone. At c = 0,
  consider All(Eq(Free(0), Free(0))). Two singleton graphs can disagree
  on the image of Free(0) at cutoff 1 while sharing no key at cutoff 0.
  A term row, an equality row and a binder row then give different outputs.
- Trial 20 changed the last exclusion in `BindingHeadExclusion` to forbid
  a binary head together with the And tag. And(False, False) has both.

The author evidence beside the checkout has `index.tsv`, `results.txt`
and `theorems.tsv`. Each `author/<trial>/` preserves its package, fragment,
original statements, inputs, argv, environment, streams, exit and manifest.
Thirteen overlapping candidates passed. Trial 01 stopped at collection
before adding explicit witnesses. Trials 03–04, 07 and 14 were unproved.
The accepted revisions isolated predecessor inequalities, separated
negation premises and restored the exact stored-row witness guard,
respectively. The Kernel supplied no failing line. Failed batches and
the two negative controls receive no proof credit.
