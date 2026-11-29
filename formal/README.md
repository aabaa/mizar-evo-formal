# Formal specification

Independent mathematical definitions and proofs written in Mizar-evo. [FOL-01/v1](fol/README.md) (#4) drafts finite first-order signatures, set-coded terms/formulas and scoped well-formedness, with valid and malformed examples. The `.miz` files are drafted only; no language acceptance or proof is claimed. See the [self-review and checks](fol/review.md).

[LIB-01/v1](foundation/README.md) (#3) reuses that substrate for finite collections, Option/Result, tagged trees, bytes, scalar strings, identities and exact integer contracts, with four pure Algorithm constructor drafts. Round 1 aligns integer values/division with pinned MML references and preserves the pending parenthesized predicate direction. Four revised files reject at the unchanged parser pin; the constructor wrapper is syntax-clean with unchecked imports; no dependency closure, typing, execution or proof acceptance is claimed. See the [capability matrix](../tests/capabilities/README.md) and [self-review](foundation/review.md).

Binding/substitution (#5) and model semantics (#6) follow the FOL interface; source judgments and Algorithm semantics remain later work. Cite the pinned specification for source-language rules.
