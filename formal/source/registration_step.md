# A finite candidate and uniqueness for one registration step

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · LIB-01/v1 · unsigned author comparison

**Run 05 checked the finite candidate, its pointwise membership law
and uniqueness of step outputs.** The combined existential theorem
`RegFiniteStepExists` remains open. Run 06 collected it but returned
`kernel.theorem.unproved`. The [delivered source](registration_step.miz)
is exactly the run 05 suffix.

## Checked results

Fix W, p, q, J throughout. Use the [unchanged rules](registration_closure.miz#L5-L24)
for retention, set-to-object widening and instance consequences.
Write H for `reg_output(W,p,q,J,F,U)`. Only F supplies the premises
of the round. U bounds the construction.

| Linked row | Result and proof |
| --- | --- |
| [214 · RegStepUnique](registration_step.miz#L4-L51) | Given steps from F to H and K, reflexivity of F ⊆ F (108, for arbitrary sets) and [monotonicity](registration_closure.miz#L147-L225) (192) in both orders give H ⊆ K and K ⊆ H. The earlier proof uses the set-member guards on outputs. Both inclusions quantify over objects, so extensionality yields H = K. No common bound or finiteness premise is needed. |
| [215 · RegOutputDef](registration_step.miz#L53-L59) | The sole new definition separates objects x inside U having a set representative b = x with b ∈ F or `reg_infer(W,p,q,J,F,b)`. |
| [216 · RegOutputAt](registration_step.miz#L61-L102) | For arbitrary set b, assume F ⊆ U and the closure implication at b. Then b ∈ H iff b ∈ F or `reg_infer(W,p,q,J,F,b)`. Retention uses inclusion. [RegInferTransfer](registration_closure.miz#L70-L109) (190) carries any inference to U with the same requirements. Closure puts b in U, and b witnesses its own representation. |
| [217 · RegOutputFinite](registration_step.miz#L104-L127) | For finite U, separation gives H ⊆ U over all objects. PlanFiniteSubset (213) gives `fol_finite(H)` even without closure or F ⊆ U. The proof takes the separated set explicitly. |

### Composition by hand

Suppose `fol_finite(U)`, F ⊆ U and
`for b being set st reg_infer(W, p, q, J, U, b) holds b in U`.
By [FolFiniteDef](../fol/syntax.miz#L237-L245) U has set members, hence
so does F by [object inclusion](../fol/syntax.miz#L172-L184). Row 217
gives the same guard for H. Specialize closure at each b in row 216.
The guards and that universal equivalence give `reg_step(W,p,q,J,F,H)`
by RegStepDef. Thus H supplies the intended witness and row 214 rules
out a second output. The same closure implication makes U itself a
fixed upper bound by retention. This argument assumes neither F fixed
nor an existing closure run. The comparison did **not** check this
composition as a theorem.

For a boundary check take distinct sets a,b,c, empty W and exactly
the two pairs ({a},b), ({b},c) in J. From F = {a} inside U = {a,b,c}
the output is {a,b}. Adding c in this round would use b prematurely.
With U = {a} the finite separation misses b, violating exactness.
With empty J and W and F = {a} outside U = ∅, retention fails.
These are hand examples. No negative comparator run followed the stop.

### Typed boundary

The [instance correspondence](registration_closure.md#step-and-typed-correspondence)
still requires a common J realizing exactly the requirement/conclusion
pairs for the typed database and the two vocabulary symbols. The
[typed state](registrations.miz#L162-L170), [universe](registrations.miz#L249-L258)
and [step](registrations.miz#L205-L215) require vocabulary, term and
literal typing, database validity, carrier coverage and preservation.
Neither U nor J is constructed from those inputs here. Nonconflict,
strict trace construction and [termination or conflict](type_registration_lemmas.miz#L76-L80)
remain open. Finiteness concerns the supplied carrier only. No model
finiteness or new axiom is assumed.

## Exact linked assembly

Formal parent `400b5593e2d052b4b197666026195ffbb8c7458e`, tree
`cca928b6ca3bb20bcb48a35f55dbe32dd5c3cafe`. The [specification pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the
[SRC-03 authority](types-registration.md#authority-and-selected-fragment)
including §§3.4 and 17.7, Chapters 9, 10, 13, 14 and 16 and the
[notation boundary](../foundation/README.md#authority-and-reuse).

Start with a fresh copy P of the [run 14 package](registration_closure.md#reproduction).
Keep its six supporting files and entry name. Let S be the complete
[#210](https://github.com/aabaa/mizar-evo-formal/pull/210)
`formal/foundation/finite_subset.miz` with the digest below.
Compare complete definitions including final LF. The surrounding
comments at S line 5 and entry line 861 differ.

| S lines | Run 14 lines | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| 6–10 | 862–866 | 156 | `c47bff3633070345aa72eff204038a9c750851eade0e1f8218a5e28c251e48ad` |
| 12–16 | 868–872 | 149 | `3e9f07533d7780f37aafec5fbcb403a060dbd3466517d92e9070ab0d54ee9ee9` |
| 6–16 | 862–872 | 306 | `4bc080240b7bbe6ab862877910c00a9172c0fa62d295c94323514952746b321f` |

The two definitions occur once at rows 126–127. The appended block
introduces seven private definitions and four complete proofs, with no
name collisions. PlanRedirectGraph (207) and PlanRedirectListing (210)
cite both original rows. PlanFiniteSubset (213) cites 126, 210 and
PlanFiniteEmpty (212). The intersection and difference material is
excluded. No prior entry ran alone.

| Run 05 input | Entry lines | Bytes, end exclusive | SHA-256 |
| --- | --- | --- | --- |
| Run 14 | 1–3601 | [0,108807) | `2f2bc417b165391a2579c766cbdda58405fdaccd0c4a8644986ae7b5d6083314` |
| S lines 19–378 | 3602–3961 | [108807,120845) | `8749b0661dec3427838331fa6efa5e51c615b02f9b2ccc995b7e4340ac601aeb` |
| registration_step.miz | 3962–4088 | [120845,125069) | `c2380c3f08c72333e3a802a58afc6611cd53c30bf0dc5b4a429d4d314b92f7cb` |

The supplied prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
has comparison revision [6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
by supplied provenance. The equivalent Bash assembly and invocation
from the Formal root use an external capture directory E and empty stdin.

```bash
entry="$P/src/foundation/registration_closure.miz"
cmp <(sed -n '6,16p' "$S") <(sed -n '862,872p' "$entry") || exit 1
sed -n '19,378p' "$S" >> "$entry"
cat formal/source/registration_step.miz >> "$entry"
cd "$P" || exit 1
: > "$E/stdin.txt"
env -i HOME="$HOME" PATH="$PATH" CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= \
  ROCR_VISIBLE_DEVICES= GPU_DEVICE_ORDINAL= NVIDIA_VISIBLE_DEVICES=none \
  taskset -c 4 prlimit --cpu=60:60 -- timeout --signal=KILL 60s \
  "$imported" foundation.registration_closure indexed \
  < "$E/stdin.txt" > "$E/stdout.txt" 2> "$E/stderr.txt"
```

| Identity | SHA-256 |
| --- | --- |
| Complete S | `652b6a9a75133f9b21100abaef830f0c374b88bf1dcb862c151146203665a363` |
| Probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Run 05 entry | `074fcc154f7a1a087528fa3a30ef8ef0bde7eb09b8b2d68719e6fbaf9c59430b` |
| Run 05 before and after manifests | `4fc36a37a6d498526a84e0ee405ff3c7be261fa063bf573a3c976ee4bda58ead` |
| Run 05 stdout | `88e1d148c143ccbbc2c226d986202e95253a852293d3e55d4e4e0534a1edd826` |
| Run 06 entry | `329f34d43ea75c3a3c8364b668b92633d2c26901fd81a6ec343474d6573697d0` |
| Raw evidence manifest | `ce5dd601ed39e4c9c60e590e58f8588b5404fa40e710de82c6b8e5ed4189cf65` |

## Author observations and stop

UTC on 2026-12-26. All six entries loaded. Each exit 0 gave Kernel
schema 1 on the comparison TG basis, all indexed rows, zero release
registration views and empty stderr. The first 203 indexed rows matched
run 14 byte for byte. Counts overlap.

| Input | Start | Wall s | CPU s | Collected | Indexed | Exit |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| 01-output | 07:51:37.345 | 2.373 | 2.373 | 216 | 216 | 0 |
| 02-finite | 07:52:02.345 | 2.104 | 2.103 | — | 0 | 1 |
| 03-closed | 07:52:24.203 | 2.140 | 2.139 | 218 | 0 | 1 |
| 04-unique | 07:53:01.616 | 2.387 | 2.386 | 217 | 217 | 0 |
| 05-bound | 07:53:28.652 | 2.417 | 2.417 | 218 | 218 | 0 |
| 06-witness | 07:54:04.936 | 2.169 | 2.168 | 219 | 0 | 1 |

01 checked the separation and its pointwise law. 02 added the
existential with the universal closure guard written inline and stopped
at `subset.source.unsupported_or_inconsistent`. In 03 a private
`reg_closed(W,p,q,J,U)` named exactly that guard. Collection succeeded.
03 and 06 used the same target header.

```text
theorem RegFiniteStepExists:
  for W, p, q, J, F, U being set st fol_finite(U) & fol_subset(F, U) & reg_closed(W, p, q, J, U)
  holds ex H being set st fol_subset(H, U) & fol_finite(H) & reg_step(W, p, q, J, F, H)
```

03 reached `kernel.theorem.unproved`. 04 and 05 added uniqueness and
the unconditional finite bound to 01. The single Kernel remedy in 06
used the separate finite bound and proved the membership equivalence
inside the witness proof, with an explicit assumption for closure.
It reached the same diagnostic. Neither failure identifies a leaf or
establishes a counterexample. Work stopped there. Only 05 is delivered.

The private handoff includes packages, source spans, argv, environment,
UTC intervals, CPU and wall times, exits, streams and indexed rows.
`python3 -B verify.py` checked the saved evidence and citations.
`sha256sum -c RAW_SHA256SUMS` covers 113 files. Shared inputs, capture
tools and processor could mask common errors. Independent root audit
and owner disposition remain pending. No rebuild, production run,
typed retry, length retry, official-pin or local-only check, reusable
receipt, pilot execution, R generation or P ⇒ R validation. No change
to original semantics, Kernel, TCB, pin, qualification or HOLD. #39 stays open.
