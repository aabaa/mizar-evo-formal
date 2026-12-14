# TR-02/v1 route decision (before implementation)

Issue [#15](https://github.com/aabaa/mizar-evo-formal/issues/15), based on
`f1d311b03fbdb05f5bc97fa0d4a67ea8f6d4b7e9`. Specification and external parser
source remain `22d63fd0673b9b00e589ef4c363f67ca350277ec`. Read the complete
issue and its empty comment thread, closed prerequisite contracts #3/#8/#10,
and the HOST-01 B1/N1 follow-up before selecting this route. The implementer's
pre-implementation self-review recorded independent review as pending
the audit after push. See [TR-02/P0 progress](../README.md#transport-parsing-and-tests)
for the review record, runtime and proof status.

## Comparison and selection

| Route | Guarantee needed | Cost / available interface |
| --- | --- | --- |
| Certifying parser + pure Algorithm checker | Independently check lexical slices, complete ordered terminal yields, grammar rules, intended grouping and exact AST occurrence association against the original bytes and explicit syntax profile | HOST-01 already supplies independent unresolved AST fields and original token spans. These can serve as a candidate certificate, with a finite terminal-yield map. No upstream certificate producer or change to the production parser is needed for this bounded experiment. |
| Independent lexer/parser in Algorithm | Same lexical and grouping guarantees, plus independent parse construction/search and its completeness/refinement | Requires byte scanning, syntax construction, error handling and eventually position-dependent lexical environments and precedence. This route requires [executable foundation bindings](../README.md#foundations-and-logic) and a [runtime](../README.md#transport-parsing-and-tests), both unavailable at route selection. No evidence that duplicating this search is cheaper for the chosen fragment. |

**Select certificate checking first.** Implement a checker over original bytes,
SRC-01 AST and a candidate ordered terminal-yield map. The map is untrusted;
each local rule checks it and the root must equal the entire code-token
sequence. The certificate is the AST plus this witness, not an ATP answer,
upstream derivation assertion or production-private node identity. Unsupported
forms refuse. No new host parser, semantic fallback or verified runtime is
introduced. Production certificate emission for the full language is deferred;
hand-authored witnesses suffice to implement and examine this experiment.

This decision does not assert that the full certifying route is cheaper, that
the existing parser emits a complete derivation, or that runtime/proofs exist.
Revisit the route when environment-dependent cases have a faithful export and
measured checking/construction costs. The AST-first semantic route acquires no
dependency on this work.

## Supported checking fragment P0

P0 is a strict subset of S0, not a replacement language grammar:

```text
Unit := Item*
Item := (theorem | lemma) Label : A ;
A    := contradiction | not A | ( A ) | ( A Op A )
Op   := & | or | implies | iff
Label: ASCII uppercase initial, then ASCII letters/digits/_/'
Layout: ASCII space, tab, LF only
```

Every binary node must be the immediate child of an explicit formula-paren
node. Its operands belong to A, so no unparenthesized binary subtree can
override precedence (including `not` scope). This selects unambiguous instances
of pinned [Chapter 14 §§14.3/14.6][formula], [A.14][grammar] and
[Appendix B §§B.3/B.4][precedence]; parentheses are retained in the AST.
Labels are the uppercase-initial subset of [§2.6][lexical], avoiding all
case-sensitive reserved words. Longest word boundaries still must be checked:
splitting `theoremT` or `notcontradiction` into candidate tokens is forbidden.
Item roles, mandatory label/colon, optional omitted justification and final
semicolon follow [§16.2][theorems] and A.16. Missing justification remains a
zero-width node at the semicolon's start. Checking syntax proves no theorem;
even `theorem T: contradiction;` is a positive syntax fixture.

P0 excludes comments/annotations, BOM, CR/CRLF, Unicode, strings, other label
forms, imports, exports, visibility/status modifiers, proofs/citations,
terms/equality, quantifiers, repeated connectives, ellipses and every other
notation/alternative. Exclusion is a support restriction, never a declaration
that these are invalid Mizar-evo. Layout chunks may be split without changing
their meaning; code words may not. No preprocessing is performed: accepted
coordinates are original byte offsets and the P0 loading map is identity.

The syntax profile is independently supplied and must explicitly assert
edition 2026, reserved syntax only, no imported/local lexical providers or
fixities, and identity coordinates. Authentication of that assertion and its
association with the source request remains an external hypothesis. No core
meaning or proof-acceptance assumption is inferred from a syntax profile.

See [the development](../formal/source/parsing.md) for the precise byte,
grammar, correspondence and completeness obligations, including HOST-01's
source-to-export and export-to-AST boundary.

[lexical]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md
[formula]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[theorems]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[precedence]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_b.operator_precedence.md
