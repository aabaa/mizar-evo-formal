# Representation handoff to LIB-02

ASSURE-05/v1 gives planning input to [#38](https://github.com/aabaa/mizar-evo-formal/issues/38).
It changes no representations or [refinement prerequisites](../docs/roadmap.md#assurance-and-composition).
Review actual upstream [Structure §5.8][structures],
[Template §§18.8–9][templates], [Algorithm §20.9][algorithms] and the
[LIB-01 availability findings](foundation/README.md) before selecting a slice.
Structure predicates/projections alone do not supply a lossless embedding
into `set`. No new coercion, syntax, axiom or native collection is proposed.

| Concrete friction / current representation | Small candidate and required old/new correspondence | Proof dependency and migration impact |
| --- | --- | --- |
| `tr_row(G,A,p,K,origin)` and nested premise/extension pairs require repeated projections | Named row view over the **same** code first; later a typed record only with encode/decode. Require decode(encode(fields))=fields and encode(decode(z))=z on exactly formed rows, plus equality iff all fields agree. | Pair/projection lemmas first. Preserve context, origin and transitive support exactly. Changes to #14/#19 requests or codecs and the contracts drafted in #24 need explicit versioning; no concurrent rewrite. |
| `(E,(Z,k))`, `(id,next)` and `lib_ok` consumers have fragile tag/shape antecedents | Reusable Result/pair view; typed Work view only after faithful record/set binding. Require Ok/Err disjointness, payload recovery and malformed refusal; retain arbitrary-witness quantification and exact request association. | Shares foundation proofs across #16/#25. Structural view does not prove encoding refinement, termination or authentication. #53 corrected contracts remain authoritative. |
| LIB-01 exact-domain zero-based graph sequences and maps repeat construction/uniqueness work | Reuse genuine function restriction/update and finite XFinSequence concepts. Relate each code R,n to exactly the same ordered entries 0..n-1, and each map R,A to exactly that domain and graph. | #39's prefix/append/concat/put/remove statements become reusable. FINSEQ_1 is one-based: require explicit i↦i+1 correspondence before use. No silent indexing switch. |
| Finite set witnesses may repeat elements, while sizes require duplicate-free enumerations | Reuse finite-set/cardinality library with enumeration equivalence; prove existence of a bijective enumeration and invariant length, not equality of its order. | Supplies `trc_size`, termination and #40 strict growth. Unordered traversal may change the first reported failure, never successful extensional facts. |
| Repetitive finite earlier-row induction across FOL, AST, ledgers, replay and occurrence encodings | Checked library induction/scheme applications, with an explicit relation between witness rows and original code; prove independence of duplicated/unused witnesses. | [Chapter 18][templates] describes schemes but no importable checked binding was identified. Plan local proofs first; do not invent parameterized predicate syntax or a broad new library. |
| Registration `(fact,K)` alternatives versus plain fact sets | Typed read-only view preserving **all** alternatives, exact seed and context. Erasure maps to plain facts; lifting back requires actual support derivations, never arbitrary K. | #40 ordinary closure and #56 annotated refinement remain distinct; no quotient by equal facts, no minimal-support/intersection shortcut. |
| Formula values shared at distinct occurrence paths; Algorithm edges share equal formula sets | Keep occurrence ID/path and rule/edge graph separate from formula value. Any later DAG correspondence must cover every occurrence/edge and preserve context-sensitive substitution/snapshot lifetimes. | No hash-consing/caching rewrite now. #56 owns coverage/refinement/invalidation if later measurements motivate one. Formula-set equality cannot prove coverage. |

Prefer the pinned genuine MML candidates already cited by LIB-01:
TARSKI/XBOOLE_0 for extensional sets; FUNCT_1 for function graphs;
AFINSQ_1 for zero-based sequences; ORDINAL1 for naturals/induction;
NUMBERS/INT_1 for integer inclusion and division. The cited revision remains
`047822c4d814630b28eec8ca6b455e9eb912d5ff`. These are reuse candidates.
See [foundation status](../README.md#foundations-and-logic) for Mizar-evo imports and correspondence proofs.
For any selected slice, first establish bidirectional representation,
well-formedness, constructor/projection and operation refinement; then migrate
affected targets/examples coherently and recheck exact external contracts.
Unaffected proofs can continue against the old stable interface.

The [LIB-02/v1 follow-up](representation-refactoring.md) adds the #38 owner
examples, exact proposed correspondences and bounded checks at the unchanged
pin. Its first row-view migration is blocked; the planning milestone above
does not imply implementation or closure of #38.

[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[templates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md
[algorithms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
