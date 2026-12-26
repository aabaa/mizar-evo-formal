# Inserting one explicit template actual

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-05/v1 · FOL-02/v1 · unsigned author comparison

**Five auxiliary proofs passed the linked comparison.** Given a natural
local depth c, a variable t and the elementary shift
`fol_shift_leaf(c, fol_zero, t, v)`, [TplUnaryActual](template_actual.miz#L326-L367)
constructs the shift of the actual f(t), the exact parameter graph and
the reconstruction of two terms. With a single parameter 0, the results are

| Template term | Reconstructed term |
| --- | --- |
| Free(0) | f(v) |
| h(Free(0)) | h(f(v)) |

Here f(x) abbreviates `fol_app(f, binding_unary(x))`, with the single
argument stored at key zero. Both heads are arbitrary set codes.
The variable premise means Free(k) or Bound(k) for natural k. The
elementary shift is an input. No premise supplies a graph, a term
reconstruction or a template instance. **All original targets remain open.**

## What the comparison checked

[The proof](template_actual.miz) uses the mapped case of
[FolSubstLeafDef](../fol/binding.miz#L178-L188) inside the structural
part of [FolSubstDef](../fol/binding.miz#L190-L201). The three private
predicates name intermediate conditions in this proof only.

1. [TplActualRead](template_actual.miz#L15-L73), index 161, starts with
   the structural shift of r to u by c at cutoff zero. It constructs
   A = {0} as a context and R = {(0,r)} as an exact graph on A.
   The witness for `tpl_hit` uses the parameter key, the read of r
   and the shift graph F. A free miss cannot supply this witness.
2. [TplInsertTrace](template_actual.miz#L75-L144), 162, admits a changed
   value in the one-row construction of BindingSkipTrace. The judgement
   (term,c,t,u) reads E at (c,t). It ends there, even if u contains
   Free(0). No second substitution is applied inside u.
3. [TplInsertAt](template_actual.miz#L146-L243), 164, constructs the
   singleton E = {((c,t),u)}. It proves both original
   [fol_rebuild](../fol/binding.miz#L131-L139) conclusions. The parent
   uses the earlier term row at the same cutoff. Every paired read
   satisfies the mapped case, and every object in E has nested pair
   shape. This step reuses #294's two-row application proof.
4. [TplActualInsertion](template_actual.miz#L245-L322), 166, joins the two
   graphs for t = Free(0) with one R throughout. It works for any r and
   u with a supplied structural shift.
5. [TplUnaryActual](template_actual.miz#L324-L367), 167, constructs F
   with the single entry ((0,t),v). The original shift leaf and #294
   give the reconstruction f(t) to f(v), all shift lookups and object
   shape. The proof uses this F in step 4. The conclusion exposes F
   separately and requires a shift witness at every E read. It makes
   no uniqueness claim for those witnesses.

[Template instances](template_instances.miz#L33-L46) require two
**formula** substitutions over the same actual graph. The term result
above addresses a mapped occurrence within either one. The cutoff c
counts local binders. At the substitution root it is zero. Under a binder,
the enclosing formula trace must justify the increment. The shift of
the actual always starts at cutoff zero.

The link to the typed predicates is by inspection only. The shift graph
covers [lines 159–163](../fol/binding.miz#L154-L164). The typed shift
also needs input formation, ambient depth addition and output formation.
The substitution needs its signature, contexts, well-formed actuals,
scope and both node formations. Schema validity, the formula histories,
guards, constraint, receipts and model argument are separate. No
`fol_subst`, `tpl_instance`, pending graph or usable instance is certified.
For [T01 and T02](elaboration-fixtures.md#L82-L83), the ambient index
must move past the local binder. Leaving it at zero would capture it.
This is a hand boundary check only. Neither fixture was executed.

## Comparison and stops

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The language and official
tool pin remain `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
[§§18.2.5–6 and 18.10](elaboration.md#capture-safe-explicit-value-templates)
and [FOL-02 authoring limits](../fol/binding.md#authority-and-scope),
including the pending predicate-parentheses direction.
The prebuilt [#254 comparison processor](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
is identified by the shared provider record and executable digest.

Use the package metadata of #302 case 02-members, identical to
[#294](https://github.com/aabaa/mizar-evo-formal/pull/294) trial
13-existence. Preserve Cargo.toml, Cargo.lock and empty src/lib.rs.
Under src use the four complete original modules fol/{syntax,binding}.miz
and foundation/{integers,collections}.miz from the base. U below is the
assembled entry of #294 trial 13, archived as binding_unary_shift.miz.
For src/fol/template_actual.miz concatenate inclusive lines of U
**1–6, 8–45, 75–516, 1073–1112, 1636–1723, 1834–2493**, then the entire
[proof suffix](template_actual.miz), retaining line endings and inserting
one extra LF between pieces. The suffix starts at line 1281. Private
dependencies are checked in the same entry. No open theorem file enters it.

| SHA-256 | Digest |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| U | `20e336b0b5d1eb945d09d53e55fc8e10f1ce24dfbedf51ae5ce134af8802221a` |
| Proof suffix | `214cd088cbb3cb68200431d36b841f23c61b8ee9c7e16f9c1a0205a454cc992a` |
| Entry 07 | `04d0ae6e22d9ed4c8338c9321aa6fc973f98484679642bbb3ae2a20b8d98dab4` |
| Stdout 07 | `3155909b8d0a7d768729d0b9b02433a09582e2128c043a2a7194e9209f34e0af` |

From the package directory, with IMPORTED set to the fixed executable,
the recorded invocation was equivalent to

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 \
  OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.template_actual indexed </dev/null
```

07 ran 2026-12-26 21:13:38.657862–21:13:40.407813 UTC, collected
168 items, Kernel schema 1, zero registration views, empty stderr,
exit 0. Items 0–159 are dependencies. The author evidence in
`../evidence/witness` relative to the checkout retains all nine distinct
packages, byte maps, invocations, raw streams and original UTC intervals.
No failed batch receives proof credit. Diagnostics identified no line.

| Runs | Observation |
| --- | --- |
| 01–02 | Equality reconstruction stopped after two `kernel.theorem.unproved` results, including the separate equality disjunct. |
| 03–04 | The graph and insertion proofs passed. They overlap 07. |
| 05 | The combined free-actual specialization was unproved. |
| 06–07 | The elementary shift version stopped at intake with `subset.source.unsupported_or_inconsistent`. Exposing F with an explicit witness passed. |
| 08–09 | The one-binder shift from a successor premise stopped after two unproved results, including the separate addition proof. |

## Original obligations

All 18 [SRC-05 originals](elaboration_lemmas.miz) remain open.

* Template — TplInstanceUnique, TplCompletePending, TplInstanceSound.
* Reduction — RedStepDecreases, RedStepDeterministic, RedNormalizationExists,
  RedNormalFormUnique, RedStepSound.
* Coercion — CoeCannotNarrow, CoeIdentity.
* Specificity — SpcReflexive, SpcTransitive, SpcGuardSound, SpcResolutionExists,
  SpcResolutionUnique, SpcUniqueSelection, SpcFiniteOutcome, SpcNoLostCandidate.

All 19 [binding targets](../fol/binding_lemmas.miz) remain open, including
shift and substitution existence and uniqueness. No original definition,
pin, Kernel, TCB, axiom or HOLD changed. No standalone or official-pin
check, build, solver, pilot execution, R generation, P ⇒ R validation
or reusable proof receipt. Independent root audit remains pending.
