# Z4 author measurement intent — 12/20 第1回・Z4

Frozen before the new processor measurements; this is author preparation,
not a blind independent audit. Revision/input hashes are in metadata.json
in the published observation archive. All inputs are import-free, edition
2026. Sources are disposable Git archives, with separate Cargo targets.

- Reuse LIB-02 pin syntax and local intake/type/Core evidence for identity,
  setid, row, template, duplicate and invalid_return. Keep the original
  streams and the Template diagnostic-position correction separately.
- Measure the same bytes at main d2d73c48. Never apply T2's experimental
  checker patch. Reuse the T2/T8/X7 original-site measurements within their
  recorded input/revision conditions; do not run another pilot census.
- Obtain only missing pin conditions: rowarg (no selector, Structure to
  object widening), typearg (T to object widening), typereturn (object to T
  with an explicit membership precondition), and the three Template
  mutations. If concurrent Z1 records become available first, reuse them.
- Syntax means AST present, zero diagnostics and zero recovered nodes.
  Read diagnostic ranges against the actual bytes, including every
  diagnostic in the 2x2 Template matrix. AST presence alone is insufficient.
- Declaration projection and its local Algorithm inventory are separate
  from source-sequent/obligation collection. Only main has the latter API.
  Its independent route must not establish typing, Core or proof credit.
- The local types.rs route is unchanged. Only a successful type result
  permits its Core call. Attempt VC generation only for the object control;
  an open generated VC is not a proof. Record absent proof checking rather
  than substituting mathematical collection or a tool exit for a proof.
- The object identity and set identity contracts are mathematically valid
  by reflexivity. Structure selectors additionally assume the declared
  owner/field guard (§5.7). Structure and T widen to object (§3.4).
  The T-result guard is necessary. T-to-set mutations are not uniformly
  valid: choose a Structure type and a non-set instance as a counterexample.
- Bracketed Algorithm declarations follow §§18.8.4/20.1.1 and Appendix A.
  Unbracketed variants are diagnostic controls, with generic parameter
  omission left to Z3's specification investigation, not silently approved.
- Duplicate field and missing statement semicolon are negative controls
  for declaration and syntax respectively. Reuse their pin refusals.
  No claim about malformed selector/type-return checking follows if the
  source stops before the intended check.

Each process has a 180-second capture bound; builds use two Cargo jobs per
revision, debug=0 and incremental=0, offline then locked/offline. Each
explicit measurement is attempted once; existing record paths are refused.
Preserve stoppages and exceptions. No full rerun to repair a record defect.
No performance, runtime, independent evidence authentication or proof claim.

## Missing-proof addendum (after the first local measurements)

The local object control reached Core on both revisions and generated one
open postcondition. For this still unmeasured proof stage only, invoke the
existing production `check_source_algorithm_return_reflexivity` helper under
release policy, with original VC 0 and out-of-range VC 999. The helper owns
regeneration, canonical evidence, Kernel invocation and policy evaluation.
Do not supply a host proof or treat the returned status as independent
source/specification authentication. This measures a control, not a new
Formal target. Do not invoke it for setid: main's bounded postcondition
generator already refused that Core; pin had stopped earlier at typing.
No prior language measurement is rerun to add this missing endpoint.
