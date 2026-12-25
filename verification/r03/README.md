# R03 L97 static correspondence and hypothetical record contract

**STATIC only; execution eligibility remains HOLD.** This isolated Formal #25
candidate follows the [placement decision][placement] and [first-predicate
conditions][conditions], separately from #39. There is no original-source call,
runtime binding, observation, verifier/Kernel invocation or proof credit here.
The new Python file contains test-local structural checks, not a runtime API.

## Fixed inputs and authority

The source revision is `e196ab5c1df4adfec86a97d7b5d15cca5fbc1399`.
[sources.sha256](sources.sha256) lists nine source paths in lexical order;
its own SHA-256 is
`7c3f267e8518bc62eae4bce279cc9ac6bb9827a972891532804200755efcc449`.
These nine files are identical at Formal
`94a252c69d40df8a67623819ed0169b890e5fdd4` (post #187), as they were at
the previously recorded comparison `24a67803cf5b99ad90f091028158b09b6758b0c3`.
A comparison revision is not an invocation revision.

| Candidate (read as bytes only) | Revision | SHA-256 |
| --- | --- | --- |
| [fol_natural.rs](fol_natural.rs) | Formal `94a252c69d40df8a67623819ed0169b890e5fdd4` | `1fca656bdf4b4d92c5f275c24f398d76f771fc22304849150339d5beb8334f90` |
| [expected.rs](expected.rs) | Same Formal revision | `54b25ef6e6bf8e1f81823132713c4a7f208ca238070bd39cb07a11446652b768` |
| [stdlib/candidates/rank2.rs][base] | Base #6 `fd458ffe891dafd8d5df366fe98b8bf5cf276693` | `9f29d1630f7235d46bd5f11ca6d40384f684cefc82e5356450bf21d7a643f451` |

The [upstream specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`; this contract introduces no language
syntax or semantics. The [#249 static review][projection] at
`b3b09b2cba2c69a6cbf108e8021939ef1c9dd419` supplies previously reviewed resolve
identity only. It is not a dynamic resolver, CFG identity, selected runtime or
evidence of accepted Algorithm typing. No implicit type transfer from L58 is
allowed. Revision attribution/source custody and that prior review remain
assumptions; hashing bytes does not authenticate them.

## Definition and representation correspondence

| formal/fol/syntax.miz | fol_natural.rs | Correspondence argument (not a proof) |
| --- | --- | --- |
| L9 FolZeroDef, L174–176 FolSetMembersDef | L8–14 | After tag validation, only the empty set and pure sets occur; no atoms. |
| L181–182 FolSubsetDef, L187–189 FolTransitiveDef | L14–16 | Iterate every member and check its inclusion. |
| L195–196 FolNaturalDef | L19–20 | Input/member transitivity and member non-self-membership. |
| L197–198 | L17, L21 | Comparability by membership or equality. |
| L199–203 | L22–26 | Separate least/greatest witnesses for every nonempty subset. |

All four inputs are subsets of {∅,{∅}}. Their members and subsets remain
within the four-set domain. Filtering out the empty set and non-subsets leaves
at most three subsets. The existing independent table in `expected.rs` is read
as text, never run. These are expectations from [FolNaturalDef][definition]
and the owner conditions, not observed values:

| Raw signed mask | Complete decoded set | Atom | NOT | Required hypothetical next position |
| --- | --- | --- | --- | --- |
| 0 | ∅ | true | false | Before `rup_variables(V)` |
| 1 | {∅} | true | false | Before `rup_variables(V)` |
| 2 | {{∅}} | false | true | Error-return entry; skip all remaining OR operands |
| 3 | {∅,{∅}} | true | false | Before `rup_variables(V)` |

Mask 2 contains {∅} but lacks ∅ and is not transitive. **Ordinal 2 is mask 3.**
Missing/wrong tag, a signed payload outside 0–3, unsupported input or unresolved
implementation yields no decision, never mathematical false or a usable branch.
The tag is exactly `pure-set-rank2-mask-v1`; range checking precedes bit use.

## Connection conditions

Coordinates below are zero-based, half-open UTF-8 byte spans, not CFG IDs.

| Anchor | File and line | Span | Exact bytes |
| --- | --- | --- | --- |
| Explicit parameter types | checker/rup.miz L93 | [3356,3389) | `let V, C0, records, limit be set;` |
| Invocation declaration | checker/rup.miz L94 | [3392,3431) | `algorithm ec_rup(V, C0, records, limit)` |
| Predicate occurrence | checker/rup.miz L97 | [3496,3514) | `fol_natural(limit)` |
| Reviewed definition identity | formal/fol/syntax.miz L194 | [4491,4531) | `pred FolNaturalDef: fol_natural(n) means` |
| Negated occurrence | checker/rup.miz L97 | [3492,3514) | `not fol_natural(limit)` |
| False-NOT successor | checker/rup.miz L97 | [3522,3538) | `rup_variables(V)` |
| True-NOT successor | checker/rup.miz L98 | [3599,3628) | `return ec_error(fol_zero, C0)` |

A future evidence producer would have to authenticate all of these connections.
The structural sketch does not supply such a producer:

1. Bind the nine exact sources, revision and manifest to the declaration,
   occurrence and reviewed definition identity. Identify the actual processor
   separately from the static projection revision.
2. Freeze the entire input and invocation independently of the supplied result.
   Identify the **fourth**, explicitly **set** parameter `limit`, its original
   tag and signed mask, and its fully supplied decoded value. Bind the selected
   implementation symbol, Formal/Base revisions and exact candidate hashes.
3. Keep separate value, Boolean, negation and branch records. Each must carry
   the same invocation, whole-input digest, processor, occurrence, selected
   implementation, value identity and result identity, matching the frozen
   request. Agreement among four records from another invocation is insufficient.
4. Link the supplied Boolean to the supplied value, then to the NOT occurrence
   and supplied negation, then to the branch and exact successor above. False
   NOT stops before `rup_variables(V)`; the composite guard is undecided. True
   NOT selects the error entry with all remaining OR operands skipped.
   Neither successor nor the return is evaluated by this work.
5. Inventory the remaining OR operands individually: L97 [3518,3538), L98
   [3548,3567), L98 [3571,3595). Each has no supplied result and is `unobserved`
   at the false-NOT stop, or `skipped` on the true-NOT edge. Evaluated operands,
   missing entries, reversed edges and wrong next positions fail closed.

The proposed pilot input remains **V=∅, C0 one empty row, records length 1 with
content unresolved**. It cannot pass the complete-input contract. No composite
guard evaluation or original invocation is inferred from that proposal.

## Narrow synthetic schema and structural tests

[test_static_connection.py](test_static_connection.py) is the sole new test
entry point. Its private helpers implement a hypothetical consistency sketch
inside the test file; no host, engine, Cargo, dependency or public API changes.
Fixed byte checks are prerequisites to the contract tests. The expected table
is consumed without importing, compiling or calling either Rust candidate.

The request has `kind`, `invocation_id`, `input`, `processor`, `value_id` and
`result_id`. Its complete synthetic input names all four arguments. `limit`
contains `tag`, `signed_mask` and `decoded`. JSON nested lists describe the four
ground sets solely for fixtures; this is not a source-language or runtime codec.
`records.synthetic_row_content` is nonempty, explicitly fictional content for
one synthetic row. It does not fix the proposed pilot records. An unresolved
value, length alone, or empty content is insufficient.

The record has `kind`, `mapping`, `binding` and four separate stage fields
`value`, `boolean`, `negation`, `branch`. Each stage has `kind`, `connection`
and `supplied`. `_check_contract` only compares supplied fields; it neither
collects observations nor fills absent fields from expectations. The canonical
JSON input digest joins fixture identities, not authenticated runtime bytes.
Unknown/additional fields are rejected as well as missing required fields.
The schema deliberately admits only `synthetic-contract-fixture; not an
observation` and a `hypothetical-only` implementation selection. Fictional
identities are test labels, never resolver/CFG IDs.

The only results are immutable tuples `("STATIC_CONSISTENT", "HOLD")` and
`("STATIC_INCONSISTENT", "HOLD")`. Even completely matching synthetic fields
establish no observation, implementation availability, runtime acceptance or
proof. Invalid encoding is an inconsistent contract, not a false predicate.
Future actual evidence needs separate authorization, authenticated provenance
and review; relabeling a fixture as observed is rejected.

Run only the newly written static tests, from the repository root:

```sh
R03_SOURCE_ROOT=/path/to/e196ab5c-source-tree \
R03_BASE_CANDIDATE=/path/to/fd458ffe/stdlib/candidates/rank2.rs \
python3 -B verification/r03/test_static_connection.py
```

The external paths are read-only inputs. For another checkout, supply the nine
files from the pinned source revision and the pinned Base candidate via these
two environment variables. Missing or changed inputs fail without download or
fallback. `-B` prevents bytecode files. No temporary output or Rust build occurs.

Coverage includes all four ground fixtures, changed/missing source bytes and
candidate identities, every missing schema field, mixed and consistently wrong
invocation/input/result identities, fourth-argument/type swaps, invalid tags and
encodings, raw mask 3 versus 2, incorrect negation/successors/short-circuit states,
incomplete records and forbidden observation/HOLD claims.

Author static check, 2026-12-25, Python 3.12.3, from the stated Formal base plus
this uncommitted diff: the command above with the staged fixed input paths exited 0. Standard unittest output follows
(12 test methods, with positive and negative subcases; no runtime test count):

```text
test_each_stage_requires_same_call_input_value_result_binding (__main__.StaticConnectionTests.test_each_stage_requires_same_call_input_value_result_binding) ... ok
test_every_required_field_missing_fails_closed (__main__.StaticConnectionTests.test_every_required_field_missing_fails_closed) ... ok
test_exact_fourth_set_argument_no_l58_type_transfer (__main__.StaticConnectionTests.test_exact_fourth_set_argument_no_l58_type_transfer) ... ok
test_fixed_sources_and_current_tree_mapping (__main__.StaticConnectionTests.test_fixed_sources_and_current_tree_mapping) ... ok
test_four_synthetic_contracts_only (__main__.StaticConnectionTests.test_four_synthetic_contracts_only) ... ok
test_incomplete_proposal_or_swapped_complete_input (__main__.StaticConnectionTests.test_incomplete_proposal_or_swapped_complete_input) ... ok
test_invalid_encoding_has_no_boolean_or_branch_credit (__main__.StaticConnectionTests.test_invalid_encoding_has_no_boolean_or_branch_credit) ... ok
test_missing_or_changed_source_and_candidate_bytes (__main__.StaticConnectionTests.test_missing_or_changed_source_and_candidate_bytes) ... ok
test_observation_claims_and_hold_overrides_are_rejected (__main__.StaticConnectionTests.test_observation_claims_and_hold_overrides_are_rejected) ... ok
test_raw_mask_two_is_not_ordinal_two (__main__.StaticConnectionTests.test_raw_mask_two_is_not_ordinal_two) ... ok
test_stale_mapping_and_selected_implementation (__main__.StaticConnectionTests.test_stale_mapping_and_selected_implementation) ... ok
test_wrong_negation_edges_or_short_circuit (__main__.StaticConnectionTests.test_wrong_negation_edges_or_short_circuit) ... ok

----------------------------------------------------------------------
Ran 12 tests in 0.044s

OK
```

## Evidence boundaries and remaining gaps

The [placement audit][audit] and [object-only compilation][compile] remain
historical evidence. The old 5/5 and 3/3 suites and object compilation are not
rerun. No definitions, axiom, pin, TCB or Kernel change is made.

Drafted: static correspondence and hypothetical connection schema.
Mechanically checked: only the new Python structural tests, as reported with
their exact command/output. Executed: no Mizar-evo/`ec_rup`/Rust binding.
Proved: nothing. Local/linked source proofs, pilot execution, R generation and
P ⇒ R validation receive no credit.

Actual invocation/argument identity, selected executable binding, observed
decoded value/Boolean/negation/edge, source-to-runtime correspondence, runtime
eligibility, complete records and subsequent operands remain unresolved.
Static hashes and consistent fictional records discharge none of those gaps.
HOLD and NO-RETEST remain unchanged.

[placement]: https://github.com/aabaa/mizar-evo-formal/issues/25#issuecomment-8022109022
[conditions]: https://github.com/aabaa/mizar-evo-formal/issues/25#issuecomment-8014890114
[projection]: https://github.com/aabaa/mizar-evo/pull/249#issuecomment-8013922067
[definition]: https://github.com/aabaa/mizar-evo-formal/blob/e196ab5c1df4adfec86a97d7b5d15cca5fbc1399/formal/fol/syntax.miz#L192-L204
[base]: https://github.com/aabaa/mizar-evo-base/blob/fd458ffe891dafd8d5df366fe98b8bf5cf276693/stdlib/candidates/rank2.rs
[audit]: https://github.com/aabaa/mizar-evo-formal/issues/25#issuecomment-8022683013
[compile]: https://github.com/aabaa/mizar-evo-formal/issues/25#issuecomment-8026034436
