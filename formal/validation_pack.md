# Constructing the row graph for Formal #56

[Formal #56](https://github.com/aabaa/mizar-evo-formal/issues/56) · TR-05/v1 · SRC-06/v1 · FOL-01/03 v1 · unsigned author comparison

**[TvPackGraph](validation_pack.miz#L299-L309) constructs one W from the two
row graphs alone.** The linked comparison checked seven new theorems.
All eleven [original targets](validation_lemmas.miz) remain open.
The checked theorem uses set variables P and R for the two row tables.
Its last clause quantifies over the original `FolSignature` and uses the
actual `tr_row` and `tv_local_rule`. It does not quantify over `TvBundle`.

## What the witness supplies

Assume exactly `fol_graph(P,U)` and `fol_graph(R,U)`. For all i, x and y
the constructed W satisfies `fol_graph(W,U)` and the following read law.

    W[i] = (x,y)   iff   i ∈ U and P[i] = x and R[i] = y

Here each read abbreviates [fol_value](fol/syntax.miz#L213-L229).
This includes the empty domain, equal values, repeated payloads at
different keys and reads outside U. The proof requires neither a supplied
output relation nor enumeration or choice of a global inventory.
It works on arbitrary common domains. [TvBundleDef](validation.miz#L129-L147)
supplies finiteness of U via `fol_context` in the intended application.
No separate `fol_finite(W)` theorem was checked.

The second equivalence uses x = tr_row(G,A,p,K,origin) and
y = tr_row(G,H,r,K,origin). A read of (x,y) from W together with the
[local rule](validation.miz#L110-L124) is equivalent to membership of
i in U, both input reads and that same rule. The same W works for all
signatures, backgrounds and selections. This preserves the distinct
premises and goals on each side. It cannot turn two arbitrary rows into
a legal comparison.

The construction bounds the search by U × (range P × range R) and
separates the pairs whose two values occur at the **same** key.
The eight private definitions name the two set operations, the match,
the output and four auxiliary conditions. The image uses the projection
pattern in [EcImageDef](../checker/rup_transition.miz#L4997-L5003).
The grid and row-shape argument follow [PlanProductGrid and the listing
proof](https://github.com/aabaa/mizar-evo-formal/blob/8fc6d77bdc4c3652d97cfaa3acd7d4b25f241d05/formal/foundation/finite_product.miz#L18-L24).
Both use the existing object presentation of the Kuratowski pair.

| Row in 22-exact | Checked step |
| --- | --- |
| 66 | [TvPackInsert](validation_pack.miz#L30) places both actual values in the bound and inserts their pair. |
| 68 | [TvPackRows](validation_pack.miz#L81) excludes every object outside the required row shape and domain. |
| 69 | [TvPackFunctional](validation_pack.miz#L117) opens two matches and uses each input's functionality separately. |
| 71, 73 | [TvImageCovers and TvPackCovers](validation_pack.miz#L179-L243) locate a value inside a graph's own image and extend a production read using the reference graph. |
| 75 | [TvPackRecover](validation_pack.miz#L253) recovers the key guard and both input reads by pair injectivity, even without functionality. |
| 76 | [TvPackGraph](validation_pack.miz#L299) combines shape, existence at every key and functionality, takes W and checks both equivalences. |

## Application to the original basis, by hand

Fix S, production bundle D, reference bundle E and U. Keep **both**
bundle judgments and [the entire alignment](validation.miz#L152-L170).
The last two alignment conjuncts provide the graph premises for
P = D.rows and R = E.rows. Set B = E.origins.background.

Under those judgments, existence of W satisfying
[TvBasisDef](validation.miz#L174-L186) is equivalent to the following
remaining obligation. For every i in U there must exist G, A, p, H, r,
K and origin satisfying lines 182–184, including the typed local rule.
Indeed, any basis supplies these witnesses by dropping its final read.
Conversely choose W once by row 76. At each i reuse exactly those seven
witnesses. The typed equivalence gives line 185 and the graph clause
gives line 180. Functionality fixes the output at each key even if there
are multiple descriptions of the same pair. No reverse inference about
validity enters either direction.

**This quantifier argument is informal.** Trials 17–19 stopped on the
seven-witness step. Neither the typed bundle judgments nor the complete
basis predicate were checked. The [origin ledger and stage schedule](source/staged_origins.miz#L129-L181)
and [edge licensing](source/conditional_obligations.miz#L212-L224) still
apply separately. In particular no graph from TrExtension to its axiom
was obtained. [The loop](../tracer/validation.miz#L193-L225) still needs
refinement of the reads, rule decision, iteration and updates.

## Scope and prior work

Offline comparison used the [#56 continuation and dependency review](../tracer/proof-continuation-review.md)
and saved PR material. The #24 draft handoff after #17, #19,
#22 and #23 discharges no proof. The stored [#266](https://github.com/aabaa/mizar-evo-formal/pull/266)
work addresses projections. [#273](https://github.com/aabaa/mizar-evo-formal/pull/273)
recovers a set payload from a TV outcome. Neither supplies this graph.
The available local #39 candidates include formation histories at
`7a184be`, products and graph extensionality. The offline scan found no
other packing proof in those checkouts. Live PR state was not refreshed.

The initial signature attempt extended the exact saved
[743fcd3 stage fragment](https://github.com/aabaa/mizar-evo-formal/blob/743fcd3c3969e60c24b664d9b34e6dcf25a3bac8/formal/validation_stage.miz)
from 19-arity, including TvGreatestCandidate, TvUnaryExtension and
TvOldArity. [DefSignatureDef](source/definitions.miz#L63-L78) binds S,N,D
but its pattern orders S,D,N. Compare the [collector's position test](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4044-L4051).
Only scratch inputs 02–03 reordered these independent lets.
No signature result enters the graph proof. The prior background,
selector and projection attempts were not replayed.

## Linked author check

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The unchanged [pin](../docs/upstream-spec.md) is
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, including the
[functor](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [proof](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
rules. Parenthesized predicate notation remains pending. Only the prebuilt
[#254 comparator](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
ran, imported SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
The shared binary and fixture snapshot are trust assumptions.

To reconstruct 22-exact use the saved 19-arity Cargo.toml, Cargo.lock,
empty src/lib.rs and the following modules under src. Append inclusive
LF line intervals from formal/ to the listed headers, each ending in LF.

| Module | Header and source |
| --- | --- |
| fol/syntax | No header, syntax 1–351 |
| fol/semantics | `import .syntax;` then semantics 214–220 |
| source/proof_obligations | `import ..fol.syntax;` then proof_obligations 13–17 |
| validation | `import .fol.syntax, .fol.semantics;` then validation 110–124 |
| validation_pack | `import .fol.syntax, .fol.semantics;` then `import .source.proof_obligations, .validation;`, blank line, foundation/collection_lemmas 115–146, blank line, complete [fragment](validation_pack.miz) |

The entry SHA-256 is `8c6f42cb503377f22c4129486b5a332a372f473df124c9a524a0b27de19dbfb1`.
No open theorem enters the package. The actual command from each package
directory used ENTRY=validation_growth for 01–03 and validation_pack thereafter.

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" "$ENTRY" indexed </dev/null
```

Nine of 25 distinct inputs exited 0 with Kernel schema 1, zero release
registration views and empty stderr. Only 22 counts. All other inputs
exited 1. U below means `kernel.theorem.unproved` with no failing leaf
reported. Numbers after U or pass are collected items.

| Trials | Result in order |
| --- | --- |
| 01–03 | Original loci rejected with `checker.definition.loci`, reordered U 80, split sides `subset.source.unsupported_or_inconsistent`. Stopped. |
| 04–07 | Insertion U 69, explicit witness pass 69, fixed-pair uniqueness stopped at intake, common witness pass 70. |
| 08–09 | Joint slot proof U 72 twice. Stopped. |
| 10–14 | Shape U 71, abstract grid pass 72, direct match comparison pass 73, range U 76, named location pass 77. |
| 15–16 | Graph pass 78, typed conditional pass 78. |
| 17–19 | Seven witnesses U 81, malformed intermediate edit in the guard of r failed syntax, corrected split U 83. Stopped. |
| 20–22 | Inverse U 79, grouped reads pass 80, final equivalences pass 77 after removing unused lookup and fixed-pair helpers. |
| 23–25 | Three separate mutations of the final statement, each U 77. |

For 23 swap the output coordinates on line 303. One key storing 0 and 1
respectively distinguishes their order. For 24 replace the reference
key by zero on line 304. Take U = {1} with one value on each side.
For 25 omit the local rule on line 309. Use one aligned pair with p = 0
and r = 1. The empty set is neither 1 nor an And code, so the local
rule fails although the rows are stored. These are hand counterexamples.
Rejection alone gives no such proof.

The separate author archive retains every package, source spans, hashes,
argv, environment, UTC interval, exit and both streams. Independent root
audit and Draft review remain pending. No build, standalone local or pin
check, pilot or Checker execution, R generation, P ⇒ R validation,
qualification, Kernel, TCB, axiom, eligibility, HOLD or product change.
