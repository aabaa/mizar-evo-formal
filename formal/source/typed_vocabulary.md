# Typed public vocabulary consumers

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · unsigned author comparison

**Ten auxiliary proofs passed together in the [new caller](typed_vocabulary.miz).**
The linked comparison collected 86 items, returned Kernel schema 1 on its
built-in TG basis, reported zero registration views under release policy
and exited 0. **No original target closed.** In particular, the attempt to
extract finite attribute symbols from the actual vocabulary premise
collected and remained unproved. No check of the complete source graph,
standalone local proof or reusable theorem receipt is claimed.

## What the caller proves

All numbers refer to the zero-based indexed output of 07-formation.
S and V retain their structure guards wherever they occur. The checker
reads the original public definitions from their providers.

| Row | Proof and original premises | Cited rows |
| --- | --- | --- |
| 76 | [TypWfTypeVocabulary](typed_vocabulary.miz#L6-L9) obtains the vocabulary of the very same S and V from a well-formed T. | 67 |
| 77, 80 | [TypSymbolCases](typed_vocabulary.miz#L11-L15) gives both directions of the radix or attribute test. [TypNonRadixSymbol](typed_vocabulary.miz#L27-L31) eliminates both equality alternatives to characterize attribute membership. | 61 |
| 78 | [TypRadixSymbolLiteral](typed_vocabulary.miz#L17-L21) handles either radix equality at r. In each case r is a symbol and its positive code is a literal. | 61, 68 |
| 79, 81 | [TypAttributesFinite](typed_vocabulary.miz#L23-L25) obtains finiteness from the signed attribute test. [TypApplicableAttributesFinite](typed_vocabulary.miz#L33-L36) derives that test and finiteness for A directly from applicability to T. | 63 and 65, 63 respectively |
| 82 | [TypTermsFiniteContext](typed_vocabulary.miz#L38-L41) obtains signature formation, context formation and finite W from the actual term condition. | 73 |
| 83 | [TypUniverseState](typed_vocabulary.miz#L43-L46) recovers a state at the same U from a supplied universe. This direction provides no witness for U. | 75 |
| 84 | [TypGuardFormation](typed_vocabulary.miz#L48-L52) obtains well-formed T and the term judgment at the original G and d from a guard. | 72 |
| 85 | [TypConjunctionFormation](typed_vocabulary.miz#L54-L57) obtains finite F and the formula judgment for c at the original G and d from a conjunction. | 70 |

These are consequences of the [resolved mathematical fragment](types-registration.md#vocabulary-types-and-facts).
The [pinned language](../../docs/upstream-spec.md) is unchanged at
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See [§§3.2–3.5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md),
[§§6.2–6.3](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/06.attributes.md)
and [§14.7.5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md).
The predicate-parentheses caveat remains. A hand boundary case for row 78
takes distinct radix symbols, no attributes and r equal to the object symbol.
Its negative code fails [TypLiteralDef](types.miz#L114-L123) because the two
positive tags are one, the negative tag is zero and there is no attribute
witness. No invalid variant was executed under this limited dispatch.

## Where the typed derivation stops

* 05 added one theorem to 04. From `typ_vocabulary(S,V)` and
  `typ_symbol(V,p)` it sought the signature, attribute finiteness and
  exclusions, the base graph and its allowed values, membership of p in
  S.predicates with arity one, a finite exact identity domain containing p
  and identity injectivity. Informally [TypVocabularyDef](types.miz#L53-L70)
  supplies P. Its biconditional puts p in P, so its universal implication
  applies to that same p. The attempted proof did not pass. The single
  reduction in 06 removed the symbol premise and all goals except
  `fol_finite(V.attribute_symbols)`. It also failed. This rules out
  attributing the entire difficulty to instantiating the quantifier at p.
* 08 added one different theorem to 07. From `typ_wf_type(S,V,T)` it
  sought exactly the existential in [lines 109–111](types.miz#L109-L111),
  including T's equation, radix alternatives and applicability to L.
  The caller introduces its own bound occurrences. No decomposition of T
  was given. Row 76 passed, but the witness projection did not. Row 81
  therefore cannot supply finite L here for [#225](https://github.com/aabaa/mizar-evo-formal/pull/225)'s
  RegRequirementsExist and RegRequirementsMember. The signed attribute
  branch, declared-base judgments and exact requirements from a well-formed
  type remain open.

All three failures emitted only `Error: "kernel.theorem.unproved"` on
stderr after loading and collection. There was no failing leaf, accepted
Kernel line or release result. The one-theorem differences localize the
inputs, without identifying an internal cause. A failed check supplies no
counterexample.

**Static comparison only.** The [Kernel](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5970-L6001)
adds a guarded equivalence for a cited structure predicate.
[Normalization](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L6728-L6750)
does not unfold that predicate as an unguarded abbreviation.
In 06 the two structure guards, vocabulary atom and eight body conditions
already exceed the [six-atom bound](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L4990-L5005)
of the propositional check. In 08 the [Boolean comparison](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5458-L5497)
treats quantified subformulas as opaque atoms. Occurrences in a fresh
caller can differ from the producer's even for alpha-equivalent formulas.
The [collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L3584-L3600)
also restricts explicit proof-block introductions to trivial guards.
No guard, binder identity, acceptance rule or axiom was changed.

[TypUniverseExists](type_registration_lemmas.miz#L58-L61) still needs both
original premises. Row 82 gives finite W. Run 06 leaves the other finiteness
input to RegFiniteUniverse open. Its earlier set witness uses the grid of
the tags zero and one with the attribute set, adjoins the two positive
radixes to obtain L, then takes the grid of W with L. The earlier
pointwise RegFactCoordinates does not establish the two typed membership
directions in [TypStateDef](registrations.miz#L162-L170) and
[TypUniverseDef](registrations.miz#L251-L258). Neither the combined
quantified attempt nor the supplied-type specialization was repeated.
[TypKnownTypeSound](type_registration_lemmas.miz#L113-L117) needs common
evaluation at the subject, including agreement of witnesses across facts.
Tables with prior rows, environment existence and leaf reconstruction do
not supply that proof. No extra evaluation or trace premise was introduced.

## Reproduction and custody

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [#254 comparator](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
was the prebuilt imported probe, SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
It uses a fixture snapshot. The [earlier quotation](https://github.com/aabaa/mizar-evo/pull/254#issuecomment-8087360355)
is separate historical evidence. No old input or moved quotation ran.
Binder bijection stays design only. No rebuild, test suite, full run,
semantic execution, R generation, P ⇒ R validation, admission or change
to pin, TCB, Kernel, holds or originals. Independent parent audit pending.

Use the archived 07-formation package for source identity. It contains
a Cargo package named formal, version 0.1.0, Rust edition 2021, Mizar
edition 2026, a lock and an empty src/lib.rs. Copy the caller to
`src/source/typed_vocabulary.miz` unchanged. For each provider, map
`formal/` to `src/`, retain the following inclusive lines verbatim,
replace each other byte through the last cut with a space except LF,
and omit the suffix.

| Module | Lines retained | SHA-256 |
| --- | --- | --- |
| fol.syntax | 1–351 | `587753de903b7a50c0776d541d4863e5a50fb20dcb27e2a99f135d0aea3d35b8` |
| source.types | 1–5, 10–157, 166–174 | `877a49822884e94e9f10e4524852c847bbcc352fa3c598c69c1c2f5533e67e35` |
| source.registrations | 1–4, 6, 154–170, 251–258 | `420bfd796f7e8785d8438db6f9fe1661a6acccf881800441545a7c4eab6da4de` |
| source.typed_vocabulary | complete | `fc49f880624c322484d46e5e7473e89fa477c65a66d9a317e78e3a356420e02f` |

This preserves byte offsets, field order and module paths. FolSignature
and TypVocabulary are in their original definition blocks 46 and 5.
Source.types retains block order through TypRequirementsDef. Omitting
TypConclusionsDef changes TypGuardDef's block number. The three
registration definitions have excerpt-local block numbers 0–2.
The scratch Cargo path differs from any full package. No complete symbol
identity equivalence is asserted. There is no alias or alignment item.

The actual command in each package used the absolute paths recorded
in its invocation file. The equivalent command with the same prebuilt
binary named by IMPORTED was

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.typed_vocabulary indexed
```

Each capture used null stdin, offline metadata and hidden GPUs.
The author bundle contains exact raw files and argv, UTC, CPU, streams,
status, spans and before/after SHA-256 inventories per input. Historical
build metadata and the probe source are separate from the new runs.

| Run | Collected | Kernel / release views | Exit |
| --- | ---: | --- | ---: |
| 01-public | — | Missing Cargo on stripped PATH, before load | 1 |
| 02-path | — | PATH restored, metadata rejected missing Cargo target | 1 |
| 03-target | 47 | Empty src/lib.rs restored, schema 1 / 0 | 0 |
| 04-terms | 80 | Schema 1 / 0 | 0 |
| 05-symbols | 81 | Unproved / unreached | 1 |
| 06-finite | 81 | Unproved / unreached | 1 |
| 07-formation | 86 | Schema 1 / 0 | 0 |
| 08-applicable | 87 | Unproved / unreached | 1 |

The first three calls have identical Mizar bytes. The two distinct setup
failures occurred before source load. Successful prefixes overlap. Only
the ten rows of 07 count here.
