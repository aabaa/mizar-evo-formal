# SRC-06/v1 declaration stamp • isolated candidate for #39

**Draft only.** [stamp.patch](stamp.patch) changes the producer
`TrDeclarationStampDef` in a scratch copy, with the same typed parameters
and set result. Four codes cover all 22 stamp fields. Three additional
codes define layouts only. The patch addresses **4 of 22** original
set slots in the [#352 inventory](../structure-set.md). No graph format
has migrated. **Typed identity reflection is blocked** on the full domains.
Do not use the candidate for authentication or as an admitted definition.

The base is #350 `fd43b57bd2edc065faa20dad4195af9913a0a914`, tree
`7d96ccfc7aeb5928e2da1993c9539f02b1857c87`. The #352 reference is
`c55f93bc8db0ac70fe49461a0ae3875a5862b54f`, tree
`6a06517b006667c0f29760a3292e388bf9f14523`. All 17 files (167731 bytes)
match the frozen blobs. No public source, import, theorem, pin or trust
rule changes. Coordinates below are one-based original lines and zero-based
UTF-8 byte intervals [start,end), excluding the final newline.

## Source and representation

D means [definitions.miz](../definitions.miz) and O means
[staged_origins.miz](../staged_origins.miz). The [field map](fields.tsv)
records every original declaration and corresponding candidate term.
The nominal keys below include the declaring module and original ordinal
from #352. Never resolve by short name or by candidate item number alone.
The schema is fixed to this revision. The two tag coordinates are the
existing [finite ordinals](../../fol/syntax.miz#L8-L27) under `fol_pair`.

| Original owner | Lines | Original struct | Tag | Candidate definition | Fields |
| --- | --- | --- | --- | --- | ---: |
| fol/syntax #46 FolSignature | 253–258 | 6165..6327 | (0,0) | O 2873..3151 | 4 |
| source/types #5 TypVocabulary | 37–43 | 935..1130 | (0,1) | O 3153..3470 | 5 |
| D #0 DefDeclaration | 12–21 | 413..675 | (0,2) | D 754..1127 | 8 |
| O #0 TrDeclarationSite | 11–17 | 558..772 | (0,3) | O 3472..3821 | 5 |
| O #1 TrExtension | 21–31 | 790..1116 | (1,0) | O 4446..4947 | 9 |
| fol/semantics #3 FolInterpretation | 34–38 | 1160..1293 | (1,1) | O 4949..5211 | 3 |
| O #2 TrOriginData | 41–51 | 1595..1894 | (1,2) | O 5213..5626 | 9 |

O80–87 moves from 2811..3057 to 3900..4239. Only its RHS changes,
from O86 3011..3051 to 4100..4233. With P = fol_pair, write
E_T(x) = P(tag_T,P(c₁,…P(cₙ,∅)…)). The stamp becomes
σ = P(E_S(S),P(E_V(V),P(E_D(D),E_L(L)))). There is no fifth stamp
component. Of the 43 declared fields, 40 are sets used verbatim.
X's first three components encode D,V,L recursively in that order.
They contribute 18 set leaves before goals, goal_ids, static_receipts,
static_direct, edge_support and axiom, giving 24 leaves in X.
F.signatures and F.extensions retain the full supplied sets. Encoding F
does not encode their rows.

## Hand argument and exact remaining obligations

The authority is EN `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
[§§3.4–5, 3.7][types], [§§5.5, 5.7–8][structures] and
[§§10.1, 10.3.1, 10.6, 10.12.2][func]. These are mathematical
arguments and obligations. No syntax, typing or proof verdict was obtained.

1. **Guards and totality.** Each original binder supplies its own Structure
   predicate. Apply the corresponding selector guard once for each field.
   For X.declaration, X.vocabulary and X.location the results are the three
   named receiver guards. Apply those encoders before pairing. For every
   other field the result is set. The ordinal constants and tail are sets.
   Induct from the tail using FolPairDef on two sets at every step, including
   the tag and three outer stamp pairs. Congruence makes each explicit term
   single valued. Check these guards and all equation instances mechanically
   on the original domains, without a Structure-to-set rule.
2. **Equality.** For a fixed owner, typed equality implies code equality by
   substitution. Conversely, apply [pair injectivity](../../foundation/collection_lemmas.miz#L115-L143)
   to the outer pair and then each tail. The seven tags are pairwise
   distinct by coordinate recovery and the distinct ordinal sizes 0–3.
   This proves separation by declared owner and recovers precisely all set
   leaves, recursively for X. Conversely equal leaves rebuild the same
   code. Three more pair inversions give the corresponding equivalence for
   σ and all 22 projections. The old expression passes Structures to set
   parameters, so it supplies no well-typed set term for an equation
   equating old and new bytes. The comparison here is between the two
   original typed tuples and their candidate codes. No proof trace is used.
3. **Limit of reflection.** Each owner T still needs E_T(x) = E_T(y) ⇒
   x = y for *every* pair of T values. §5.8.5 gives field extensionality
   only for exact instances. Under §5.8.3 a descendant may satisfy the
   parent predicate by subsumption. Two such values can agree on every
   parent selector and differ on an additional selector. The codes then
   coincide, while equality would contradict congruence of that selector.
   Even an exact outer X cannot settle this for its nested values.
   This is a limitation of the general inference, not a discovered pair
   in the fixed graph. No exactness restriction or additional premise was
   inserted.
4. **Decoding.** The intended inverse relation is “x has type T and
   z = E_T(x)”. Test the owner, exactly n pairs, the empty tail and each
   nested image. Recover set coordinates, apply the named constructor
   with its original guards, and re-encode for comparison. On the image,
   encoding the reconstructed value returns z by the selector laws.
   Decoding E_T(x) back to x uniquely needs step 3. A foreign tag, wrong
   arity, bad tail or invalid nested value cannot supply a witness.
   Swapping unequal set fields can describe a different valid value.
   It must fail comparison with the frozen receipt. A code-shaped set is
   still a set. No executable decoder or unrestricted inverse is claimed.

## Storage and consumers

[All nine direct calls](uses.tsv) retain their exact source text. Replacing
the producer gives the same expression on both sides of these comparisons
when resolved against the candidate. This supplies no old-byte compatibility.

* [Tracer obligations](../../../tracer/obligations.miz#L171-L224) builds
  P(request_identity,P(raw,P(1,P(σ,kind)))) at 192–193, stores it by goal
  ID in owners, passes it to trc_obligation and stores the emitted row in O.
  [Rows](../conditional_obligations.miz#L114-L130) require that owner via
  O70–77 and that very row. Preserve the same request, provenance, old S
  at declaration, goals and extension, the interval [d,e), empty contexts,
  the successor signature, side-direct support and actual K before e.
* TrStaticStampDef O89–92 (3059..3197 → 4241..4379) still pairs σ with
  the **direct** keys. [Fixture construction](../../../tests/tracer/translation.miz#L212-L264)
  and [validation](../../../tests/tracer/validation.miz#L261-L263) use
  empty direct keys. X.static_receipts stores J. The axiom replacement
  carries it through unchanged. [Introduction](../conditional_obligations.miz#L167-L192)
  and [the Tracer](../../../tracer/definitions.miz#L19-L45) check membership
  before support closure, including zero goals. Keep static and type support
  before d. [Sufficiency](../translation_lemmas.miz#L115-L127) and
  [composition](../../soundness_lemmas.miz#L57-L89) separately require
  authenticated_static at e with H, X's exact components and X.static_direct.
  External authentication still needs a matching producer and correspondence.
* To transport the comparisons, prove equality of two static keys iff
  their four typed inputs and direct sets agree, and equality of owned
  origins iff request, raw provenance, kind, typed snapshot and goal slot
  agree. Pair inversion reduces both to step 3. Also prove preservation
  and reflection of membership in the independently authenticated sets.
  Matching projected fields alone cannot discharge this.

### Unchanged boundaries

The [original slots](../structure-set.tsv) outside the stamp remain open.
The following are joint obligations for producers and consumers. No read
was switched in isolation.

* **Declaration key (1).** D265–271 11648..11950 → 12095..12397 is
  byte-identical. D in J (11812..11818), D in visible (11821..11833)
  and D in imported (11861..11874) are [primitive membership][membership]
  with a Structure as the left object. Retain these, D259 and
  conditional_obligations:204. Only fol_value(P,D,i) at 11896..11914
  needs a set key (D at 11909..11910). Transport P's declaration keys
  with def_declaration_code, including [both writes](../definition_examples.miz#L266-L275)
  and [the strict-order target](../definition_lemmas.miz#L86-L89).
  Preserve natural site, imported alternative and natural i in site.
  If distinct declarations collapse, an earlier row could license the
  wrong D. Do not confuse this P with L's registration positions.
* **Stage signature (1) and extension (9).** O59,103,122,169,180,205–206,
  conditional_obligations:206,218 and translation_lemmas:121 require
  coordinated table changes. Prove lookup both ways, preserving keys,
  value multiplicity, exact domains, ranges and functionality. For example
  the edge at e must correspond in both directions to the stored pair
  P(e,E_X(X)), including every X with that code. O137–140
  covers signatures through the final event. O164–170 requires an edge
  witness at each scheduled key. O103 alone lacks that premise. A malformed
  value cannot establish absence at O205 or evade universal checks at
  218/121. Preserve the typed equalities and all nine installed fields.
  [Signature writes](../../../tracer/translation.miz#L299-L305),
  [extension writes and updates](../../../tests/tracer/translation.miz#L212-L240),
  all [other fixtures and casts](../translation.md#separate-set-arguments-and-verification-boundary)
  and alignment must agree. A default zero from [trc_get](../../../tracer/values.miz#L37-L45)
  cannot identify a missing or ambiguous row.
* **Model path (6) and request (1).** O200,204 twice,217 and
  translation_lemmas:136,178 require the same initial and adjacent
  interpretations, reduct, axiom, introduction, assignment and satisfaction
  guards. Cover every path row without bounding interpretation tables.
  Translation_lemmas:118 needs P(E_F(F),P(U,O)) with the complete request
  and ledger. Preserve [composition and path uses](../../soundness_lemmas.miz#L28-L114).
  [Resolved stamps and results](../../../tracer/obligations.miz#L83-L135)
  and return at 224 must agree with [replay](../../../tracer/validation.miz#L41-L142),
  symbol origins and [alignment](../../validation.miz#L133-L185).
  The [S0 stamp](../../../tracer/translation.miz#L253-L260) also contains
  I and E outside the seven owners. No new representation for them is assumed.

## Verifier boundary and evidence

The [unchanged open target](../translation_lemmas.miz#L139-L145) occupies
8136..8624, SHA-256 `fe8ceb24245a7306c911b07fd63c6518ff40c216b66309dd1bf6f072c6ec0bc8`.
Its sole antecedent still uses the original introduction. The [#299/#300
observations](../structure-set.md#coverage-and-evidence) orient written
slots (0,2,3,1,4…14) and formula locations only. No observation or proof
trace was transferred to a changed declaration.

The read-only binary at
`/data/project/run-targets/dot-252-b909a5fa.epQhLnvA/debug/cargo-mizar`
matched the archived `b909a5faba5cb31877c17e0d6f6359db3972eb55` SHA-256
`d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d`
and ELF build ID `70ab2d00e6d30c48ab3fd6327c20e947309faa63`.
The local Git lookup did not resolve that commit. The binary directory
lacked cargo-mizar.d.
The saved mapping identifies tree `44340024bf08b11641e3910adcd7c2e1be615690`,
available at `34c594cdc7564213f10c220238bc57461b90a760`.
[Source collection][collector] rejects non-predicates with Structure
parameters before the RHS. The [locus check][loci] separately requires
positional agreement. No supported verifier path was established for
these typed functors. A future check would need to admit the actual
definitions, check all guards, resolve the unchanged calls and replay
the original statement with its dependencies and proof.

**New comparison CLI calls 0. Formal acceptance 0.** No parser, solver,
local or linked proof, execution, R generation or P ⇒ R check. No replay
of the stopped codec input, field update or historical checks.

### Author checks

The unsigned scratch evidence is in `/tmp/dh-stamp.iDNP5tFk`. Each row
ran as `bash "$w/<step>.sh" > "$w/<step>.out" 2> "$w/<step>.err"`
from the repository root with w set to that directory. Git 2.43.0,
Python 3.12.3. All five exited 0 with empty stderr (SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`).
The diff command's expected status 1 denotes differences.

| Step | Scope | stdout SHA-256 |
| --- | --- | --- |
| 01-base | Git blobs, 17 byte comparisons, comparator identity and collector inspection | `ab11054037b97ba5939dd1a58c5d5bc784b5009cdbd0405b42d161fe3c844972` |
| 02-draft | Two isolated edits and unified diff, +71/−1 | `e89e12e9f490e385018f6bb1d9779cfa58e27596c4486414eb33347843e4782e` |
| 03-roundtrip | Forward apply, reverse apply, complete directory comparisons and eight delimiter counts | `ba120019cbd3ed7947b12667871121a95b44b809205ff7987b31ae4c27e6549e` |
| 04-layout | Seven layouts, 43 fields, exact stamp, 22 original slots and 11 synthetic text controls | `d5416b529b974d18cdb9cc74948cce51d3b6d66ba18942055eb8de3538f82c54` |
| 05-sites | Nine calls, four retained source blocks and four availability operands | `bfa4f498a244aa416b6f278429cea85110f5d5fb58cd4a71700bceb3fcf6485a` |

The diff is sufficient to recreate the two candidate files from #350
in a **fresh scratch directory**. Use `git apply --check --whitespace=error`
then `git apply --whitespace=error` there with the absolute patch path.
The original D and O SHA-256 values are
`950e641bcefcf53d570f664a6f2061456f51572130d6aa033f4e4b354a7fac94` and
`f99ab7cbdeec18d325a81f3294b16ac36e9db2fa2f1a08eb7729f579ed6b1966`.
Candidate D and O are
`1e512b1afe30e25bb45a81b6ad7bfec0b851c7b08532cd1d4fbf49daa6480abb` and
`07d239fcf04b57e8ea3b587b369594f375a5ade1febbb197c80ed5b5a80c69be`.
Patch SHA-256 is `2bed58bfcf28b7d1bb7fd74e16eb9c5619fe648433af46784ce9180f614ab159`.

`python3 -I "$w/layout.py"` (script SHA-256
`521445733838cb497cfa18bede20b01da592d3ff6bd9c88b9e04b91ddb626475`)
compared whitespace-stripped terms to right folds over the original
declarations and checked the stamp literally. One synthetic three-field
layout with a nested middle owner matched. Ten variants failed as expected
for foreign tag, nonempty tail, omission, duplication, swap, flattening,
wrong nested owner, wrong receiver, extra field and missing delimiter.
These are checks of spelling and shape only. The published field map
distinguishes the two line columns in the header. Its rows are unchanged.

[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[func]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[membership]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#1453-set-membership
[collector]: https://github.com/aabaa/mizar-evo/blob/34c594cdc7564213f10c220238bc57461b90a760/crates/mizar-checker/src/source_sequent.rs#L3776-L3783
[loci]: https://github.com/aabaa/mizar-evo/blob/34c594cdc7564213f10c220238bc57461b90a760/crates/mizar-checker/src/source_sequent.rs#L4024-L4031
