# TR-02/P0 fixtures and execution status

See the [route decision](../../docs/parsing-route.md),
[independent relation and proof obligations](../../formal/source/parsing.md),
[Algorithm checker](../../tracer/parsing.miz), and
[self-review](../../formal/source/parsing-review.md).
Specification/tool pin: `22d63fd0673b9b00e589ef4c363f67ca350277ec`.

[fixtures.miz](fixtures.miz) and [candidates.json](candidates.json) contain
hand-authored source/token/AST/yield tables, independent of parser output.
The JSON is an inspectable fixture format, **not an Algorithm runtime codec**.
Exact original ranges, separate repeated spelling occurrences and punctuation
IDs are retained. Mizar byte values/offsets use explicit finite ordinal
arithmetic and sequence constructors, requiring [LIB-01 bindings](../../README.md#foundations-and-logic).

[checking.miz](checking.miz) drafts two test Algorithms with **19 comparisons**:

| Group | Hand expectation |
| --- | --- |
| Positive 0–4 | Empty unit, 25-byte minimal theorem, `(not contradiction & contradiction)`, a nested lemma exercising all four binary connectives, and two written items with equal label/formula spellings. Expect the exact `lib_ok(Pair(I,Y))`. Duplicate labels are only syntax here; resolution is separate. |
| N0 | Wrong unary/binary grouping on exactly the same bytes and full ordered terminal inventory. The wrong binary is under Not, violating the explicit parenthesis rule. |
| N1 | `theorem G: notcontradiction;` with a forged split `not`/`contradiction` partition and plausible Not(False) AST. Structural validity alone cannot reject this; original-byte word boundaries must. |
| N2–3 | Missing/surplus certificate map rows. Malformed-lookup defaults cannot stand for an empty valid yield. |
| N4 | Root yield omits punctuation with all original bytes and AST rows retained. |
| N5–6 | Candidate differs from caller-frozen original bytes or source ID. Exact blocked result expected. |
| N7 | All source bytes reclassified as one Space chunk with an empty AST. The partition and independent structure are valid, but the bytes are not layout. |
| N8 | Enlarged formula span still contains its token; exact terminal endpoints must reject it. |
| N9 | Duplicate terminal occurrence in root yield. Sequence multiplicity cannot be erased by set membership. |
| N10–11 | Missing or duplicated written item edge with full token/node storage retained. |
| N12–13 | Diagnostics or recovery retained in an otherwise valid-looking candidate. |

See the [TR-02/P0 progress record](../../README.md#transport-parsing-and-tests)
for execution and proof status. The lexical and structural controls in
`checking.miz` and the auxiliary targets in [parsing_lemmas.miz](../../formal/source/parsing_lemmas.miz)
support the broader [P1–P9 obligations](../../formal/source/parsing.md#soundness-and-completeness-targets)
for adequacy, soundness, completeness, normal return and general source
correspondence.

## Executable observation tests

```sh
PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tests/parsing -v
HOST01_LAUNCHER=/absolute/path/to/the/actual/pinned/host01-syntax \
HOST01_LAUNCHER_SHA256=EXACT_BINARY_SHA256 PYTHONDONTWRITEBYTECODE=1 \
  python3 -m unittest discover -s tests/parsing -v
```

Without a launcher, only hand-table byte/reference integrity executes and three
real-parser tests are explicitly skipped. With the pinned launcher, all four
tests execute. They compare five full hand tables with actual syntax-adapter
views, inspect invalid syntax and wider unsupported-for-P0 sources, and inject
a wrong grouping into a genuine export. Raw byte equality, complete code-token
consumption and successful adaptation all survive that mutation. This is a
reproducer for the assurance gap, **not a claim that the real parser emitted
that grouping**, and not a Python implementation of P0 certificate checking.

Wider sources (comments, BOM/CRLF, lowercase labels, unparenthesized binary
formulas) can be adapted by HOST-01 and still be outside P0. In the
[#15 review](../../formal/source/parsing-review.md), HOST-01 refused inputs
with missing semicolons, operands or closing delimiters, repeated `iff` and
the forged-word source. Passing a test means that its declared expectation
was met. It implies neither syntax acceptance of every input nor a proof
or an Algorithm execution.

End-to-end use needs source-to-P0 certificate export, profile authentication
and conversion, a lossless set-value codec and an Algorithm runtime. The
host supplies no semantic fallback. Independent fixtures need no parser.
