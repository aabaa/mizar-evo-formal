# Source syntax and resolution designs

These small inputs derive from [SRC-01/v1's pinned chapter/grammar correspondence](../../formal/source/README.md#authority-and-three-syntax-layers). They are syntax-probe controls, not an executable independent AST validator or Tracer conformance corpus. The complete [hand-authored AST fixtures](../../formal/source/fixtures.md) require no parser. Formal positive/invalid carrier expectations are in [examples.miz](../../formal/source/examples.miz).

| File | Independent expected disposition | Actual evidence |
| --- | --- | --- |
| [s0.miz](s0.miz) | S0 syntax candidates; theorem leaves still need obligations, not accepted facts | Pinned external syntax observation in the [review](../../formal/source/review.md); no adapter, resolution or proof run |
| [invalid_iff.miz](invalid_iff.miz) | Invalid chained nonassociative `iff`, A.14/§14.6 | Same review; source-invalid control |
| [invalid_formula.miz](invalid_formula.miz) | Invalid term in formula position, A.14/B.3 | Same review; source-invalid control |
| [unsupported.miz](unsupported.miz) | Valid upstream syntax excluded by S0; adapter must preserve/report unsupported, including generic `is_assertion` | Same review; parsing alone supplies no independent unsupported verdict |

All source/tool observations use `22d63fd0673b9b00e589ef4c363f67ca350277ec`, edition `2026`, and the unchanged [syntax launcher](../capabilities/parse.rs). No parser output is used to define the independent AST or its expected meanings. Invalid syntax must block translation even if recovery returns an AST; valid exclusions must never be silently coerced into S0 nodes. #18 will test export sufficiency; #20 owns the wider conformance corpus.

[SRC-02/v1](../../formal/source/environments.md) adds [resolution.miz](resolution.miz): nested shadowing, distinct theorem/proof binders, missing/local-self references, duplicate labels, unsupported module citations and cross-role ambiguity E1. It is externally syntax-clean, including name-resolution negative designs; no independent resolver or proof checker has evaluated them. [resolution_duplicate_variable.miz](resolution_duplicate_variable.miz) isolates a same-scope variable redeclaration: the pinned lexer reports one scope diagnostic with an AST and zero recovered nodes. Both are failed-input/semantic designs, with actual syntax observations in the [environment review](../../formal/source/environment-review.md). The [environment fixtures](../../formal/source/environment-fixtures.md) supply independent expected identities and invalid dependency/visibility cases. These do not add imports or semantic processing to the host.
