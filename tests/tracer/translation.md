# TR-04 parser-free regression calls

The [translation tests](translation.miz) combine 39 accumulated failure
comparisons with four early setup-result gates. See the [TR-04 progress
record](../../README.md#reference-generation-and-comparison) for syntax,
execution and proof status at the [parser pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The [#17 review](../../tracer/reference-translation-review.md) gives the
original commands and counts. A syntax observation supplies neither a
computation receipt nor a termination proof.

[translation_fixtures.miz](translation_fixtures.miz) supplies concrete
unresolved records from the [SRC-01 hand tables](../../formal/source/fixtures.md),
with distinct source identities and an explicit synthetic environment and
vocabulary. No parser or elaborator produced them.

| Algorithm | Required comparisons |
| --- | --- |
| `trc_test_fol_translation` | Nested closing/opening preserves local index 0; whole-implication closure shares free IDs; extra enumeration premise and dangling bound index refuse; substitution preserves the inner binder. |
| `trc_test_s0_translation` | The 25-byte false claim produces pending row 3 and `true -> false`; an empty bundle fails coverage. Id produces exactly rows 27/34, original spans, G={2,13}, premises `{Object(13), Eq(13,13)}` and supports `{}` / `{27}`. Row 34 retains three origin witnesses despite two distinct formulas. Dropping row 27 fails coverage; order is `[27,34]`, expression domain has 17 occurrences. Missing authentication blocks; an antecedent mismatch is unsupported by the skeleton. |
| `trc_test_bad_translation_inputs` | Diagnosed/recovered inputs, replaced root and self-child reject as invalid. A well-formed known unsupported formula carrier returns unsupported; it has nonempty reason bytes, since an empty detail would be malformed. |
| `trc_test_introduction_goals` | Registration existence matches the independent judgment; means has existence/uniqueness; equals retains mandatory static kind 3 without optional coherence and kinds 2/3 when requested; mode retains inhabitation; predicate has no logical introduction goal. No declaration is released. |
| `trc_test_origin_generation` | Construct an owned registration goal; reject fabricated background falsum, missing enumeration, failed goal and future direct dependency. Synthetic authentication cannot bypass mathematical origin checking. |
| `trc_test_type_snapshot` | Prepare one lexical-object seed and empty checked table; reuse one completion for existing-term/introduction queries. Reject changed assignment identity even when both snapshots are assumed authenticated, extra fixed-point facts without derivation from the seed, and missing authentication. |
| `trc_test_staged_introduction` | Registration 0 supports declaration 1, own typed existence/uniqueness at 1/2 and extension 3. Goals/axiom are independently constructed. Missing uniqueness ID or exact static stamp blocks. All rows/edge supports stay pending. |

Authentication sets are **synthetic external hypotheses**, not evidence receipts or an authenticator. The staged fixture requires independent justification of its attributed result. The false claim's successful generation is intentional; it is never a theorem acceptance.

The byte strings are exactly 25/136 ASCII bytes without newlines, partitioned into 7/84 tokens with 5/38 nodes. Mathematical ordinal abbreviations require [LIB-01 addition](../../README.md#foundations-and-logic). Temporary Python text tooling expanded the already authored tables into literal expressions; it did not parse source, resolve references, translate, validate AST semantics or execute tests. Any future external-parser demonstration must identify its parser/adapter trust assumption separately.

The following inherited [SRC-06](../../formal/source/translation-fixtures.md) / [TR-03](README.md) mutations are hand-reviewed expectations. See [TR-04 progress](../../README.md#reference-generation-and-comparison) for execution counts.

| Mutation | Required result |
| --- | --- |
| Unused assertion, including falsum | Retain its row; no dead-code or production-directed omission |
| Omit `by A` | Retain the leaf with only earlier type guards; no automatic proposition hint |
| Empty proof or leftover conjunct/universal | Unsupported skeleton; no empty successful proof |
| Earlier claim loses any lexical assumption/guard | Full context inapplicable; block even if its hint set omitted that assumption |
| Falsum laundered through an earlier forged row | Check every origin; a tautological implication does not justify the premise |
| Registration after declaration but before use | Frozen parameter/result/mode support fails; no retrospective repair |
| Wrong declaration/event/old signature or nonempty introduction/static context | Block edge; matching goal syntax is insufficient |
| Omit static typing, uniqueness or existence | Required-kind/coverage gate blocks; equal formulas keep distinct IDs |
| Fresh symbol before extension or extension before its goals | Signature-stage/support-order gate blocks |
| Missing transitive support, including masked `{0,2}` case | Row-wise #16 check blocks; aggregate membership is insufficient |
| Change request/site/S/V/G/C/assignment/W/seed/table/ledger after closure | Ineligible reuse blocks before raw query, even for equal fact bytes |
| `set(t), A(t)` and supported `set & A -> not A` | No conflict-free completion; block before querying the apparent type |
| Only a stronger/different attributed existence key | Exact full-type introduction blocks; no arbitrary-subject existential fact |
| Conditional definition, Algorithm source, nonlocal citation or source application | Explicit unsupported path; no approximation or synthesized fallback |

#20 owns corpus activation, #19 comparison and #18 runtime and codec.
The [roadmap](../../docs/roadmap.md#assurance-and-composition) assigns
sufficiency to #23 and refinement to #56. No ATP or production differential
result supplied an expectation.
