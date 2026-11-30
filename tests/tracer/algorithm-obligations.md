# TR-06 parser-free Algorithm regressions

[Five draft test Algorithms](algorithm_obligations.miz) use explicit
[hand fixtures](algorithm_fixtures.miz) for **34 case groups** below. All calls
remain **unexecuted and unproved**; syntax observations are not semantic test
passes. Inputs are resolved mathematical blocks, not parsed source. Stamps,
spans and identity/export bindings are deliberately synthetic external
premises, never authentic receipts or genuine production exports.

Expected formulas and refusals follow the independent [#21 schemas and
small-step/flow judgments](../../formal/source/algorithms.md), pinned
[Chapter 20][s20] and elementary FOL reasoning. No production verdict supplies
an expected outcome. `lib_ok` means complete subroutine generation; a false
pending VC can be generated successfully. `Validated` is conditional P-to-R
sufficiency, never validity of either side. No ATP, execution result or
exhaustion is used as verification.

| IDs / suite | Independent expectation |
| --- | --- |
| T01 / scalar 0 | Return x with Q=result=x gives WP x=x, and the exact closed whole sequent. Equal true state guard/precondition still have two ordered origins. |
| T02 / scalar 1 | Missing input authentication blocks before generation. |
| T03 / scalar 2 | `assert false; return x` generates WP `false and x=x`, retaining all three node occurrences. The safety VC is false at feasible entry, not a verified return. |
| T04 / scalar 3 | Missing assertion source occurrence blocks despite complete-looking formulas. |
| T05 / scalar 4 | Missing root/direct requirement record blocks even when required support is empty. |
| T06 / scalar 5 | A dependency at the current site with no earlier row blocks; it cannot justify itself. |
| T07 / scalar 6 | Total dead fail, body skip/fallthrough and dead out-of-loop break refuse statically. Logical vacuity does not repair the source rule. |
| T08 / scalar 7 | A malformed interpretation with an extraneous function-table key fails `fol_interpretation`. This supplements unchanged A37; generation must not infer model validity. |
| T09 / substitution 0 | Replacing a free scalar under a quantifier preserves that quantifier's bound index. |
| T10 / substitution 1 | Assignment x:=x with continuation x=x produces the universal successor relation, retains old x in the RHS, and avoids reserved IDs 0/1/2 by allocating 3. |
| T11 / substitution 2 | Pick's predicate retains old x while the continuation uses the candidate. The result includes both exists-candidate and forall-candidate checks, not a selected sample. |
| T12 / substitution 3 | Writing a parameter/const and a Pick candidate colliding with live x fail formation. |
| T13 / substitution 4 | Fresh allocation skips every reserved identity, including globally inventoried Pick binders. |
| T14 / substitution 5 | Result substitution beneath a binder changes only the free result, preserving bound scope. |
| T15 / loops 0 | Nested measured loops allocate outer 2, inner 3. Inner body sees both immutable heads, while its own head excludes inner 3. |
| T16 / loops 1 | Inner break uses inner J and outer continuation K; outer continue uses outer K. Stack retains inner then outer loop identities, without adding a negated guard or wrong decrease. |
| T17 / loops 2 | Nested example retains seven command occurrences and seven VC occurrence records: root plus three for each measured loop. |
| T18 / loops 3 | Missing inner head-Nat requirement blocks; outer goals cannot cover it. |
| T19 / loops 4 | Total unmeasured while refuses even with false guard. |
| T20 / loops 5 | Partial fail followed by nested loops is a legal body, with every annotation still subject to conservative checking. It supplies no return fact. |
| T21 / validation 0 | Identity pair with complete independently stipulated admission/correspondence validates conditionally. No actual export or validity is claimed. |
| T22 / validation 1 | Missing complete comparison authentication blocks even with reference input authentication. |
| T23 / validation 2 | Missing P root returns Unsupported with the concrete missing domain; no split/merge rule is available. |
| T24 / validation 3 | Extra production false premise refuses at admission before a logical rule can supply credit. |
| T25 / validation 4 | Missing state/path/occurrence correspondence returns Unsupported despite equal VC formulas. |
| T26 / validation 5 | P goal `(x=x and false)` suffices for R goal `x=x` by #19 immediate conjunction projection under the same premises. The stronger P VC remains false and unproved. This tests direction, not correctness. |
| T27 / validation 6 | Stronger P closure differs from R closure; sufficiency does not require formula equality or establish P validity. |
| T28 / coverage 0 | Equal loops on two branches retain nine nodes and five VC records, although the mathematical formula set has only three distinct members. |
| T29 / coverage 1 | Equal loop-body formulas have different premise-occurrence origins. |
| T30 / coverage 2 | Branch WP contains both `p -> J` and `not p -> J`; no branch is silently selected. |
| T31 / coverage 3 | Removing one equal-formula loop occurrence's direct record blocks; the other copy supplies no coverage. |
| T32 / coverage 4 | `fail; while ... skip` has root WP true in partial mode but still emits root and both dead-loop side checks. |
| T33 / coverage 5 | Reusing a source occurrence across distinct branch paths blocks. |
| T34 / coverage 6 | Changing a retained child node with unchanged Q and VCs blocks exact reference replay. Formula-set equality is insufficient. |

Suite IDs 4 and higher are written with successor terms, not invented numeral
syntax. A case may have an early generation gate and several related
comparisons; 34 is a **draft case-group count**, not an executed assertion count.
Low-level substitution/build tests are declared at their internal helper
layer, with formed scalar data. They assert no public input authentication.
Integrated positives stipulate all input/admission hypotheses explicitly;
authentication-negative cases exercise the public entry. No stamp produced by
these tests is an actual source/export receipt.

## Earlier ledger, source and specification coverage

The original **37 A01–A37 groups, 17 open expectations and 11 open theorem
targets** are retained byte-for-byte in [#21 fixtures](../../formal/source/algorithm-fixtures.md),
[examples](../../formal/source/algorithm_examples.miz) and
[lemmas](../../formal/source/algorithm_lemmas.miz). They are not added to any
executed test count. In particular:

| Retained cases | TR-06 correspondence / deferred check |
| --- | --- |
| A01–A08 | Return/result, old-state assignment, value-copy frame, immutable/out-of-scope IDs and assertions: T01–T14 plus the retained open semantic examples. Integer 5/6 claims remain conditional on the intended mathematical model. |
| A09–A14 | Both branch implications, partial failure, total dead fail, dead syntax and body/jump gates: T03/T07/T20/T30/T32 and unchanged flow judgments. |
| A15–A26 | Establishment/root, head-Nat, body decrease/restoration, exit, break/continue and nested fresh heads: T15–T20/T28–T32. Countdown/stuttering/divergence and malformed Nat-model claims remain the original manual expectations, not new runtime observations. |
| A27–A30 | Nonempty and every-choice old-state Pick: T11–T13. Exact {0,1} and empty-choice semantic claims remain the original independent cases. |
| A31 | Missing root, inner measure, equal-formula side occurrence, child/source metadata: T04–T05/T17–T18/T23/T28–T34. |
| A32–A33 | Existing #17 [support/staged-origin regressions](translation.md) and [#16 support negatives](README.md), plus T06; complete earlier ledger is admitted via `tv_bundle` and retained unchanged. Missing/failed/self/future/cyclic and wrong transitive/direct support cannot be repaired by a later introduction or false premise. Authentic source/direct attribution remains an external, unavailable producer. |
| A34 | T21–T27 retain the distinction between rule soundness, bundle admission and integrated comparison. No route credits unvalidated extra premises, unchecked UNSAT or unknown/timeout. Transport failure produces no normal semantic result. |
| A35–A36 | Explicit unsupported source/typing/ghost/reflection/call boundaries remain unchanged. S0 and its syntax adapter cannot supply these Algorithm source inputs. |
| A37 | Exact earlier malformed empty-signature model regression and its valid-interpretation hypothesis remain unchanged. T08 is an additional malformed-table gate, not a replacement or proof of A37. |

Further genuine production pairs require the unavailable complete export and
lossless semantic adapter. Identity-matched synthetic pairs establish only
what is specified at their test layer. Actual partition mismatches must retain
their concrete missing/extra inventories as Unsupported/Blocked; no grouping
or forced production WP layout may be manufactured. Real export activation,
semantic execution, source/static authentication and refinement/termination/
sufficiency proofs remain deferred or blocked as recorded in the
[self-review](../../tracer/algorithm-obligations-review.md).

[s20]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
