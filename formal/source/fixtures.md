# Hand-authored unresolved fixtures

These are mathematical SRC-01/v1 records, **not a selected wire encoding**. Expand each bracketed list to the exact zero-based sequence graph using `fol_pair`; decimal numbers abbreviate finite ordinals and quoted byte strings abbreviate their exact UTF-8 byte sequences. `Node`/`Span`/`Token` expand as in [the contract](README.md). No parser, elaborated output or inferred binding link is needed. Outcomes below are mathematical expectations. See [SRC-01 progress](../../README.md#source-judgments) for evaluation and proof status. The pinned grammar references are in the contract's correspondence table.

For both complete fixtures: `version=1`, `source_id=Pair("src01-hand-fixtures-v1", 0)` for the first and unit ordinal 1 for the second, `origin=Pair(Hand,0)`, `diagnostics=[]`, `recovered=0`. Environment is `Pair("src01-s0-review-v1", snapshot)`, with snapshot the exact UTF-8 bytes of:

```text
SRC-01/v1; edition=2026; specification=22d63fd0673b9b00e589ef4c363f67ca350277ec; lexical=reserved words/symbols of A.2; implicit-core=object,=,<>; imports=none; local-notation=none; coordinates=original UTF-8 bytes; preprocessing=identity
```

This is an explicit **fixture-only syntax snapshot**, not a selected upstream core artifact, runtime input or semantic interpretation of `object`/equality. It avoids pretending that O2 is solved. The structural placeholder environment in `examples.miz` has even weaker claims. An external adapter will need a separately selected snapshot encoding and authenticated inputs in #10/#18.

## Minimal complete unit

`source_bytes` is the following 25 ASCII bytes, **without a newline**:

```mizar
theorem T: contradiction;
```

| Token ordinal | Span offsets | Class | Exact bytes |
| --- | --- | --- | --- |
| 0 | [0,7) | Code | `theorem` |
| 1 | [7,8) | Space | one space |
| 2 | [8,9) | Code | `T` |
| 3 | [9,10) | Code | `:` |
| 4 | [10,11) | Space | one space |
| 5 | [11,24) | Code | `contradiction` |
| 6 | [24,25) | Code | `;` |

Every node span carries this fixture's full `source_id`; every detail field is empty.

| Node ordinal | Sort | Kind | Span offsets | Anchors | Children |
| --- | --- | --- | --- | --- | --- |
| 0 | label | LabelDecl | [8,9) | [2] | [] |
| 1 | formula | False | [11,24) | [5] | [] |
| 2 | justification | Missing | [24,24) | [] | [] |
| 3 | item | Theorem | [0,25) | [0] | [0,1,2] |
| 4 | unit | Root | [0,25) | [] | [3] |

Expected: structurally S0. The unproved source formula `contradiction` remains an obligation. No proof or accepted theorem is attached. This example intentionally separates legal syntax from mathematical truth.

## Complete binding/proof fixture

The following source is one line, without a terminating newline. It uses only the selected A.14–A.16 forms:

```mizar
theorem Id: for x being object holds x = x implies x = x proof let x be object; assume A: x = x; B: x = x by A; thus x = x by A, B; end;
```

All omitted token ordinals below are **one `Space` byte**, occupying the gap between their adjacent shown code tokens. Together the entries and these explicit single-space gaps give the complete original-byte partition; there is no EOF token.

| Token ordinal | Span offsets | Code bytes |
| --- | --- | --- |
| 0 | [0,7) | `theorem` |
| 2 | [8,10) | `Id` |
| 3 | [10,11) | `:` |
| 5 | [12,15) | `for` |
| 7 | [16,17) | `x` |
| 9 | [18,23) | `being` |
| 11 | [24,30) | `object` |
| 13 | [31,36) | `holds` |
| 15 | [37,38) | `x` |
| 17 | [39,40) | `=` |
| 19 | [41,42) | `x` |
| 21 | [43,50) | `implies` |
| 23 | [51,52) | `x` |
| 25 | [53,54) | `=` |
| 27 | [55,56) | `x` |
| 29 | [57,62) | `proof` |
| 31 | [63,66) | `let` |
| 33 | [67,68) | `x` |
| 35 | [69,71) | `be` |
| 37 | [72,78) | `object` |
| 38 | [78,79) | `;` |
| 40 | [80,86) | `assume` |
| 42 | [87,88) | `A` |
| 43 | [88,89) | `:` |
| 45 | [90,91) | `x` |
| 47 | [92,93) | `=` |
| 49 | [94,95) | `x` |
| 50 | [95,96) | `;` |
| 52 | [97,98) | `B` |
| 53 | [98,99) | `:` |
| 55 | [100,101) | `x` |
| 57 | [102,103) | `=` |
| 59 | [104,105) | `x` |
| 61 | [106,108) | `by` |
| 63 | [109,110) | `A` |
| 64 | [110,111) | `;` |
| 66 | [112,116) | `thus` |
| 68 | [117,118) | `x` |
| 70 | [119,120) | `=` |
| 72 | [121,122) | `x` |
| 74 | [123,125) | `by` |
| 76 | [126,127) | `A` |
| 77 | [127,128) | `,` |
| 79 | [129,130) | `B` |
| 80 | [130,131) | `;` |
| 82 | [132,135) | `end` |
| 83 | [135,136) | `;` |

Source length is 136 bytes. All node details are empty; every span uses this fixture’s `source_id`.

| Node ordinal | Sort | Kind | Span offsets | Anchors | Children |
| --- | --- | --- | --- | --- | --- |
| 0 | label | LabelDecl | [8,10) | [2] | [] |
| 1 | type | Object | [24,30) | [11] | [] |
| 2 | binding | Binder | [16,30) | [7, 9] | [1] |
| 3 | bindings | BinderList | [16,30) | [] | [2] |
| 4 | term | Var | [37,38) | [15] | [] |
| 5 | term | Var | [41,42) | [19] | [] |
| 6 | formula | Eq | [37,42) | [17] | [4, 5] |
| 7 | term | Var | [51,52) | [23] | [] |
| 8 | term | Var | [55,56) | [27] | [] |
| 9 | formula | Eq | [51,56) | [25] | [7, 8] |
| 10 | formula | Imp | [37,56) | [21] | [6, 9] |
| 11 | formula | All | [12,56) | [5, 13] | [3, 10] |
| 12 | type | Object | [72,78) | [37] | [] |
| 13 | binding | Binder | [67,78) | [33, 35] | [12] |
| 14 | bindings | BinderList | [67,78) | [] | [13] |
| 15 | step | Let | [63,79) | [31] | [14] |
| 16 | label | LabelDecl | [87,88) | [42] | [] |
| 17 | term | Var | [90,91) | [45] | [] |
| 18 | term | Var | [94,95) | [49] | [] |
| 19 | formula | Eq | [90,95) | [47] | [17, 18] |
| 20 | step | Assume | [80,96) | [40] | [16, 19] |
| 21 | label | LabelDecl | [97,98) | [52] | [] |
| 22 | term | Var | [100,101) | [55] | [] |
| 23 | term | Var | [104,105) | [59] | [] |
| 24 | formula | Eq | [100,105) | [57] | [22, 23] |
| 25 | reference | LabelRef | [109,110) | [63] | [] |
| 26 | justification | By | [106,110) | [61] | [25] |
| 27 | step | Assert | [97,111) | [] | [21, 24, 26] |
| 28 | term | Var | [117,118) | [68] | [] |
| 29 | term | Var | [121,122) | [72] | [] |
| 30 | formula | Eq | [117,122) | [70] | [28, 29] |
| 31 | reference | LabelRef | [126,127) | [76] | [] |
| 32 | reference | LabelRef | [129,130) | [79] | [] |
| 33 | justification | By | [123,130) | [74] | [31, 32] |
| 34 | step | Thus | [112,131) | [66] | [30, 33] |
| 35 | justification | Proof | [57,135) | [29, 82] | [15, 20, 27, 34] |
| 36 | item | Theorem | [0,136) | [0] | [0, 11, 35] |
| 37 | unit | Root | [0,136) | [] | [36] |

Expected: structurally S0. Binder row 2 (the theorem formula's `x`) and binder row 13 (the proof's `x`) have distinct occurrence identities even though their bytes are equal. The variables in the theorem body and proof remain unresolved references; the AST carries **no** preselected link between them. Ordered `Let`/`Assume`/`Assert`/`Thus` steps preserve the later context problem. `By` references preserve spelling/order and do not certify either premise as proved.

## Positive, invalid and unsupported designs

These expected outcomes are derived from the independent contract and pinned specification, not copied from an upstream AST. The source controls' syntax observations are separate from the `.miz` carrier expectations. See [review.md](review.md).

| Change / source | Required disposition |
| --- | --- |
| Minimal complete fixture above | Structural S0 candidate; omitted justification creates an obligation later |
| Replace theorem keyword with `lemma` and kind with `Lemma` | Same structural family; role retained |
| `tests/source/s0.miz` | Source candidates covering the selected constructors, `be`/`being`, several single-variable segments, nesting, parentheses and flat proof steps |
| Change any span to a different source ID, reverse it, or run it beyond EOF | Invalid carrier |
| Remove a raw byte chunk, overlap chunks, or alter chunk bytes without altering source | Invalid carrier; transport consistency failed |
| Point a code anchor at trivia, omit an anchor, or duplicate an anchor ordinal | Invalid carrier |
| Give `Eq` a formula operand, unknown kind, extra detail, or malformed child graph | Invalid carrier |
| Make a child refer forward/to itself, share one row across parents, duplicate a child, or add an orphan row | Invalid carrier |
| Set unknown version, omit root, or supply no AST | Invalid input; never manufacture successful parsing |
| Mark recovery or retain any diagnostics | Inspectable only if carrier structure exists; blocked before translation |
| `contradiction iff contradiction iff contradiction` | Invalid source grammar (A.14/§14.6); no corresponding valid-source claim from an arbitrary tree |
| `contradiction & x` | Invalid source grammar: right operand is a term |
| `for x holds x = x`, without a reservation | Invalid implicit binder typing (§14.4.4); never synthesize an `object` node |
| `for x, y being object holds x = y` | Valid upstream syntax, unsupported S0 multi-variable segment; do not split silently |
| `for x being object st x = x holds x = x` | Valid upstream syntax, unsupported S0 restriction; do not drop the restriction |
| A single unparenthesized `x = x iff y = y` | Upstream syntax allowed, unsupported by S0's deliberate parenthesized-iff selection |
| `x is A` with a syntax environment admitting `A` | Keep generic `Notation`/unsupported `is_assertion`, no type/attribute decision |
| A dotted surface with variable/namespace ambiguity | Keep notation or complete syntax alternatives if exported; otherwise export-unavailable outcome |
| Nonlocal `by M.T`, `then`/`hence`, `thesis`, annotations, imports, explicit `open`/`assumed` status, nested step proofs | Explicit unsupported S0 surface; no semantic coercion |
| Change `by A, B` to local-shaped `by Later` | Still unresolved structural syntax; later resolution must reject a missing/forward local reference |
| Redeclare a proof `let x` or reuse a visible label | Representable unresolved syntax; later context checks reject under §15.10; structure must not claim successful resolution |
| Construct `Alternatives` with two formula candidates | Carrier may preserve both, including overlapping spans; blocked from S0, no arbitrary first-candidate choice |
| Hand-authored empty-tree/NUL-byte pair in `examples.miz` | Deliberately structural only; demonstrates that bytes/AST agreement has not been established |

The fixture identity must change when bytes or environment change; table mutations above describe newly identified candidate bundles. No owner finding, theorem or proof status is resolved by changing an example's shape.
