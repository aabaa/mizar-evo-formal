# The Tarski cover needed by the environment carrier

Unsigned static review for [#39 B](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8088421850),
order 227. FOL-03/v1 over FOL-01/v1 and LIB-01/v1.

**Blocked before the first instantiation.** The approved TG record contains
the right axiom. The frozen processor exposes its identity but supplies no
checked way here to use that entry as a universally closed formula in a
source proof. [#255](https://github.com/aabaa/mizar-evo-formal/pull/255)
still needs one subset cover. No new comparator input, proof acceptance or
unconditional environment family resulted.

## Which formula is needed

The [resolver record][ast] at lines 21–23 has six basis entries,
`extensionality`, `pairing`, `regularity`, `replacement`, `tarski` and
`union`. The record universally closes free variables and expands macros
without capture. Here is the exact string at `basis.tarski` before closure.

```text
exists M (member(N,M) & (forall X,Y ((member(X,M) & Sub(Y,X)) => member(Y,M))) & (forall X (member(X,M) => exists Z (member(Z,M) & forall Y (Sub(Y,X) => member(Y,Z))))) & (forall X (Sub(X,M) => (Equip(X,M) | member(X,M)))))
```

In the frozen [Base Foundation][base] packet, `base-interface.json`
lines 6–8, 16 and 40 map `universe` to `tarski` and identify **TARSKI_A:1**
separately from TARSKI_0. Base records `tarski_a.miz` lines 50–54,
Mizar 8.1.15 / MML 5.94.1493, SHA-256
`c564adf269d7c490070f518bcbebcaaade1ed7bb025bf6ffb810ed2db64476e0`
as an axiom without a source proof. This is Base's reference metadata.
Its fourth conjunct uses legacy EqPot where the processor uses closed-graph
Equip. No transport of that conjunct is needed. Both static guards hold
throughout the TG domain, so sethood adds no seventh entry. The static
types remain distinct and positive `core.in` takes the element first.

The packet status is `reviewed_source_packet_pending_admission`. Its four
declarations concern subset and Boolean objects. Its boundaries at line 43
leave proof acceptance and independent certification false. See also
`base-design.md` lines 45–55 and 155–174. The package compatibility target
`761b768a974c0d52bd921b927223c433830cca92` supplies no check of this inference.

## Scoped proof object design

This is a mathematical derivation in the record's first-order logic.
The notation below describes binders and inference dependencies only.
Let T be the universal closure ∀N ∃M B(N,M) of the exact record above.
Rename the inner bound X's apart before using X as an arbitrary set.
Write `Sub(R,X)` for ∀q (q ∈ R → q ∈ X) with fresh q, and write
`K(X,Z)` for ∀R (Sub(R,X) → R ∈ Z). These expand to
[FolSubsetDef](syntax.miz#L179-L183) and #255's ModelSubsetsDef
(assembled lines 4384–4388). The element q ranges over objects, R over sets.

| Step | Inference and scope |
| --- | --- |
| 1 | Fix arbitrary X. Universal elimination on T with N ↦ X gives ∃M B(X,M). This is the first unavailable proof operation on the record. |
| 2 | Eliminate that existential in a branch with fresh m and local evidence h of B(X,m). Project h's first conjunct X ∈ m. |
| 3 | Project h's **third** conjunct ∀A (A ∈ m → ∃Z (Z ∈ m ∧ K(A,Z))). Specialize A ↦ X and apply the membership from step 2. The result is ∃Z (Z ∈ m ∧ K(X,Z)). |
| 4 | Eliminate this existential with fresh z and local evidence k of z ∈ m ∧ K(X,z). Retain z ∈ m in the branch. Project K(X,z). For arbitrary set R, expanding fol_subset(R,X) gives exactly the antecedent at R, hence R ∈ z under that guard. |
| 5 | Introduce ∃U model_subsets(X,U) with U ↦ z. Close the z branch, then the m branch, by existential elimination. Neither eigenvariable occurs free in the result or in any surviving assumption. Generalize X. |

The intended closed conclusion is ∀X ∃U model_subsets(X,U). It requires
no choice function. The second conjunct would put individual subsets
in m. Step 3 specifically obtains the internal witness Z ∈ m.
The cover test does not require Z to equal the power set of X.
For example, at X = ∅ the set {∅, {∅}} passes that test and contains
{∅}, which is not a subset of ∅. This checks the strength of the test
alone. T is never installed as a premise, declaration or certificate.

## Where the frozen proof routes stop

Line numbers here refer to the comparison revision below.

* **Resolution.** [resolved_ast.rs][ast] 29–73 and 229–241 check the
  edition, digest, virtual module and selector. The only supported selectors
  are `object`, `set` and `in`. Neither `tarski` nor `TARSKI_A:1` selects a
  declaration. The label kinds at 1451–1495 provide no basis lookup.
  Recognition of proofless items in the separate closed theorem profile
  (2324–2417) gives no admission.
* **Source sequence.** [checker.rs][kernel] 2279–2281 projects just the
  digest. At 5332–5357 the Kernel checks the sealed sequence and returns
  schema 1 and that digest. The theorem branch (6184–6190) starts with
  empty facts. A block (5651–5703) replays Let, Assume, Take and recursive
  Claim before Thus. Assume consumes a goal implication. Thus uses guards,
  selected local facts and prefix citations. Theorem laws at 5900–5969
  require an explicitly cited, parameter-free theorem with an unconditional
  body (6292–6295). The digest supplies no such row.
* **Logical steps.** `prove_from` splits conjuncts (6892–6899), opens
  existential assumptions with a fresh variable (6955–6971) and can join
  a membership-guarded universal with matching variable membership
  (7113–7156). This last shape fits step 3 with X a variable. These rules
  require facts already in scope. Even `universal_instance` (6578–6614)
  infers bindings outside nested binders only. It cannot infer N from the
  body beneath ∃M. Take checks an available term, and automatic existential
  search at 7051–7067 tries arguments of known application rows. The
  bare membership z ∈ m has no such application. These individual rules
  give no assurance of full replay even beyond the missing first step.
* **Set construction.** The fixed finite-record and ordinal checks
  (2283–2293, 5057–5074) have specific conclusions. For descriptions,
  6280–6291, 6334–6387 and 6486–6501 recognize emptiness, independent
  membership or equality bounds, combinations, projections, products
  and a separate application case. The universal Sub(R,X) alone gives
  no bound on R in this test. Extensionality (7080–7095) compares existing
  sets. Explicit correctness proofs still go through block checking.
* **Legacy certificate.** [certificate_parser.rs][parser] 8–22, 317–427,
  530–558 and 812–864 parse v1 clause references. An imported axiom needs
  an ID, package, module, export, statement fingerprint and required status.
  `DischargedBuiltin` requests a status. The checker compares it to separate
  evidence (416–426, 558–653). No section selects a TG formula. More
  decisively, `check_kernel_certificate_inner` refuses a disabled legacy
  audit (3469–3479) and **returns Rejected even after successful audit
  replay** (3525–3571). A derived payload fails at 3636–3653.
* **Formula evidence.** The separate `ParsedKernelEvidence` path
  (2861–2881, 2943–3053) checks target, polarity, context, imports and
  SAT refutation. Accepted imports require provenance, identity, projection
  and status (3328–3467). Local, cited and generated facts require matching
  context entries (3137–3255). `PolicyBoundedBuiltin` skips those two
  lookups (3112–3115, 3252–3254). Neither match arm turns a TG record
  into a formula. The frozen files supply no Tarski mapping for that tag,
  source-bound evidence producer or route from this result to a theorem
  row. The separate formula parser and SAT encoder internals are outside
  this snapshot. No broader impossibility claim follows.

## Connection to the checked carrier

Use the **same** D, G and d throughout. The guards are fol_set_members(D),
D ≠ fol_zero, [fol_context(G)](syntax.miz#L237-L250) and fol_natural(d).
G is a finite natural context and d is natural. D may be infinite.
The following is the intended
composition with the historical rows of #255 attempt `21-independence`.
All line ranges refer to its assembled `src/foundation/model_carrier.miz`.

1. Form X = model_all_rows(D,G,d) = lib_grid(G,D) ∪ lib_grid(d,D)
   (202, 221 at 4069–4075 and 4378–4382). Instantiate step 5 at this
   set. Open its result with a fresh U for both factors. This would supply
   exactly the guard defined at row 222 for ModelSingleCover (224, 4455–4492).
2. ModelRectangleCover (223) applies twice. A row of a candidate graph
   on A has a key in A and a value in D at that same key. The pair codes
   agree (4, 119–120), so each row lies in lib_grid(A,D) and hence X.
   Thus fol_subset(R,X) holds for the graph R, so R ∈ U. Use A = G and
   A = d separately, even when their keys overlap.
3. Separate model_assignments(D,G,U) and model_stacks(D,d,U) inside U
   (212–213). Take C to be their lib_grid. Rows 214, 216, 219 and 220
   give both directions of eval_space (209–210, 4145–4156). Extra members
   of U cannot add invalid pairs, and every [environment](semantics.miz#L54-L65)
   has both coordinates covered. For every object w the exact law is

   ```text
   w ∈ C ↔ ∃g,b sets (w = fol_pair(g,b) ∧ fol_environment(D,G,d,g,b)).
   ```

4. [#246](https://github.com/aabaa/mizar-evo-formal/pull/246)'s
   ModelEnvironmentExists (197) gives one pair under the guards. Row 225
   thus gives lib_inhabited(C). ModelCarrierTables (226, 4557–4618)
   packages this C **before** ∀P,E,H,i,t ∃V. [#247](https://github.com/aabaa/mizar-evo-formal/pull/247)'s
   EvalExtensionExists (211) gives V = eval_extension(D,P,E,H,i,d,t,C)
   with fol_semantic_table(D,G,d,fol_one,V). No table or valid history
   is supplied. Introduce the existential over C before closing the U
   branch. The resulting conclusion has no free U.
5. Separately, ModelExtensionIndependent (227, 4622–4682) uses
   EvalExtensionLookup (208). With the same exact C twice, membership of
   fol_pair(g,b) in V is equivalent to the environment guard together with
   eval_clause(D,P,E,H,i,d,g,b,t), including outside keys. Independence
   compares carriers at fixed parameters, without comparing histories.

## Evidence and limits

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The [language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` and the
[authoring caveat](semantics.md#authority-and-assumptions) remain unchanged.
Comparison `8e2656332727cea9d1db689732bab06e8b6cd202`.
Base main `966bd357269e7e20ad62211fa444f634ef034749`.

| Frozen input | SHA-256 |
| --- | --- |
| fixed/imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| resolved_ast.rs | `c8595d5baac480b294aeda6f6b843e81f87124dd33da99edc35b6537cbfe18a7` |
| certificate_parser.rs | `179935bf7a2d3b0ba3c47f43a37f6f376055623e8589ec0cb02904b0d1d7b32b` |
| checker.rs | `995e1b9b91849074b8efdce3cededdc2e58db08ab0396b97253b3c35e9bf0084` |
| base-interface.json | `b23f44b34e366ce61e6b8ef65f371ecc662616f2c15418aab41cfaa0303ccd7a` |
| base-design.md | `aca148b6ec3cd8100e2d44d047a008d8faf47a519f51654558c4dd6e61933ffc` |
| #255 entry | `d03b5014383280f4bcfa4c398f74601c404e801e8922280c20563607629f2f85` |
| #255 suffix 4188–4682 | `d4701de9a0fe390b657f07003ef3b76174b97fa3ffec7fb6af997dd239f17f07` |
| #255 inputs.json | `8091c1999d17d90f1685320405e45a4d95fa6decadcae3b260575f25530b0ded` |
| #255 invocation.json | `cd529ed33c1fa09f5abd08e7594853169f63e427287ea44f9e792838f4cb8fb6` |

**Historical only.** The frozen #255 report and invocation record Formal
`f13935794851d0fc8fb611d51ee8842be71ff42c`, processor
`6a41df21970ca98c7549e5c134069dd03f91e567`, probe SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The linked `foundation.model_carrier indexed` run had 228 items, 62 block
records, Kernel schema 1, zero registration views, empty stderr and exit 0.
The proof dependencies were local to the assembled entry with three linked
imports. Its `inputs.json` preserves the #246 and #247 slice maps and hashes.
The #255 report records generic attempt 02 as `kernel.theorem.unproved`
after 66 items. Its input remains in the report. The single-edit controls
22–24 each collected 228 and exited 1 with the same diagnostic.

**This review.** Used `git rev-parse HEAD`, `rg -n`, `nl -ba`, `sed`,
`sha256sum` and read-only Python byte and JSON checks. The 3,830 raw bytes
between the Rust string delimiters, including the final LF, hash to
`4b54bff68bee5a36a2b0ab95c0666b9f5886680c6f8ebabdd2896e20def9f468`.
The declared domain-separated BLAKE3 interface digest
`e19dce4eaaedd99d18b5efe76083fbf1f8eb4df2d8eec96281d5c2e0afa24335`
matches Base and the archived Kernel byte array by comparison. All seven
package file hashes, seven source slices, prefix, suffix, recorded streams,
item indices and step count matched. The three imports and the tuple,
assignment and environment slices match this Formal parent.

Zero new attempts, so there is no new exit, diagnostic or span. No replay
of prior stops, build, pin run, source change, new rule, axiom or TCB
change. All original goals remain **OPEN**, including
[ModelTraceExists and ModelValueExistsUnique](semantics_lemmas.miz#L12-L28).
No pilot execution, R generation, P ⇒ R validation or independent audit.

[ast]: https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-resolve/src/resolved_ast.rs#L21-L73
[kernel]: https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs
[parser]: https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/certificate_parser.rs
[base]: https://github.com/aabaa/mizar-evo-base/tree/966bd357269e7e20ad62211fa444f634ef034749/foundation
