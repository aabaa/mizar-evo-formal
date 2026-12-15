# Strict SubsetTrans · predicate heads and binder groups

[Issue #60][handoff] applies the [TR-02 decision][decision] to the
[importing pilot](../../../docs/migration-assurance.md#strict-subsettrans-pilot).
This experiment uses the [#88 pair][pair] at processor revision
`9a1ca42bbf29c1658fd166f067527a658d2b3b9e` (E) as a comparison input.
[P0](../../../formal/source/parsing.md) and the Formal pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (O) stay unchanged.
See [Migration](../../../README.md#migration) in the root README for
current progress and outstanding obligations.

## Independent expectations

[Hand tables](test_observation.py) use significant occurrence numbers,
including punctuation. A nested tuple records a written occurrence and its
ordered children. Integer leaves refer to the original code tokens.
These are inspection fixtures like [P0's hand tables](../README.md).
The additional shapes are unresolved notation outside S0. They confer no
new SRC-01 version, Tracer support or runtime format.

| Unit | Derivation from E's English specification |
| --- | --- |
| Definition, 113 bytes, 30 terminals | [§9.1][pred] binds X and Y in one parameter group. The pattern introduces `c=` at bytes `[50,52)`. [§§2.3–5][lex] permit use only after the declaration ends at 107. Both `in` heads stay reserved and unresolved. The restriction and body are separate. The last semicolon ends at 112. The independent unit includes the final LF even though the parser root ends at 112. |
| Client, 107 bytes, 31 terminals | Under [§12.3][imports] the prelude `import old.subset;` seeds the body with the public predicate spelling. [§14.8][grammar] gives one X,Y,Z segment and the whole conjunction `[65,80)` under `st`. The two Y uses at 70 and 74 are distinct. The conclusion `[87,93)` precedes the separate [A.16][by] justification. Its reference is `[97,106)`. EOF follows the semicolon. |

The provider bytes match [Base at 28693cac][base] (package 0.1.0).
The [test workspace][workspace] uses **different identities**. It binds
`old` to base 1.0.0 in v1 and `modern` to base 2.0.0 in v2 with identical
source. The capture fixes the exact path-dependent disk IDs, edition 2026,
identity maps, import stub, cache keys and public lexical contribution.
A cache key alone cannot authenticate the complete active environment.
Authentication requires independent binding of the environment contents,
the implicit prelude and the actual lock. No historical pin or package
identity is replaced.

The test projects only [syntax fields][export] into the trees. A separate
comparison inspects the public lexical summary. It excludes production bindings, terms,
formulas and evidence from the trees. The test projection checks backward
edges and single ownership for **this** storage shape, excluding Root's
repeated inventory. Equal-span wrappers collapse at their child slots.
Even the parser's `BuiltinPredicateApplication` projects to raw `Apply`.
Imports and user notation fall outside the [HOST-01 adapter's S0 profile](../../../host/README.md).
The experiment uses no elaborated or resolved input as a substitute.

Controls change the original map, regroup the same 31 terminals, split
`in` or `c=`, lose or duplicate a comma or operand, swap equal Y occurrences,
drop the defining restriction, inject recovery, change the import, provider
or lexical key, or append input. Each mutation must fail its own comparison
without relying on a changed file digest.

## Binder groups

The [binder handover][binders] concerns two distinct parent slots.
[A.12][parameters] gives a definition parameter after `let`.
[§14.4.4][variables] and [§14.8][grammar] give an explicit quantified
segment after `for`. Both allow `be` and `being`, so the qualifier alone
cannot identify the role. The test checks the direct child at zero-based
slot 1 before projection and keeps the distinction in the hand trees.

| Parent in E | Required child in E | Independent group |
| --- | --- | --- |
| `DefinitionParameter` | [`QualifiedVariableSegment`][qualified] | `ParameterGroup` |
| Universal `QuantifiedFormula` | [`QuantifierVariableSegment`][quantified] | `QuantifierGroup` |

The storage names describe E's export. In both groups the names, commas
and qualifier are direct terminals followed by one `TypeExpression`.
The tests substitute the client's kind, swap both provider kinds and
change each provider kind alone. Only the kind fields change. A separate
case moves the type wrapper onto a comma as a `PathSegment`. All preserve
the original bytes and terminals and must fail before wrapper removal.

### Local Mizar-evo rule

[group.miz](group.miz) covers exactly these prefixes. The parent supplies
the site, the original bytes B, the entry cursors (b, k) at a keyword
boundary, the keyword anchor a and its next group child ID g. It must
establish source and environment identity, the preceding layout and the
parent edge. The input must satisfy `src_input` and `pc_inventory` with
natural cursors. C lists the significant token IDs, counting one Space
row per nonempty gap in the underlying partition.

| Site | Prefix | (b, k) | Keyword, group and type token IDs | Next (byte, significant) |
| --- | --- | --- | --- | --- |
| 0 | `let X, Y be set` | (13, 1) | 2 · 4, 5, 7, 9 · 11 | (28, 7) |
| 1 | `for x being object` | (65, 15) | 27 · 29, 31 · 33 | (83, 19) |
| 2 | `for X, Y, Z being set` | (40, 8) | 12 · 14, 15, 17, 18, 20, 22 · 24 | (61, 16) |

Use the [SRC-01 carrier](../../../formal/source/README.md#occurrence-rows-and-formation-table).
The group is one `bindings` notation row spanning the first name through
the type. Its detail is the role in bytes (`let` or `for`). Its anchors
are the IDs between the dots, including commas. Its
single child is a type leaf with one anchor and the exact token span.
Use `Object` for `object` and type notation with detail `set` for `set`.
This local encoding keeps each name occurrence and the single written
type together. No variable or type is resolved.

`pilot_group_match` specifies the ordered yield and endpoints.
`pilot_group` walks the words and bytes, comparing the original bytes,
partition and anchors with each occurrence in C. Inside these prefixes
only commas have no preceding space. The final semicolon or space is
lookahead. On [normal return][contracts] the result must be `lib_ok`
of the exact next cursor pair iff the relation holds. Otherwise require `lib_err(k)`,
including for a wrong role, lost comma, displaced type or exhausted C.
The coordinate test reads the compared trees and captured tokens. It
does not evaluate this contract or encode a complete `SrcInput`.

## Predicate heads

[head.miz](head.miz) reuses SRC-01, LIB-01 and the ordered P0 inventory.
For the five written applications only, the calling rule must establish
the authentic source ID and environment, validated tree and layout, the
left term's end b, next significant index k, AST anchor a and permitted head
H. Only the two spellings with a single ASCII space on each side occur here.
The declaration pattern has its own role and is excluded. This is a
restriction on the experiment, not a general whitespace rule.

| Unit and H | (b, k) | a | Expected next (byte, significant) |
| --- | --- | --- | --- |
| Definition `in` | (88, 21) | 39 | (91, 22) |
| Definition `in` | (101, 25) | 47 | (104, 26) |
| Client `c=` | (66, 18) | 30 | (69, 19) |
| Client `c=` | (75, 22) | 38 | (78, 23) |
| Client `c=` | (88, 26) | 46 | (91, 27) |

C lists the code-token IDs in a partition with one Space row per maximal
gap. Thus C[k] must equal a, even for identical spellings. The transition
checks the byte binding, exact token and original slice, consuming the
leading space and two head bytes. The right space is lookahead. The
postcondition requires success in both directions. A wrong anchor, changed
word boundary, foreign B or exhausted C must return `lib_err(k)` under
the preconditions. For this transition the fixture tests check only the
call coordinates. Resolution and independent R generation require the
same fully checked tree.

## Replay

From the Formal root, run the observation tests with Python 3.12.

```sh
python3 -m unittest discover -s tests/parsing/subsettrans -v
```

[Export](export.json.gz) and [receipt](receipt.json.gz) retain the separate
JSON bytes from one local run. The tests pin their uncompressed SHA-256s.
Use a fresh archive of E, a private Cargo target, Rust and Cargo 1.99.1,
E's unchanged Cargo.lock and the [#88 tools][tools]. The first run without
the ignored Vampire executable failed before capture. The successful run
used Vampire 4.9 with Mizar timer fix 1 and the live CaDiCaL 3.0.0 option.
From the archive root with those executables provisioned, run

```sh
export CARGO_TARGET_DIR="$(mktemp -d)" CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0
export CARGO_PROFILE_TEST_DEBUG=0 CARGO_PROFILE_DEV_DEBUG=0
export MIZAR_SAT_CHECK_CADICAL=/absolute/path/to/cadical
cargo test --offline --locked -p mizar-test --test module_imports strict_import_formal_export \
  -- --exact --nocapture > run.log
cargo test --offline --locked -p mizar-test --test module_imports strict_import
```

Strip the `strict export ` and `strict receipt ` prefixes and display LFs,
then compress each with `gzip -n -9`. A new temporary workspace changes
identities. Keep the new pair together. Compare the trees using its own
capture identities. Never reuse this receipt for another export.

For each of O and E, build [the existing probe](../../capabilities/README.md#reproduce-the-checks)
with that archive and lock, copying formal/ and tests/ verbatim under
the input root's src/. Run the following with the resulting executable.

```sh
lib01-syntax-probe "$INPUT" clean tests/parsing/subsettrans/head.miz \
  clean tests/parsing/subsettrans/group.miz \
  reject tests/capabilities/invalid_return.miz
lib01-syntax-probe "$INPUT" observe formal/fol/syntax.miz \
  observe formal/foundation/integers.miz observe formal/foundation/collections.miz \
  observe formal/foundation/data.miz observe formal/source/syntax.miz observe formal/source/parsing.miz
```

The probe supplies direct lexical summaries. It checks files individually
without linking or type checking imports. The fixture sources and captures
retain the [Base][base-license] and [processor][processor-license] MIT terms,
copyright 2026 Kazuhisa Nakasho and 2023–2026 Mizar Evolution contributors.

[handoff]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7738205880
[binders]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7741299569
[contracts]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L615-L618
[parameters]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/appendix_a.grammar_summary.md#L449-L469
[variables]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/14.formulas.md#L154-L161
[qualified]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-parser/src/module.rs#L2224-L2265
[quantified]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-parser/src/module.rs#L10219-L10260
[decision]: https://github.com/aabaa/mizar-evo-formal/issues/15#issuecomment-7738178277
[pair]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-test/tests/module_imports.rs#L805-L938
[pred]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/09.predicates.md#L21-L33
[lex]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/02.lexical_structure.md#L223-L246
[imports]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/12.modules_and_namespaces.md#L50-L74
[grammar]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/14.formulas.md#L315-L344
[by]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/appendix_a.grammar_summary.md#L668-L687
[base]: https://github.com/aabaa/mizar-evo-base/blob/28693cac0365e472edeb4df3bbafebd4080bfffb/foundation/src/subset.miz
[workspace]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-test/tests/module_imports.rs#L23-L84
[export]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-driver/src/frontend_adapter/vc.rs#L80-L100
[tools]: https://github.com/aabaa/mizar-evo/pull/88
[base-license]: https://github.com/aabaa/mizar-evo-base/blob/28693cac0365e472edeb4df3bbafebd4080bfffb/LICENSE
[processor-license]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/LICENSE
