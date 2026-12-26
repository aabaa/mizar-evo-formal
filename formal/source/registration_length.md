# A finite length bound for registration growth

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · LIB-01/v1 · Draft, unsigned author comparison

**Run 10 checked five proofs together.** Given a typed seed and universe
built from arbitrary record fields, [TypStateGrowthCarrier](registration_length.miz#L297-L379)
constructs B = U ∖ F and proves B has an enumeration. For **every**
enumeration E of B of length n and every qualifying strict chain of
length k, it produces a graph N satisfying the original
[typ_growth](registrations.miz#L260-L269), places every stored value in U
outside F, and proves **k ∈ n or k = n**. The bound can be fixed before
choosing the chain. No original declaration closes.

## Exactly which inputs are required

* The outer hypotheses are [typ_state](registrations.miz#L162-L170) at F
  and [typ_universe](registrations.miz#L249-L258) at U with common S,V,G,W.
  The two original constructors take nine arbitrary set fields. No law
  identifying arbitrary records with reconstructed aggregates is used.
  The proof uses the universe's state clause for finiteness. The seed's
  own finiteness supplies the second guard of
  [lib_difference](../foundation/collections.miz#L134-L139). No inclusion,
  enumeration, injection, run, fixed point or closure is assumed to construct B.
* In the universal part, let D[i] = X mean fol_value(D,i,X). Require
  D[0] = F, D[k] = H, **H ⊆ U**, lib_enumerates(E,n,B) and
  [reg_strict_chain(D,k,s)](https://github.com/aabaa/mizar-evo-formal/blob/d395b8d5e1dbd6d4f52b369e6f6a0ddc0920ec7d/formal/source/registration_growth.miz#L998-L1011).
  Here s is a successor of k and D is a sequence of length s. Each i ∈ k
  has a successor j and two reads X,Y at i,j with X ⊆ Y, X ≠ Y and
  fol_set_members(Y). The inclusion ranges over objects. This is a
  set-theoretic condition on adjacent reads. **Derivation from the
  actual typed step and trace remains open.**

## Checked argument

Rows are zero-based in the 415-item linked comparison. The three new
private predicates are proof abbreviations. No existing definition changed.

| Rows | Argument |
| --- | --- |
| [407–408](registration_length.miz#L4-L71) | RegGrowthExistsDef names existence of a growth graph. RegStrictGrowth opens the selected injection from [#254](https://github.com/aabaa/mizar-evo-formal/pull/254) row 406. It projects freshness, injectivity and graph shape separately. The same N satisfies all three clauses of public TypGrowthDef (327). The singleton membership used to eliminate the existential holds for every set N. |
| [409–410](registration_length.miz#L73-L188) | RegGrowthBoundDef names the existential conclusion of [TypStrictGrowthBound](type_registration_lemmas.miz#L68-L74). RegStrictGrowthBound combines naturalness with the graph to get a sequence. RegReadKey (371) puts each stored key in k, even without a key premise. The growth clause supplies a fresh value at that key. RegFreshRange (393) puts it in H outside F. Endpoint inclusion transports it to U. |
| [411–412](registration_length.miz#L190-L247) | RegFitsDef groups all five guards of [PlanInjectionComparison](https://github.com/aabaa/mizar-evo-formal/blob/0e19b2c09dd12d980781cd5c6ae4f82220309208/formal/foundation/injection_minimal.miz#L400-L472) (296). RegGrowthLength opens 409 at an actual N. Separation (403) converts the all-row clause into lib_values_in(N,B) (242). TypGrowthDef gives the graph and unrestricted lib_injective(N) (244). The enumeration and natural k complete the comparison. |
| [413](registration_length.miz#L249-L293) | RegStrictLength applies 410 and 412. Its conclusion displays the growth existential and length bound together. The caller supplies neither N nor its properties. |
| [414](registration_length.miz#L295-L379) | TypUniverseDef (326) and TypStateDef (323) give both finite inputs. RegFiniteCarrier (404) uses PlanFiniteSubset (103). Row 90 identifies the exact difference on objects. EcEnumerationExists (223) supplies a repetition-free enumeration via EcEnumerableDef (209). Take the separated set itself. Row 413 applies to every enumeration of that very set. |

Row 406 uses RegFiniteSelection (392) to obtain a list of fresh
values by finite extension and RegSelectedInjection (401) to identify
its graph as an injection. RegSelectedKey (400) and RegFreshUniqueIndex
(382) exclude equal values at different transitions. Thus the range
argument and the length comparison use the same selection. The
enumeration E can differ from N.

The input to row 413 is independent of typing. Row 414 connects the
original typed guards to this finite construction. Neither row uses
a fact about the size of a semantic model. If H omits part of U or one
round adds multiple facts, the injection can miss members of B. For
k = 0 the graph can be empty regardless of the size of B.

## Remaining work

The [three plan targets](proof_plan_lemmas.miz#L18-L33) and
[four closure targets](type_registration_lemmas.miz#L68-L88) remain open.
In particular, the stored-subject elimination and retention attempts in
[#258](https://github.com/aabaa/mizar-evo-formal/pull/258) remain stopped.
We need typed state coverage, inflation and post-state guards at each
strict edge, plus endpoint coverage. The typed universe is supplied here.
Its existence and exact typed next-round construction remain open.
The set candidate from [#252](https://github.com/aabaa/mizar-evo-formal/pull/252)
does not supply the failed combined step existential. Relating the
instance relation and typed rules, handling conflict, extending traces
and transferring [#250](https://github.com/aabaa/mizar-evo-formal/pull/250)'s
set-only leastness and uniqueness remain separate. The finite bound alone
cannot produce the next state or a terminating run.

## Reproduction and source custody

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[SRC-03 authority](types-registration.md#authority-and-selected-fragment),
especially §§17.7.1–3, Chapters 9, 10, 13, 14 and 16 and the
[notation limitation](../foundation/README.md#authority-and-reuse).
The supplied [comparison processor](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
uses the prebuilt imported probe and a fixture snapshot. Its historical
build record names rustc and Cargo 1.99.1. No rebuild in this work.

Use I from [Formal #220](https://github.com/aabaa/mizar-evo-formal/pull/220)
Forms and P from [Formal #254](https://github.com/aabaa/mizar-evo-formal/pull/254)
run 15. The handoff retains both entries. The latter was reconstructed
from the [#242](https://github.com/aabaa/mizar-evo-formal/pull/242) run 05
entry, the #250 suffix, #210 finite_subset lines 19–378, the #252 suffix,
#225 coordinates lines 3853–7007 and the #254 suffix, matching the published
digest. The #250 and #252 step and closure blocks are outside the cuts below.
All line ranges are one-based, inclusive, concatenated with their original
LF bytes and no separators.

In a fresh copy of the 2026 fixture package from the vocabulary comparison
07-formation, retain Cargo.toml, Cargo.lock and the empty src/lib.rs.
Use the following Mizar files under src, creating foundation/ if needed.

| File | Contents |
| --- | --- |
| fol/syntax.miz, foundation/integers.miz, foundation/collections.miz | Complete files under formal/ at the base |
| source/types.miz | Base lines 1–5, 10–157, masked as below |
| source/registrations.miz | Base lines 1–4, 6–66, 154–170, 189–215, 249–269, masked as below |
| foundation/injection_bound.miz | Complete I |
| foundation/enumeration.miz | P lines 1–4, 862–873, 3602–3961, 4089–7243 |
| foundation/registration_length.miz | Assembly below, including all 379 new lines |

For the two masked files, replace each omitted byte through the last
retained line with a space except LF. Omit the suffix. This reproduces
#258's two providers through line 157 and 258 respectively and retains
the original growth block through 269. Only the indicated parts of the
registration source participate. No original module identity for the
full package is inferred.

```bash
{
  sed -n '1,3p' "$P"
  printf '%s\n' 'import .injection_bound;' 'import .enumeration;' \
    'import ..source.types, ..source.registrations;'
  sed -n '4,278p;492,505p;512,933p;965,2720p;2735,2827p;7244,7276p;7310,7381p' "$P"
  cat formal/source/registration_length.miz
} > "$PKG/src/foundation/registration_length.miz"
cd "$PKG" || exit 1
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" foundation.registration_length indexed </dev/null
```

| Run 10 asset | SHA-256 |
| --- | --- |
| Prebuilt imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| I | `5915e639c80657f293155c14da823c7833e89fad15c1302dae06f5f0274b04bd` |
| P | `6407e9886cf2b8127618a7d1b1feaebae079c5c22db81749c6ea48b04681f540` |
| New suffix, entry bytes [80366,94033) | `028d22f716ec397d63efd3211e4fadeb1571c5f6e7e88e90b599026a211a8f82` |
| Complete entry | `002f3ce436e0d410087566b7030169d2653c7dd18472c3f697836b0bac72f52f` |
| stdout | `572797e8835e4a3cfb2ff14e77394e11fb134ad954de61def7cf6eb1c910c053` |
| Raw research manifest, 271 files | `1af13c98c3cb6c40ca376c190ed8046b94d9ecfa86206dbcd2bee9b4c66369b9` |

## Observations and controls

All 13 distinct inputs loaded and collected on 2026-12-26 UTC. Exit 0
gave Kernel schema 1 on the comparison TG basis, zero release registration
views, all indexed rows and empty stderr. Exit 1 gave only the load and
collection lines and `Error: "kernel.theorem.unproved"` on stderr, with
no failing leaf, Kernel acceptance line or release verdict. Counts overlap.

| Input | UTC start | Rows | Exit | Wall / CPU s |
| --- | --- | ---: | ---: | ---: |
| 01 Combined dependencies and growth | 14:24:57 | 406 | 1 | 10.273 / 10.035 |
| 02 Selection dependencies, separate projections | 14:26:11 | 190 | 0 | 2.783 / 2.779 |
| 03 Added range and growth | 14:26:45 | 192 | 0 | 2.887 / 2.884 |
| 04 Combined history, nested comparison | 14:27:42 | 252 | 1 | 4.827 / 4.602 |
| 05 Focused comparison at the selected N | 14:28:49 | 171 | 0 | 2.719 / 2.709 |
| 06 Single-entry composition | 14:29:18 | 253 | 1 | 4.661 / 4.656 |
| 07 One enumeration outside the universal growth test | 14:31:37 | 334 | 1 | 6.344 / 6.139 |
| 08 Specialized finite carrier and enumeration separately | 14:31:56 | 334 | 1 | 6.450 / 6.226 |
| 09 Public injection and registration providers | 14:33:34 | 280 | 0 | 4.889 / 4.885 |
| **10 Added enumeration provider and typed construction** | **14:34:54** | **415** | **0** | **8.086 / 7.855** |
| 11 Wrong graph witness | 14:35:41 | 415 | 1 | 7.134 / 6.929 |
| 12 Equality only | 14:35:48 | 415 | 1 | 7.234 / 6.945 |
| 13 Reversed difference | 14:35:55 | 415 | 1 | 6.949 / 6.926 |

The 07–08 existential formulation stopped after 08. Row 414 instead
proves enumeration existence and quantifies over all enumerations of
the same constructed carrier. The public assembly changes the module
boundaries and the exposed conclusion. The observations do not isolate
a cause for 01, 04 or 06. No stopped historical input was replayed.

Each control changes one suffix line. At line 57, 11 takes D instead of N.
D has successor length even when k = 0. At 257, 12 requires k = n.
For D = [∅,{a,b}], U = {a,b}, a ≠ b, one transition suffices and n = 2.
At 307, 13 requires lib_difference(F,U,B) while retaining the original
witness. For an empty seed and nonempty universe this chooses the wrong
set. These are hand checks of the mutations. Rejection alone proves no
counterexample.

The handoff includes exact packages, pre/post hashes, byte spans, argv,
environment, CPU and wall times, streams, historical probe source and
dependency locks. Shared evidence, tool provenance and capture errors
remain audit risks. Independent [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
parent audit and owner disposition are pending. No local-only, full-package
or official-pin check, reusable receipt, pilot execution, R generation or
P ⇒ R validation. Kernel, TCB, axioms, signatures, rules, pin and HOLD are
unchanged. Keep #39 open.
