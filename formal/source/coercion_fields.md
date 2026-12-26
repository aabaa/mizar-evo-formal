# Coercion along a finite path in SRC-05/v1

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · unsigned author comparison · 2026-12-26 UTC

**Every nonempty interval of an adjacent chain gives a direct implicit
coercion on the supplied fields.** The term is unchanged, target facts
are included in source facts, and a strict comparison in the opposite
direction is impossible. A second proof joins two steps even when the
middle closure comes from independent fixed runs with different lengths.

Run 16 checked [18 new auxiliary proofs](coercion_fields.miz) and 11
private definitions in a 154-item linked comparison. The original typed
[CoeCannotNarrow and CoeIdentity](elaboration_lemmas.miz#L60-L66) remain
open. The earlier #39 comparison at Formal `6bb92df9d4000826645858659c1c336c4a93463d`
records a [collector restriction on mixed binders](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L2991-L3013).
I used the field projection without retrying typed intake. The old
resolution proofs and stopped singleton and hidden-witness attempts were
not run. No Template fallback was needed.

## How the fields correspond to the old source

This section is an **informal conditional correspondence**. Use the
[original fragment](elaboration.md#coercions-retain-the-term-and-change-dispatch)
under [pin](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
§§19.2–19.3.1 and 13.8.7. Retain the predicate grammar caveat and the
documented ambiguity of the §19.3.2 example. Freeze S, V, R and G.

* Supply p = V.set_symbol and q = V.object_symbol, distinct by
  [TypVocabularyDef](types.miz#L53-L69). Supply the actual decompositions
  T = typ_type(r,A) and U = typ_type(s,D), with r,s each p or q by
  [TypWfTypeDef](types.miz#L104-L112). Every decomposition must give the
  same fields. Mathematically this follows from [TypTypeDef](types.miz#L26-L29)
  and [pair injectivity](../foundation/collection_lemmas.miz#L115-L146).
  The comparison attempt to prove that connection failed.
* Supply **the unique successful [SpcClosureDef](specificity.miz#L8-L28)
  result for each type**, H for T and K for U. In particular, for every
  set Y, spc_closure(S,V,R,T,Y) iff Y = H, and likewise for U and K.
  The database is conditional-only and its activation and visibility
  must be authenticated independently. Use all signed requirements and
  the positive radix on Free(0), empty extra antecedent, context one and
  W = {Free(0)}. Keep formation, finiteness, trace, fixed-point and
  nonconflict requirements. Failure to close supplies no usable row.
* Supply X with t ∈ X iff fol_wf_term(S,G,fol_zero,t) on every term
  considered. Only the terms of this finite comparison need be covered.
  No set of all terms or computation of this test is required.

With those inputs, the first existential of [SpcLeDef](specificity.miz#L30-L41)
reduces to r = s or (r = p and s = q). The second reduces to K ⊆ H
using [object inclusion](../fol/syntax.miz#L179-L183). Conversely the
supplied decompositions and successful closures witness both existentials
when the tests hold. The same argument with the fields exchanged is
essential under the negation in [SpcStrictDef](specificity.miz#L43-L49).
Thus strictness means forward comparison and failure of the reverse.
It need not involve a change of radix.

[CoeImplicitDef and CoeQuaDef](coercions.miz#L9-L26) now give exactly
[the two field tests](coercion_fields.miz#L26-L36). Implicit requires
t ∈ X, u = t and forward comparison. The shared radix existential for
`qua` is equivalent to r = s, using the same decompositions in both
directions. The new definitions are uniform over arbitrary fields.
They neither construct nor authenticate any of these inputs. For a
subsequent step out of U use K, even after `qua`. Reusing H there could
restore a fact that U lacks.

## Checked statements

Rows are zero-based in run 16. The only earlier theorem dependencies
cited directly by the new proofs are RegClosureUnique (124),
RegClosureLeast (123) and RegMissingEdge (96). No open theorem is used.

| Rows | Proofs and conclusions |
| --- | --- |
| [130–131](coercion_fields.miz#L38-L46) | CoeCannotNarrowFields excludes any implicit T to U step when U is strictly below T. CoeIdentityFields gives t = u for every projected `qua`. |
| [132–134](coercion_fields.miz#L48-L93) | CoeRadixChange forces p to q and excludes the reverse for unequal compatible radixes. CoeRadixCompose proves radix composition. CoeFieldsCompose combines it with L ⊆ K ⊆ H. |
| [135–136](coercion_fields.miz#L95-L201) | CoeImplicitCompose gives the endpoint step and t = v with the same middle radix, closure and term. CoeJoinRuns derives K = N for the two middle results and then the same conclusion. |
| [137–138](coercion_fields.miz#L203-L265) | CoeClosureTest gives K ⊆ H iff F ⊆ H for fixed H and a supplied closure from F to K. CoeSeedComparison restores the independent radix test on the right of that equivalence for the projected order. |
| [140](coercion_fields.miz#L267-L326), [147](coercion_fields.miz#L468-L504) | CoeReadAt and CoeTableAt recover the stored A at a key from the graph, row and A ⊆ B, with the latter theorem deriving the bound from the table condition. |
| [142, 144–145](coercion_fields.miz#L328-L466) | CoeLinkCompose specializes implicit composition to table reads. CoeReachAt characterizes the cut at each key. CoeReachNext proves preservation across one actual edge. |
| [150–151](coercion_fields.miz#L506-L696) | CoeFinitePath proves the direct link at any i ∈ z with both keys in the path. CoePathGuards gives equality of terms, the directed radix test, C[z] ⊆ C[i] and failure of strict reverse comparison. |
| [152–153](coercion_fields.miz#L698-L787) | CoeOutsideQua proves an implicit step outside this same-radix fragment must be a strict set to object widening. CoeQuaCompose gives a single `qua` and t = v for two matching `qua` steps. |

### What the run premises buy

Use the accepted set relation from `400b5593e2d052b4b197666026195ffbb8c7458e`,
run 14. In row 136 both reg_closure witnesses use **one W,p,q,J,F**.
Each supplies a sequence of successor length starting at F with the
specified steps, its own final read and a fixed step at that value.
The result follows by uniqueness, even with histories D and E and
endpoints at i and j. The source and final closures of the composed
step remain supplied. In rows 137–138 only the target has to supply
a run. Leastness gives F ⊆ K and, if F ⊆ H and H is fixed, K ⊆ H.
The converse uses F ⊆ K ⊆ H. No target closure existence follows from
the seed test.

For application to [TypStepDef through TypClosureDef](registrations.miz#L205-L238),
J must contain the pair (A,b) exactly when some r ∈ R and t witness
typ_instance(S,V,fol_one,W,r,t,A,b). The prior set relation retains old
facts, uses the set-to-object singleton rule and applies a J row only
with its full antecedent included. Carry the [same seed](types.miz#L150-L157)
for the middle type through both runs. Construction of J, uniqueness
of that seed from the original type, typed lifting and successful
closure existence remain open. RegClosureUnique alone supplies none of
those premises.

### Finite paths

Take n the [successor](../fol/syntax.miz#L206-L211) of k. P, C and T
are graphs on n of radixes, successful closures and terms. Here T names
the term graph. Supply a common set B containing every member of every
stored value, for example the union of the three ranges taken together.
The bounded read separates x ∈ B belonging to every value at that key.
At a stored key functionality and the bound make it exactly the stored
set. Row 147 justifies this interpretation separately. The path proof
itself uses the same read expression for both occurrences of a position.
It assumes no ordering of nonadjacent positions.

For each j ∈ k and h ∈ n with fol_successor(j,h), require the implicit
test on the two rows. Fix i ∈ n. Separate i and the positions admitting
a direct projected step from i. If z ∈ n with i ∈ z were missing, the
earlier minimum-gap proof would give adjacent j,h leaving this set.
From j = i the edge itself reaches h. Otherwise composition reaches h.
This contradicts the exit. Since z ∉ z, membership of z now gives the
direct step. There is no assertion of a step on a zero-length interval.
Supplying actual type and term projections at each position is still
necessary for the old interpretation.

Neither [CoeUseDef](coercions.miz#L28-L37) classification nor semantic
guard preservation follows. No assumed SpcTransitive, SpcGuardSound,
cluster soundness, authorization, Structure view, narrowing conversion
or [successor specification equivalence](../../docs/migration-assurance.md#tg-sethood-and-static-typing).

## Reproduction and evidence

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The supplied prebuilt
[imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
has comparison revision [6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
by supplied provenance. No build. Use the model-push package's Cargo.toml,
Cargo.lock, empty src/lib.rs and full src/fol/syntax.miz. In a fresh
package assemble src/source/coercion_fields.miz in this order, inclusive
LF lines with no added bytes.

1. [New fragment](coercion_fields.miz) lines 1–3.
2. From the **assembled** run 14 src/foundation/registration_closure.miz
   referenced above, copy just the following dependency spans in order.
3. Append fragment lines 4–787. Its first new definition follows the
   imported dependencies in the same entry, so private citations are local.

```text
5-9 13-44 52-62 280-287 290-298 301-360 363-491 494-504 507-671
685-689 692-737 862-872 894-937 944-947 968-1016 1082-1172 1175-1254
1257-1315 1318-1552 1555-1641 2445-2584 2903-2922 2969-3123 3126-3145
3148-3205 3208-3308 3311-3387 3475-3479 3482-3529 3532-3601
```

| Input or output | SHA-256 |
| --- | --- |
| Supplied imported | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Run 14 dependency source | `2f2bc417b165391a2579c766cbdda58405fdaccd0c4a8644986ae7b5d6083314` |
| fol/syntax.miz | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| Delivered proof fragment | `07dea9c7324f46e63a19f6c49aa43b1aa914eb0e3206feb9a4abdca184cb7694` |
| Run 16 assembled entry | `92443863b30fcd3b1fc2bf74021edb0c0857fd7dd3aaeb74109a717b81fd9aaa` |
| Package manifests before and after | `972edabd070f7324d24fc5ed1964d0d92d2fae4518bf50dd21d77f67b70e47ac` |
| Run 16 stdout | `b51cdfc8a60c912b25df42e70bd2224bd3364ba6c363d06a68833cc7578be787` |

Equivalent command from that package with the recorded binary path.

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$HOME/dot-f39-evaltable.aLExR01a/fixed/imported" \
  source.coercion_fields indexed </dev/null
```

Run 16 started at 15:48:25.972963 UTC and exited 0 after 1.6161 wall
and 1.6140 CPU seconds. All passes returned Kernel schema 1 on the
comparison TG basis, zero release registration views, indexed rows and
empty stderr. All refusals loaded and collected, then exited 1 with
`kernel.theorem.unproved`. The diagnostic gives no failing leaf or
counterexample. Counts overlap.

| Cases | Collected | Result |
| --- | --- | --- |
| 01 | 69 | Projected exclusions, identity and radix laws passed. |
| 02–04 | 76, 70, 75 | Combined extension failed. Isolated matched composition with a separate subset claim passed. The independent type decomposition proof with explicit pair equalities failed. Stopped that argument. |
| 05–07 | 71, 137, 139 | Implicit composition, independent runs and seed comparison passed. |
| 08–09 | 141 each | Existential read proof failed. The bounded universal read at a supplied key passed. |
| 10–11 | 143, 146 | Link composition and preservation passed. |
| 12–13 | 148, 149 | First path proof failed. Separating the edge predicate, instantiating the row and spelling out strict index order passed. |
| 14–16 | 151, 152, 154 | Added bounds, endpoint consequences, strict change and same-radix composition. All passed. |
| 17–19 | 154 each | Removed reverse failure from strictness, dropped u = t, or allowed object to set. All refused. |
| 20–21 | 154 each | Second middle run starts from H instead of F, or source H steps to K without requiring H fixed. Both refused. |
| 22–24 | 154 each | Reversed the read bound, omitted the last edge by restricting h to k, or reversed endpoint inclusion. All refused. |

Two hand checks explain the negative controls. For 21 take empty W,
J containing only the pair (∅,b), F = H = ∅ and K = {b}. H steps to
K and K is fixed, but only the seed is included in H. For 24 use a
single same-radix edge, a common t in X and closures {a} and ∅ in
that order. With graphs of length two and a covering bound the forward
step holds while the reversed inclusion fails. These are abstract
set examples, with no claim of typed realizability.

The separate author evidence retains 24 distinct inputs with fragment
snapshots, exact assembly maps, packages, before and after hashes, argv,
environment, UTC intervals, exits, streams and control diffs. Only the
assembled linked inputs were checked. No standalone, full typed or
official-pin check, processor admission, reusable receipt, semantic or
pilot execution, independent R generation or P ⇒ R validation. No change
to existing definitions, axioms, Kernel, TCB, pins or HOLDs. Shared
fixtures and tool provenance remain trust inputs. Independent parent
audit and owner disposition are pending. #39 remains open.
