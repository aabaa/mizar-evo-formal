# Definition introduction and old symbols

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · SRC-04/v1 ·
FOL-01–03/v1 · SRC-03/v1 · unsigned author comparison · HOLD

**Four new helper proofs passed the linked comparison. No original target
is admitted.** The [originals](definition_lemmas.miz) and all providers
are unchanged. The drafts below have no consumers. The five gate statements
and `DefSignatureExists` match the original theorem text byte for byte
between `open ` and the final semicolon.

## Checked empty graph

[Run 40](definition_bundle.miz) checked 116 items, Kernel schema 1,
zero registration views, exit 0. The four final rows are indexed from zero.

| Row | Proof | Result |
| --- | --- | --- |
| 112 | DefEmptyObligationGraph | The length-zero empty sequence enumerates the empty graph. No pair is stored. |
| 113 | DefEmptyGoalsSatisfied | Every stored goal satisfies the closed truth test, vacuously. |
| 114 | DefNoKeysUnique | Row shape forces any graph over the empty key domain to be empty. |
| 115 | DefNoKeysConstruction | One finite graph witnesses uniqueness and both the exact obligation and satisfaction clauses for every declaration and interpretation. |

The hand application to [DefRequiredDef and DefObligationsDef](definitions.miz)
takes K = O = fol_zero for predicates and for equals without coherence.
The declaration supplies formation, the applicable kind supplies the key
test, and row validity follows directly from row absence. Runs 12–14
did not check that typed composition. Other cases still need actual
closed goals and finite graphs on the required keys. Empty goals give
no static return typing, authentication or release.

## Drafts and hand arguments

* [Release and availability](definition_release.miz). Release entails
  membership of D itself in J. Keep its witness a. For every object p,
  membership in C is membership in B or in {a}, hence membership in B
  or equality to a. Without import, availability supplies a position i
  with both the specified read and i in site, contradicting the strict
  exclusion premise.
* [Inhabitation](definition_gates.miz). The last admissibility conjunct
  supplies type evidence. Its mode implication uses D.body. Its first
  implication covers parameter types for 0, 1, 2 and its second covers
  returns for 1, 2. All use the same R and full normalized type.
* [Signature construction](definition_signature.miz). This proof continuation
  uses the [pair and graph proofs](../foundation/collection_lemmas.miz#L115-L189)
  and [singleton, successor and append proofs](../../tests/parsing/subsettrans/singleton.miz#L11-L715)
  with [SrcSeq1Def](syntax.miz#L263-L267). Append the symbol to an enumeration
  at its old length. Functionality at every earlier index and at the last
  index excludes extra values. Insert the unary row into the selected
  arity graph. Pair injectivity identifies the new coordinates. Graph
  lookup and freshness exclude any old row there. The declaration supplies
  the symbol code and the other two fields are copied. The full continuation
  needs those proofs in scope and has no linked verdict.
* [Reduct component](definition_lookup.miz). For either old symbol class,
  take the common table W from DefReductDef. Both interpretations give
  graphs. PlanGraphLookup on the new row gives new symbol membership.
  In either graph a candidate table T at that key equals W by functionality,
  so the very same T is stored in the other graph. Equal carriers then
  preserve each application or atom witness at fixed prior tables.
  This hand argument uses no arity agreement or open theorem. It does
  not transfer whole traces. Formation in both signatures remains
  essential for [DefOldFormulaPreserved](definition_lemmas.miz).

## Comparison boundary

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`. The
[specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. The supplied vocab07 metadata
identifies comparison processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
The fixed imported binary has SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.

From each saved package, with Cargo on PATH and CARGO_NET_OFFLINE=true,
the run 40 command was

```sh
taskset --cpu-list 6 prlimit --cpu=60:60 -- timeout --signal=KILL 60s "$fixed/imported" source.definition_bundle indexed
```

The author evidence preserves 42 distinct packages with invocation,
raw output, input hashes and half-open byte mappings. Run 40 retains
the client imports and proofs and exact typed dependency blocks from
syntax, integers, binding, semantics, types and definitions. Unused
regions are blanked or cut. No original open theorem enters the package.
Runs 11, 28 and 38 overlap run 40. Controls 35, 36 and 42 respectively
demanded an empty graph on one key, tested nonrows for truth and extended
uniqueness to a different domain. All reached `kernel.theorem.unproved`.

Run 01 had a malformed client comment. Corrected full imports stopped at
`path.DuplicateAlias` (02). The release slice stopped at
`checker.definition.loci` (03), availability at
`checker.definition.operand_type` (04–05). Inhabitation and reduct
projections returned `kernel.theorem.unproved` (06–10), without identifying
a failing leaf. Shared lookup and enumeration stopped at
`subset.source.unsupported_or_inconsistent` (16–17, 41). Draft composition
beyond these stops is unchecked. No local-only or pinned acceptance,
model expansion, conservativity, pilot execution, R generation or
P ⇒ R validation is claimed.
