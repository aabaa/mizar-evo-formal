# Structure arguments at set boundaries in SRC-06/v1 and its imports

**Static design for specialist review.** The [22 argument rows](structure-set.tsv)
identify **21 calls in four modules** of [Formal #350][fixed]. Two slots
belong to the same inner pair. The four stamp arguments account for only
four rows. The other 18 require a signature value, nine extension values,
six model values, one declaration key and one request component. Only
`FolPairDef` and `FolValueDef` receive whole Structures in set slots.

This extends the preserved survey 567 (four stamp types, 22 fields,
nine direct uses across the wider repository). Three of those uses are
inside this graph. They take correctly matched **named** arguments.
The mismatch is inside the stamp body. The [open boundary][target] has
no direct mismatch. It depends on the introduction, hence on the stamp,
rows and ledger. See the [hand derivation](translation.md#declaration-and-extension-bounds)
for the separate proof obligation.

## Reading the inventory

All locations refer to `fd43b57bd2edc065faa20dad4195af9913a0a914`,
tree `7d96ccfc7aeb5928e2da1993c9539f02b1857c87`. Lines start at one.
`a..b` means UTF-8 bytes [a,b). Slots and field ordinals start at zero.
Use the full original path and name. `#local:n:name` records declaration
order in that module, following the saved comparison convention.
A theorem is identified by path, label and source head, with no admission
implied. `caller_head` covers the keyword through the written pattern or
theorem label. `binding_span` and `type_span` locate the actual's binder
and its domain in the caller. `formal_span` is in the callee. All 22 actuals
are bare variables. The last column gives any **other** projection in that
call as expression@span, owner#ordinal@member-use span. A dash means none.

| Original callee in `formal/fol/syntax.miz` | Written slot → binder slot and name span | Domain span |
| --- | --- | --- |
| [FolPairDef][pair] #4 `fol_pair` 781..841 | 0→0 x 766..767, 1→1 y 769..770 | both set 774..777 |
| [FolValueDef][value] #41 `fol_value` 5190..5257 | 0→0 R 5172..5173, 1→1 x 5175..5176, 2→2 y 5178..5179 | all set 5183..5186 |

`fol_value(R,x,y)` tests membership of the pair in R. Its key x and
value y are separate obligations. R always has a set domain here.
For example, [conditional_obligations:206][use] selects
`F.extensions` 10380..10392 and `L.extension_event` 10394..10411,
both sets. Only `X` 10413..10414 conflicts with y. At line 218 the
key is the quantified set e. Its X binds at 10985..10986, a different
occurrence from 10347..10348 at line 206.

## What must change together

Below, O denotes [staged_origins.miz][origins], C
[conditional_obligations.miz][conditional], T [translation_lemmas.miz][lemmas]
and D [definitions.miz][definitions], all under `formal/source/`.
Each row names the proposed change at the exact calls in the TSV.
Keep the original typed variables, graph domains and quantifier scopes.

| Consumer and slot | Required correspondence |
| --- | --- |
| D270, key 1 | Look up the full `DefDeclaration` code in P. Preserve the imported alternative and the strict local position test. Keep SRC-04 availability separate from conditional use. |
| O59, value 2 | Read the `FolSignature` code at i and retain `fol_signature(S)`. O137 checks the whole graph through the final signature at event_count. |
| O86, pair slots 0,0,0,1 from outside in | Substitute the four codes at S,V,D,L in the existing right-associated stamp. Keep the set result, owner and direct-key pair unchanged in shape. |
| O103,122, value 2 | Read `TrExtension` at e for **all** prior edge supports, and at w for the exact defining axiom and support of premise tag 3. |
| O169,180, value 2 | Recover the scheduled edge at i, its location event and declaration for the successor signature. Include the axiom of each preceding e in the old background. |
| O205,206, value 2 | Preserve both the negative existential with H = J and the positive extension branch at i. A malformed row cannot establish absence. Keep the reduct, old-model introduction and successor satisfaction tests. |
| C206,218, value 2 | Match the installed edge at the frozen extension event on **all nine** fields. Independently retain universal introduction for every edge at e with its exact successor j. |
| T121, value 2 | Recover every extension for the old core theory and authenticated static receipt at e. A failed decode must never exempt an edge from this requirement. |
| O200,204 twice,217 and T136,178, value 2 | Read `FolInterpretation` at zero (M), i and j (H,J), then at i (M) for path claims, closed claims and source claims. Preserve the same interpretations and assignments. The path is a semantic witness only. |
| T118, pair slot 0 | Pair the complete `TrOriginData` code with the original pair (U,O) for request membership. Here O in the formula is the ledger. Preserve authentication separately from static receipts and validity. |

The three graph checks O137,164,199 use [FolGraphDef][graph] #42
`fol_graph(R,A)`, set slots 0,1. Their R arguments are already sets
(`F.signatures` 5430..5442, `F.extensions` 7123..7135, `path` 8647..8651).
Graph functionality alone cannot establish that a value has the right code.
Consumers of `tr_stage_signature(F,i,S)` (written → binder 0,2,1)
are O113,137,140,144,167 twice,188,203 twice, C19,20,116,123,177,220 twice
and T119,122,136,177. Retain its typed interface.

## Original owners and projection checks

Each link fixes the module, declaration and complete ordered field span.
Each listed field occupies the next source line after the struct header.
The third column counts matching whole named arguments, including named
selector results. The fourth counts mismatched slots only.

| Owner in original module | Stored fields in ordinal order, set unless indicated | Named | Mismatch |
| --- | --- | ---: | ---: |
| [fol/syntax #46 FolSignature][signature] | functions, predicates, function_arities, predicate_arities | 368 | 2 |
| [source/types #5 TypVocabulary][vocab] | object_symbol, set_symbol, attribute_symbols, attribute_bases, identities | 146 | 1 |
| [source/definitions #0 DefDeclaration][declaration] | identity, kind, symbol, parameter_type, assumption, result_type, body, coherence_request | 50 | 2 |
| [source/staged_origins #0 TrDeclarationSite][site] | declaration_event, extension_event, visible_inputs, declaration_positions, source_origin | 11 | 1 |
| [source/staged_origins #1 TrExtension][extension] | declaration → DefDeclaration, vocabulary → TypVocabulary, location → TrDeclarationSite, goals, goal_ids, static_receipts, static_direct, edge_support, axiom | 0 | 9 |
| [fol/semantics #3 FolInterpretation][model] | domain, function_values, predicate_values | 85 | 6 |
| [source/staged_origins #2 TrOriginData][data] | request_identity, event_count, signatures, background, contexts, provenance, premises, side_direct, extensions | 53 | 1 |
| [source/syntax #79 SrcInput][input] | version, source_id, source_bytes, environment, origin, tokens, nodes, diagnostics, recovered | 50 | 0 |
| [source/environments #21 SrcEnvironment][env] | syntax_environment, modules, namespaces, dependencies, reexports, roots, order, symbols, owners, public_symbols, roles | 30 | 0 |

For the TSV's projections the original field declarations in O are
`TrOriginData.signatures` #2 1692..1716, `extensions` #8 1863..1887
and `TrDeclarationSite.extension_event` #1 631..660. The last field
also ends O170's chain. There `X.location` 7463..7473 selects #2
(member 7465..7473) and `extension_event` 7474..7489 yields set.
This two-step reading is static. The saved arguments exercised only
single selectors.

### Extension after lookup

These spans locate the selector **names** after `X.` in each consumer.
C207–208 compares to the supplied values. C221–222 passes them to
`TrDefinitionIntroductionDef` (C174 #9). Keep declaration order in the
code even when a caller changes the argument order.

| X field and declaration span in O | C207–208 | C221–222 | Written → binder, domain as above |
| --- | --- | --- | --- |
| 0 declaration 821..857 | 10426..10437 | 11237..11248 | 2→3 D |
| 1 vocabulary 862..896 | 10446..10456 | 11223..11233 | 1→2 V |
| 2 location 901..937 | 10465..10473 | 11258..11266 | 5→5 L |
| 3 goals 942..961 | 10482..10487 | 11294..11299 | 9→9 M |
| 4 goal_ids 966..988 | 10496..10504 | 11303..11311 | 10→10 ids |
| 5 static_receipts 993..1022 | 10521..10536 | 11315..11330 | 11→11 J |
| 6 static_direct 1027..1054 | 10545..10558 | 11334..11347 | 12→12 static_keys |
| 7 edge_support 1059..1085 | 10577..10589 | 11351..11363 | 13→13 K |
| 8 axiom 1090..1109 | 10598..10603 | 11367..11372 | 14→14 a |

Other X selectors in O are edge_support at 103 (3673..3685) and
122 (4676..4688), axiom at 122 (4662..4667), 180 (7959..7964)
and 208 (9290..9295), and declaration at 170 (7515..7526,
D66 `def_signature` 1→2 D) and 207 (9200..9211,
D312 `def_introduction_holds` 2→2 D). In T123 vocabulary
7190..7200 feeds `types.miz:204 typ_core_theory` 1→1 V.

O85 #6 `tr_declaration_stamp` maps 0–3 identically to the first four
owners in the table above. The spans below cover whole arguments.

| Slot and O binder | C126 goal owner 6269..6301 | C175 direct receipt 8555..8587 | T124 authenticated receipt 7242..7306 |
| --- | --- | --- | --- |
| 0 S 2828..2829 | S 6290..6291 | S 8576..8577 | H 7263..7264 |
| 1 V 2853..2854 | V 6293..6294 | V 8579..8580 | X.vocabulary 7266..7278 |
| 2 D 2879..2880 | D 6296..6297 | D 8582..8583 | X.declaration 7280..7293 |
| 3 L 2906..2907 | L 6299..6300 | L 8585..8586 | X.location 7295..7305 |

At T124 the three member names begin two bytes after the X. T125
static_direct 7320..7333 feeds O91 `tr_static_stamp` slot 1, a set.
Keep the receipt requirement even for zero goals.

D259,269 twice,270 and C204 put a declaration on the **left** of
membership. Preserve J, visible and imported membership on the original
values. O168,205 and C207 use typed equality. None of these is a call
to a set-only formal. No whole Structure was identified on the right of
primitive membership. `SrcInput` and `SrcEnvironment` remain distinct
typed inputs. An input's set-valued environment field cannot substitute
for the environment Structure.

## Smallest explicit extension of 567

Use the same mathematical construction at **seven** nominal boundaries.
The four stamp codes are reusable. Add an extension code for the schedule,
an interpretation code for semantic paths and an origin-data code for
request authentication. No code for the two source inputs is motivated by
this graph. Keep the set library, predicate domains and typed calls intact.

Write P for [the existing pair][pair]. For owner A with ordered field
codes c₁ through cₙ use `E_A(x) = P(tag_A,P(c₁,…P(cₙ,∅)…))`.
Use distinct fixed set tags, for example seven different finite ordinals
with their distinctness proved from the existing basis.
Bind the tag to the original declaration and ordered schema independently
of local aliases. Use each set field verbatim. In the extension list the
first three elements are the **complete codes** of declaration, vocabulary
and location, in that order, followed by the six unchanged set fields.
Thus X contains 24 set leaves with three nested owner tags plus its own.
Keep the two graph fields of origin data as full graphs with the agreed
row representations. A request ID, digest, selected symbol, flattened
tuple or projected carrier loses information. No implicit conversion.

For each conflicting slot use the corresponding explicit code of the same
bound value. For example O59 would test lookup of the code of S at i
and still check S itself. O103 would look up the code of X at e and
still use X.edge_support. C206 and C218 must use this same extension
representation. These are proposed mathematical changes, with the
following obligations before any source substitution.

1. **Domain and identity.** Derive every receiver, selector, nested owner,
   constructor and result guard from the original binders under the
   [pinned Structure rules §§5.5, 5.7–8][structures] and
   [§3.7][guards]. Prove total single-valued coding over the whole
   declared domain. Prove equal typed values give equal codes and recover
   every field from equal codes by pair injectivity, recursively. Prove
   those field equalities imply original typed equality. Exact-instance
   extensionality alone leaves a gap if descendants can share projections.
   If that gap remains, stop here. Restricting the binder to exact instances
   would strengthen the premise. [TG sethood][tg] grants no static widening.
2. **Canonical image.** Prove disjoint tags and both round trips on typed
   values and canonical codes. Characterize the image by exact arity, tail,
   nested tags and original guards. Refuse foreign owners, malformed spines
   and invalid nested values. Swapping unequal set leaves may encode a
   different value and must defeat reuse of the old receipt. Do not assume
   arbitrary sets are disjoint from code-shaped sets.
3. **Tables and polarity.** Prove lookup preservation and reflection for
   each represented key or value, including uniqueness, absent keys, domain,
   range, multiplicity of distinct witnesses and every original graph guard.
   Account for all rows and both directions of each quantifier, especially
   O205 and C218/T121. A missing row, an undecodable row and multiple
   values are different. Show coverage from existing conditions wherever
   used. O103 in isolation has no schedule premise. If the correspondence
   needs an additional graph invariant, that use remains blocked. Never
   filter malformed rows, insert a new premise or infer an edge from a tag.
4. **Consumers.** Show that changing representation commutes with every
   table producer, origin, ledger, direct receipt and authenticated request
   comparison, including unchanged set components and equality to external
   data. Preserve the declaration snapshot, old signature through e, goal
   interval [d,e), empty contexts, direct versus transitively closed support,
   strict earlier bounds and successor signature. Preserve all model and
   assignment guards, even for infinite interpretation tables. No encoding
   establishes authentication, stage validity, or model existence.

## Coverage and evidence

The files below are relative to `formal/` with suffix `.miz`. Counts
cover explicit non-nullary applications in definitions and statements,
including nested calls. Named counts are matches. A projection returning
set contributes to slots but not to named matches. A multi-hop selection
counts as one path. Each edge is counted at its importer.

| Module | Imports | Calls | Slots | Named | Mismatch | Selector paths |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| fol/syntax | 0 | 123 | 277 | 9 | 0 | 14 |
| foundation/integers | 1 | 85 | 181 | 0 | 0 | 0 |
| fol/binding | 2 | 186 | 504 | 26 | 0 | 0 |
| fol/semantics | 2 | 141 | 501 | 41 | 0 | 25 |
| foundation/collections | 2 | 59 | 123 | 0 | 0 | 0 |
| foundation/data | 3 | 47 | 114 | 0 | 0 | 0 |
| source/syntax | 3 | 227 | 588 | 1 | 0 | 27 |
| source/environments | 2 | 158 | 471 | 29 | 0 | 55 |
| source/types | 4 | 115 | 253 | 36 | 0 | 40 |
| source/registrations | 3 | 155 | 432 | 80 | 0 | 3 |
| source/definitions | 5 | 172 | 541 | 167 | 1 | 137 |
| source/translation | 6 | 115 | 338 | 29 | 0 | 29 |
| source/meaning | 9 | 79 | 285 | 14 | 0 | 36 |
| source/proof_obligations | 9 | 137 | 435 | 32 | 0 | 25 |
| source/staged_origins | 10 | 95 | 279 | 47 | 15 | 43 |
| source/conditional_obligations | 10 | 116 | 420 | 104 | 2 | 75 |
| source/translation_lemmas | 13 | 114 | 498 | 178 | 4 | 26 |
| **Total** | **84** | **2124** | **6240** | **793** | **22** | **535** |

**Method.** Compare the 17 Git blobs (167731 bytes) to the two saved
inventories. Follow the 84 original direct imports in source order, including
eight `.syntax as SrcSyntax` aliases. Index earlier local and direct public
names. Strip comments without moving byte offsets, split nested arguments
by balanced delimiters, match each written locus by name to its declared
binder, and follow explicit receiver types and ordered fields. Inspect
remaining whole-record operands separately. Treat ambiguous or missing
identities as unknown. No such case was needed to assign the 22 rows.
This text survey assumes the written scopes and heads. It cannot certify
parsing, visibility, elaboration, inferred types or the validity of guards.
Nullary functors have no argument slots. The [proof tail][tail] adds three
calls (16 slots, six named matches) and one selector, with no further
mismatch. It is outside the statement counts and supplies no evidence.

**Saved comparisons.** [Core #299][core299] supplied 45 arguments at
C205, C221 and T143, including nine X projections. [Core #300][core300]
supplied 251 nodes for the open boundary, introduction and support.
Cross-checking the saved 86 written slots preserves the introduction
permutation 0,2,3,1,4 through 14, `goals` → M at 9, and
`tr_support(O,static_keys,stat)` → O,D,K (all sets). Neither collection
traversed every callee body. Earlier stops at O22 `842..856` and T151–167
`8961..9936` remain historical failures. Ordinary definition replay still
needs the binder map and support for Structure parameters on functors.

**New observations.** Offline byte indexing and document checks only.
The 11 isolated synthetic controls exercised argument splitting, domain
and owner distinctions, projection chains and missing or ambiguous
metadata. No original source edit, acceptance attempt, prior test replay,
processor, solver, local or linked proof, execution of Formal, R generation
or P ⇒ R validation. The proposal changes no definitions or pins.

The review archive records exact commands, sources, raw outputs and
SHA-256 sums. From the repository root with `w=/tmp/boundary17.CByB8tbF`,
`python3 "$w/index.py"` indexed 17 modules, `python3 -B "$w/map.py"`
cross-checked the saved rows and wrote the TSV, and
`python3 -I "$w/synthetic.py"` ran the 11 metadata controls. All exited
0 with empty stderr under Python 3.12.3. The initial index also flagged
three occurrences of `implies (` and repeated object/set variable names
in separate quantifiers. The former are logical connectives and the latter
occur in FolGraphDef, LibPutDef and LibRemoveDef, outside named arguments.
The first document check exited 1 after verifying the 22 rows. Its link
pattern consumed text across lines starting at a byte interval. The archive
retains the original output and the separate line-bounded check.
The TSV has SHA-256
`902df498e6994841d551d02badaf60312cb8755002e20f7f1d07c5bdae59c82c`.

[fixed]: https://github.com/aabaa/mizar-evo-formal/tree/fd43b57bd2edc065faa20dad4195af9913a0a914
[target]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/translation_lemmas.miz#L139-L145
[pair]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/fol/syntax.miz#L24-L27
[value]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/fol/syntax.miz#L213-L217
[graph]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/fol/syntax.miz#L219-L229
[use]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/conditional_obligations.miz#L196-L223
[origins]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/staged_origins.miz
[conditional]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/conditional_obligations.miz
[lemmas]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/translation_lemmas.miz
[definitions]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/definitions.miz
[signature]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/fol/syntax.miz#L253-L258
[vocab]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/types.miz#L37-L43
[declaration]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/definitions.miz#L12-L21
[site]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/staged_origins.miz#L11-L17
[extension]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/staged_origins.miz#L21-L31
[model]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/fol/semantics.miz#L34-L38
[data]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/staged_origins.miz#L41-L51
[input]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/syntax.miz#L548-L558
[env]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/environments.miz#L177-L189
[tail]: https://github.com/aabaa/mizar-evo-formal/blob/fd43b57bd2edc065faa20dad4195af9913a0a914/formal/source/translation_lemmas.miz#L159-L167
[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[guards]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[tg]: ../../docs/migration-assurance.md#tg-sethood-and-static-typing
[core299]: https://github.com/aabaa/mizar-evo/blob/94f4103bc6c3a20930fdc295d272de2e1b43ec35/doc/design/mizar-resolve/en/imports.md#L82-L121
[core300]: https://github.com/aabaa/mizar-evo/blob/0b4c00fd29b9ffe401a583f89694dbbc80661797/doc/design/mizar-resolve/en/imports.md#L123-L143
