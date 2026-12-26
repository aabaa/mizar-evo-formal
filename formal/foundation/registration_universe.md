# Finite registration universe for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**Unsigned author comparison, ASSURE-06/v1 and SRC-03/v1.** The linked
comparison Kernel checked the [finite witness](registration_universe.miz#L468-L529)
and [pointwise fact equivalence](registration_universe.miz#L539-L579) in the
same 344-item entry. Run 15 is the delivered fragment. It contains eight new
proofs and six private predicates. The two results use the same literal
carrier. Combining them under the quantifiers is an informal inference below.
[TypUniverseExists](../source/type_registration_lemmas.miz#L58-L61) remains open.

## Construction and checked scope

Let A, o and s be the sets substituted for V.attribute_symbols, V.object_symbol
and V.set_symbol. W is the supplied set of subjects. The only premises for
existence are fol_finite(A) and fol_finite(W). Use the following abbreviations
for the actual terms in the witness.

```text
T = prod_adjoin(prod_adjoin(fol_zero, fol_zero), fol_one)
D = lib_grid(T, A)
L = prod_adjoin(prod_adjoin(D, typ_positive(o)), typ_positive(s))
U = lib_grid(W, L)
```

Rows are zero-based. The line links refer to the delivered suffix.

| Rows | Checked statement and proof |
| --- | --- |
| [330–331](registration_universe.miz#L5-L70) | EcZeroNatural supplies naturalness. The empty graph and length zero witness [FolFiniteDef](../fol/syntax.miz#L237-L244). Two PlanFiniteAdjoin instances give finite T. Its members among **all objects** are exactly zero and one. They are distinct by zero's membership in one and emptiness of zero. The distinction block at lines 51–68 is from [examples](examples.miz#L241-L258). |
| [332–334](registration_universe.miz#L72-L198) | RegProductDef and RegHasProductDef name the finite product condition and its existence. PlanFiniteProduct supplies C. PlanProductGrid characterizes the particular grid. C and the grid have set representatives for every object member, by finiteness and the grid law respectively. The two guarded inclusions thus extend to all objects. Extensionality transfers finiteness to the grid. The singleton guard on C is reflexive. |
| [335–336](registration_universe.miz#L200-L263) | RegCodeDef binds the tag at fixed p. RegPolarityCode proves that a tag in T with l = fol_pair(tag,p) exists iff l = typ_positive(p) or l = typ_negative(p). Both tag witnesses are explicit. |
| [337–338](registration_universe.miz#L265-L359) | D is finite and has only set members. RegCarrierDef requires finite L, all its members sets and the exact disjunction of the two positive radixes and prod_pair(l,T,A). RegLiteralCarrier proves it for the two actual adjoins. |
| [339–340](registration_universe.miz#L361-L464) | RegLiteralDef has the [TypLiteralDef body](../source/types.miz#L119-L123) with only the three field substitutions. RegLiteralContent proves l in L iff reg_literal(A,o,s,l) for every set l. It reads a product row at its own p and rebuilds one from the tag witness at that same p. |
| [341](registration_universe.miz#L466-L529) | RegFiniteUniverse takes L and U as above. It proves reg_carrier(A,o,s,L), U = lib_grid(W,L), fol_finite(U), fol_set_members(U) and, for every set a, a in U iff there are sets t in W and l in L with a = fol_pair(t,l). |
| [342–343](registration_universe.miz#L531-L579) | RegExactDef names the literal equivalence. For **any** reg_carrier(A,o,s,L) and any W,t,l,a, RegFactCoordinates proves the equivalence below using RegLiteralContent and TypFactDef. |

```text
t in W & l in L & a = fol_pair(t,l)
  iff
t in W & reg_literal(A,o,s,l) & a = typ_fact(t,l)
```

## Informal composition and open obligations

- For each set l, PlanProductGrid on D gives witnesses b in T, p in A
  with l = fol_pair(b,p). Keeping p and using row 336 replaces existence
  of b by exactly the two signs. Conversely take the witness b supplied
  by row 336 for the declared p and use the grid law. This explains the
  signed-grid equivalence. The standalone general RegSignedGrid block
  did not pass. The checked full literal proof uses the fixed T directly.
- For a set a in U, keep the witnesses t and l of row 341 and apply row
  343 left to right. For given t in W and admissible l, set a = typ_fact(t,l).
  Apply row 343 right to left and supply those t,l to row 341. Thus every
  required fact occurs and every stored fact has an existing subject.
  This is the set content of [TypStateDef](../source/registrations.miz#L162-L170)
  and [TypUniverseDef](../source/registrations.miz#L251-L258). The combined
  quantified RegUniverseGrid block did not pass. No term is generated.
- For a negative code at p, equality with any positive code would equate
  zero and one by [PlanPairInjective](collection_lemmas.miz#L130-L146).
  Equality with a negative code at q forces p = q. Thus a negative code
  belongs precisely when p is in A. The separate RegNegativeLiteral
  corollary remained unproved. [TypVocabularyDef](../source/types.miz#L53-L70)
  excludes o and s from A. Without that exclusion a radix also declared
  as an attribute would have its negative code. With A empty only the two
  positives remain, and with W empty there are no facts. These are hand
  deductions from the definitions.
- The original typed premises would supply both finiteness premises via
  TypVocabularyDef and [TypTermsDef](../source/registrations.miz#L154-L160).
  All their other requirements, including term formation, remain in the
  typed theorem. The reported duplicate alias and unsupported collector
  on the typed route were outside this run. No typed imports, class
  stand-ins or typed bridge were attempted. No claim for step monotonicity,
  strict growth, the bound, semantics or the rest of #39.

## Exact assembly

Formal base `c3882e7fd066e39a2b55cfa933e445d3f4ef00d4`, tree
`c452ddd54d8883d59a5b2e31b4be0f8aa6d5889d`. The
[specification pin](../../docs/upstream-spec.md) remains
[`22d63fd0673b9b00e589ef4c363f67ca350277ec`](https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en),
Chapters 9, 10, 13, 14 and 16. Parenthesized predicate notation retains
the [existing limitation](README.md#authority-and-reuse).

P refers to the retained #221 author evidence for run `10-product` in the independent custody record.
The product, general product and union manifests passed SHA-256 checks.
The product input/after records, raw indexed streams, prior stream hashes
listed in the product handoff and the fixed tool records matched. P has 326
items ending in PlanFiniteProduct. No old standalone check was run.

Concatenate whole lines including LF in this order, with no inserted bytes.
Byte ends are exclusive. P's module name and all its imports stay intact.
The constructor excerpts retain their original spelling and visibility
in this scratch module only. They have a different module identity from
the original source declarations. The original pair proof uses the existing
LibMembersDef and LibCodeDef in P.

| Input | Entry lines | Entry bytes |
| --- | --- | --- |
| P/package/src/foundation/finite_product_full.miz 1–7511 | 1–7511 | 0–232965 |
| [types.miz 16–25](../source/types.miz#L16-L25), rows 326–327 | 7512–7521 | 232965–233182 |
| [types.miz 31–35](../source/types.miz#L31-L35), row 328 | 7522–7526 | 233182–233282 |
| [collection_lemmas.miz 130–147](collection_lemmas.miz#L130-L147), row 329 | 7527–7544 | 233282–233860 |
| [registration_universe.miz 1–579](registration_universe.miz), rows 330–343 | 7545–8123 | 233860–254382 |

P contains ProdAdjoinDef at 815–819, PlanFiniteAdjoin at 1032–1141
(row 118), PlanFiniteUnion at 2281–2326 (156), LibGridDef at 2342–2347,
ProdPairDef at 3111–3115, PlanProductGrid at 3117–3170 (176),
EcZeroNatural at 4159–4205 (213) and PlanFiniteProduct at 7460–7511 (325).
The package's three full dependencies match the base Git blobs at
formal/fol/syntax.miz and formal/foundation/{integers,collections}.miz.

| SHA-256 input or output | Digest |
| --- | --- |
| P entry | `471a8730e8146439c9d5291bf9f10fbea0bb9495a9144fede7c553f739afb88f` |
| Delivered suffix | `5858c17262715ab063f0c1e8eb3b5ea55e4fb9079675f14757550fce03f26c13` |
| Run 15 complete entry | `499fcdeebcba00643f870f8935ae724582f068e673b980e5bf08ee1b82743123` |
| Run 15 inputs.json and after.json | `f81cf43d0c32faa76b2b49d49280dde37ee0283dc1919caafc313949e4ffe6a9` |
| Run 15 stdout.txt | `e96be82b853c45a01d874ab9f1f7d12eda90f92db4e4f4b0eacea1ee0d18f233` |

## Comparison and evidence

The fixed [comparison revision](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
used the prebuilt imported probe, SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
P's tool archive includes the probe, locks and rustc 1.99.1 record.
The shared binary, synthetic snapshot, source assembly and capture code
can hide common errors. Independent read-only audit matched 287/287 manifest entries, the delivered 20,522-byte suffix to the 344-item accepted entry, and the exact retained product prefix.

For every input a fresh regular seven-file package copied P's manifest,
lock, empty src/lib.rs and three dependencies byte for byte and replaced
only the entry with the concatenation above using that run's suffix.
From its package root, stdin /dev/null, inherited HOME and PATH, offline
Cargo, one job, Rayon and OpenMP each one thread, GPUs hidden, the command was

```sh
imported=<fixed-comparison-binary>
/usr/bin/taskset -c 4 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.finite_product_full indexed
```

UTC on 2026-12-25. All loaded. Exit 0 means Kernel schema 1, release
registration views 0, complete indexed rows and empty stderr. Exit 1
means no successful Kernel or release result. Run 04 stopped at
`subset.source.unsupported_or_inconsistent` before collection.
Other failures reported `kernel.theorem.unproved` without a failing leaf.

| Input | Start UTC | Wall s | Collected | Exit |
| --- | --- | ---: | ---: | ---: |
| 01-tags | 23:34:33.329 | 7.742 | 332 | 0 |
| 02-grid | 23:35:05.744 | 6.891 | 335 | 1 |
| 03-grid | 23:35:35.515 | 8.075 | 335 | 0 |
| 04-signed | 23:36:07.964 | 6.996 | — | 1 |
| 05-signed | 23:36:33.779 | 7.076 | 338 | 1 |
| 06-signed | 23:37:09.636 | 7.266 | 338 | 1 |
| 07-code | 23:37:51.588 | 7.898 | 337 | 0 |
| 08-carrier | 23:38:33.985 | 8.031 | 339 | 0 |
| 09-literals | 23:39:09.385 | 8.324 | 341 | 0 |
| 10-universe-grid | 23:39:56.465 | 7.518 | 343 | 1 |
| 11-universe-grid | 23:40:21.247 | 7.320 | 344 | 1 |
| 12-universe-grid | 23:41:09.125 | 7.340 | 344 | 1 |
| 13-witness | 23:41:45.761 | 7.341 | 342 | 1 |
| 14-witness | 23:42:11.898 | 8.278 | 342 | 0 |
| 15-coordinates | 23:42:34.807 | 8.283 | 344 | 0 |
| 16-negative | 23:43:11.966 | 7.399 | 345 | 1 |
| 17-negative | 23:43:45.371 | 7.587 | 345 | 1 |
| 18-negative | 23:44:18.717 | 7.480 | 347 | 1 |

Corrections addressed the following proof steps. The probe did not identify
a unique cause for individual refusals.

- 02 → 03 gave the object representatives separate guarded inclusions.
- 04 → 05 named the quantified tag premise to avoid a repeated bound
  variable in the assumption. 06 separated the two constructor equations
  and existential introductions. Stopped the general signed-grid block.
- 10 → 11 named the quantified literal equivalence before specialization.
  12 used an explicit pair law and transferred an already stored pair
  to the fact code. Stopped the combined state and coverage block.
- 13 → 14 proved grid finiteness separately before combining the witness
  clauses. This reduces the last citation set within the comparison
  [propositional bound](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L4963-L5001).
- 16 → 17 compared the two codes through a shared literal variable.
  18 isolated the signed disjunction and declared-symbol witness. Stopped
  the standalone negative corollary. The delivered suffix matches 15 exactly.

Each `author/<input>/` preserves its package, suffix, inputs, start record,
invocation with exact environment, UTC, resource use, exit and stream hashes,
raw stdout and stderr, after-record and result. `spans.tsv` records suffix
and entry lines, byte intervals and block digests for every attempt.
`prior.json` binds the prior manifests and final product files.
From the isolated repo, `python3 -B ../verify.py` checked the 18 distinct
inputs, source spans, exact projection substitution, hashes, logs, witnesses
and citations. The old 326 indexed rows match. In run 15 the prior entry
proof traces match after a uniform +11662 shift of printed variable and
binder identifiers. The actual prefix bytes and raw streams are preserved.
Check the handoff with `sha256sum -c SHA256SUMS` from the evidence directory.

No build, official-pin test, local-only test, additional control, pilot
execution, R generation or P ⇒ R validation. Proofs are relative to the
comparison Kernel and its basis. No assumption of foundation consistency
or production correctness is discharged. No public source, import, pin,
Kernel, TCB, axiom, authority, qualification, #188 signature or HOLD change.
