# SRC-01 source controls

These small inputs derive from [SRC-01/v1's pinned chapter/grammar correspondence](../../formal/source/README.md#authority-and-three-syntax-layers). They are syntax-probe controls, not an executable independent AST validator or Tracer conformance corpus. The complete [hand-authored AST fixtures](../../formal/source/fixtures.md) require no parser. Formal positive/invalid carrier expectations are in [examples.miz](../../formal/source/examples.miz).

| File | Independent expected disposition | Actual evidence |
| --- | --- | --- |
| [s0.miz](s0.miz) | S0 syntax candidates; theorem leaves still need obligations, not accepted facts | Pinned external syntax observation in the [review](../../formal/source/review.md); no adapter, resolution or proof run |
| [invalid_iff.miz](invalid_iff.miz) | Invalid chained nonassociative `iff`, A.14/§14.6 | Same review; source-invalid control |
| [invalid_formula.miz](invalid_formula.miz) | Invalid term in formula position, A.14/B.3 | Same review; source-invalid control |
| [unsupported.miz](unsupported.miz) | Valid upstream syntax excluded by S0; adapter must preserve/report unsupported, including generic `is_assertion` | Same review; parsing alone supplies no independent unsupported verdict |

All source/tool observations use `22d63fd0673b9b00e589ef4c363f67ca350277ec`, edition `2026`, and the unchanged [syntax launcher](../capabilities/parse.rs). No parser output is used to define the independent AST or its expected meanings. Invalid syntax must block translation even if recovery returns an AST; valid exclusions must never be silently coerced into S0 nodes. #18 will test export sufficiency; #20 owns the wider conformance corpus.
