# Extension storage and origin keys · SRC-06/v1

**Isolated [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) draft. Hold integration.**
The [source patch](candidate.patch) targets #350
`fd43b57bd2edc065faa20dad4195af9913a0a914`. The 200 tracked Mizar
files are unchanged at #352 `c55f93bc8db0ac70fe49461a0ae3875a5862b54f`.
The patch lives outside the source graph. No original theorem, premise,
pin, processor, Kernel rule or axiom changed.

**Local comparison only.** The verified b909a5f binary accepted one
new 15-definition source containing the [six origin predicates](origin_rows.miz).
Replacing the encoded first argument of the request pair with F alone
gave `checker.operand-type`. The positive source uses the original
nine-field owner, set operations and two-frame constructor. The 302 bytes
of the code expression match the proposed functor exactly. This checks
a predicate defining its graph, reconstruction, frame construction,
lookup, request key and resolved output. The two graph fields are opaque
sets in that comparison. It checks neither their contents nor the functor.
No theorem was submitted. Formal acceptance, linked checks, Tracer
execution, R generation and P ⇒ R validation remain at zero here.

## Exact dependency interface

Use [#352's original owners and slots](../../../formal/source/structure-set.md).
Write P for [fol_pair](../../../formal/fol/syntax.miz#L24-L27). For tag
coordinates a,b the set result is P(P(a,b),P(field₁,…P(fieldₙ,0)…)).
Use the original finite ordinals and selector order, including repeated
values. All ordinary set fields survive verbatim.

| Owner | Argument → set | Tag | Payload |
| --- | --- | --- | --- |
| FolSignature | tr_signature_code(S) | 0,0 | 4 fields |
| TypVocabulary | tr_vocabulary_code(V) | 0,1 | 5 fields |
| DefDeclaration | def_declaration_code(D) | 0,2 | 8 fields |
| TrDeclarationSite | tr_declaration_site_code(L) | 0,3 | 5 fields |
| TrExtension | tr_extension_code(X) | 1,0 | code(D), code(V), code(L), goals, goal_ids, static_receipts, static_direct, edge_support, axiom |
| FolInterpretation | reserved for 588 | 1,1 | domain, function_values, predicate_values |
| TrOriginData | tr_origin_data_code(F) | 1,2 | request_identity, event_count, signatures, background, contexts, provenance, premises, side_direct, extensions |

D's encoder belongs in definitions, the other five implemented here in
staged_origins before their first uses. All six blocks and the declaration
stamp match the isolated 587 draft byte for byte. Use a single definition
of each if reviewed together. **Do not stack the two patches.** These
copies make the proposal readable independently of that work. No
verification result transfers. X has 24 set leaves and three nested
tags in addition to its own. The stamp retains P(S′,P(V′,P(D′,L′)))
where primes denote complete codes. Its argument order differs from X's.

The [fixed inventory](../../../formal/source/structure-set.tsv) has
22 slots at 21 calls. The patch substitutes 16 slots at 15 calls, including
9 X and 1 F, 4 stamp, 1 signature and 1 declaration position. The six
interpretation slots at O200,204 twice,217 and T136,178 stay untouched,
as do the five soundness path uses. O, C, T and D below denote the same
source modules and original line numbers as #352.

## Producers, reads and comparisons

* **Extension rows.** In [the two fixture writes](../../tracer/translation.miz#L211-L240)
  event 3 stores P(3,X′). The plan fixes d=1, e=3, the visible registration,
  its position and source origin, all goals and IDs, receipts, direct keys,
  edge support and a zero placeholder. The second constructor reads the
  existing code and rebuilds the singleton with only the axiom replaced.
  It copies the other eight F fields. This fixture is specific to that
  plan. Applying it to arbitrary multi-edge input could discard rows.
  General resolved frames come from outside the Tracer. Every supplied
  edge (e,X) must contribute P(e,X′) exactly once, with the full event
  domain and no other members. There is no authenticated writer here.
* **Graph coverage.** O164–170 requires a graph on E ⊆ event_count. Each
  i in E forces the positive branch and a coded X at i with matching
  extension event. Graph functionality forces its code to equal any
  value at i. Conversely every raw row has a key in E by the no-junk
  clause and pair injectivity. Thus an undecodable value cannot satisfy
  that schedule. O137–140 similarly covers each signature boundary and
  the terminal one. The two S0 writes and all literal signature tables
  store S′, with N′ at the mixed successor. O59 retains fol_signature.
* **Polarity.** O103 includes every earlier edge support, O122 the exact
  tag-3 witness, O180 every earlier axiom. O205 retains H = J and the
  negative existential, O206 the positive reduct, introduction and
  satisfaction tests. Under the schedule, a negative read at i excludes
  a raw row there. **Standalone use remains blocked.** For example
  {P(i,0)} is functional but has no coded X. O205 alone could interpret
  it as absence and O103 could omit its support. Neither a new graph
  premise nor a filter on decodable rows repairs the original contract.
  C218 and T121 quantify over every edge with the schedule supplied by
  staged reference. They retain successor introduction and authenticated
  static receipts respectively. C206–208 checks all nine original values
  at the frozen event, including typed D,V,L equality.
* **Direct readers.** The proposed tracer/origin_codes.miz rebuilds six
  aggregates using existing [projections](../../../tracer/values.miz#L20-L55).
  The first, second and third selectors skip the tag. Dropping three
  right links advances those selectors by three positions. The table
  check tests finite raw graphs, then re-encodes **every** raw value.
  Each of five X and seven signature fetches also tests actual lookup
  and re-encoding before use. Missing and ambiguous keys default to zero,
  which cannot equal a pair. The two-frame fixture checks its exact
  domain, both original typed values and complete F codes. These are
  proposed rejection checks inside Algorithms. They could change error
  order or reject malformed inputs earlier. They supply no theorem
  premise or evidence of normal-return refinement.
* **Keys.** D270, definition_lemmas:88 and definition_examples:268,272
  use D′ for the position graph. Keep D in J, visible and imported
  literally at D259,269–270 and C204. [Primitive membership][member]
  has an object on the left here. Replacing it with D′ would change
  those external sets. Imported availability remains an alternative to
  the strict local test. This P differs from L's registration positions.
  No position functionality or authenticated receipt follows from a hit.
* **Authentication.** T118 and [composition including A1](../../../formal/soundness_lemmas.miz#L57-L89)
  use P(F′,P(U,O)) where O in the formula is the ledger. Owned origins
  retain request identity, raw provenance, kind, complete stamp and slot.
  Static keys pair the stamp with the direct set before closure, even for
  zero goals. Keep S at d, goals in [d,e), S at e and N at its successor.
  The [resolved stamp and result](../../../tracer/obligations.miz#L84-L134)
  use F′,V′ followed by registrations, positions, enumerations, failed,
  and separately F′ followed by rows, closed rows and order. Both are
  right-associated with the original final component. Replay compares
  the full result and independently checks typed I.origins = R.origins
  as required by TvReferenceShapeDef. [Alignment](../../../formal/validation.miz#L150-L170)
  compares both coded graphs but permits distinct premise witnesses.
  Comparing whole F codes across P and R would change that rule.

## Limits of the correspondence

By hand, [selector guards and constructor equations][structures] give set
leaves. Repeated pairing determines a single code. Equal typed values
produce equal codes. Conversely [pair injectivity](../../../formal/foundation/collection_lemmas.miz#L130-L146)
recovers each head and tail, recursively for D,V,L. The ordinals 0–3
differ by membership and pair injectivity separates the tags. A short
or long spine would equate an empty tail with a nonempty pair. Wrong
tags and other tails fail reconstruction. Swapping unequal leaves can
produce a different valid code, which fails comparison to the old one.
A code-shaped set in an ordinary set field remains data.

For an exact constructor tree the reconstructed fields give the original
tree. On the full typed domains [§5.8.5][structures] only gives exact-instance
extensionality. Distinct descendants can agree on every declared field.
A collision even inside D can collapse distinct position keys, rows or
receipts. Hence full equality reflection, both typed round trips, graph
multiplicity and authentication correspondence remain open. No
exactness restriction, arbitrary representative or external authentication
has been assumed. The S0 stamp still needs independent SrcInput and
SrcEnvironment representations. Larger TrcReference, TvResolvedInput,
TvRequest, binding, Algorithm and association envelopes remain separate
blockers. No transport or receipt is issued.

## Evidence

[Commands, raw results and hashes](evidence.txt) include the verified
b909a5f checkout and binary, bounded offline runs and discovery misses.
[Static checks](check.py) rebuilt the four complete fixed modules modulo
new definitions, comments and whitespace, checked 40 fields, reversed
the patch and rejected 16 fresh textual mutations. [Output](static.txt)
includes each source hash. These checks establish text consistency only.

The comparator's [definition collector][collector] rejects Structure
parameters on functors and its [field reader][fields] lacks the plain
named nested field form used by X. No attempt was made to submit that
unsupported path, reuse previous proof inputs or alter the original
[specification pin](../../../docs/upstream-spec.md). The approved
comparison scope ends at the two new local inputs.

[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[member]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#1453-set-membership
[collector]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3776-L3783
[fields]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L5304-L5331
