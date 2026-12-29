# SRC-07/v1 terminal histories

The bounded linked development comparison accepted the [three original
statements](algorithm_examples.miz#L7-L14) in [#39 B](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8202519213).
Only the leading `open ` and final semicolon change to attach each proof.
The original declarations remain open. The files below are comparison
entries. The observations cover the listed cuts only.

## Reading the proofs

* [Return](algorithm_terminal.miz#L381-L404) and
  [failure](algorithm_terminal.miz#L762-L961) use the same
  [construction](algorithm_terminal.miz#L16-L129). For command c and
  outcome set F, D is exactly `{fol_pair(fol_zero, alg_flow_row(c, fol_zero, F))}`.
  [PcSupportSingleRow](parsing.miz#L58-L223) supplies the sequence and
  **all** reads. Decoding both ordered pairs forces the command, outside
  flag and outcomes for every matching row. The proof supplies the
  successor, last read, step and shape clauses of [AlgBodyDef](algorithm_flow.miz#L42-L50).
  [AlgLeafBody](algorithm_terminal.miz#L337-L379) introduces the step
  through the full disjunction. Return uses `fol_free(x)` for every set x.
  The singleton outcomes use Returned and Failed respectively.
  [AlgOutcomeTags](algorithm_terminal.miz#L131-L303) propagates distinctions
  at distances one and two from the empty set through the original tags.
* [Skip](algorithm_terminal.miz#L623-L743) uses [AlgBodyLast](algorithm_terminal.miz#L493-L572).
  In the given history k belongs to its successor n. Apply the step
  universal at **k, c, zero, F** using that history's last read. Neither
  the command nor F is chosen anew. [Argument-bearing commands](algorithm_terminal.miz#L406-L491)
  have a nonempty pair as second coordinate. [Skip and fail](algorithm_terminal.miz#L574-L621)
  differ in the first coordinate. Jumps require one. The remaining
  outcome contains Normal, contradicting the exclusion in the same row.
* [Failure](algorithm_failure.miz) also builds a **separate** sequence
  storing the bare command for flag zero. At flag one the last mode
  step is impossible. The proof excludes every alternative, including
  both jump codes, and uses the actual zero requirement on failure.
  See [pinned §20.2.6](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L506-L528)
  and [A01, A10–14](algorithm-fixtures.md#state-exits-and-safety).

Private definitions name subformulas and set witnesses. The full step
clauses, including the prior rows, match under unfolding. The proofs
split Boolean obligations under the existing [six-atom bound](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5458-L5497).
See [proof scope](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321)
and the [predicate notation caveat](syntax.miz#L1-L4).

## Input custody

All six original files below matched byte for byte at Formal
`a1abe71a84fd2935a11c2f41c9f151070a8e7152` and [#379](https://github.com/aabaa/mizar-evo-formal/pull/379)
`7deb5121b60bd9f212274acf1f57a574209ad820`. SHA-256 for
`algorithm_flow.miz` is `5aaf39b726ab9f4caf3dfc0c3837bfe9664f058ed4f9961c7005de49e1606bf7`
and for `algorithm_examples.miz` is `70b76170aff93fdde95235aef3a177fd5f7d3a4e85ea1ed1ce2bef7fcd07466c`.
The preflight search of available Git refs, GitHub issues and PRs,
#39 comments and local comparison and STOP records found no prior
equivalent B result or stopped B input. The [typed fixture stop](environment_tags.md#screening-after-374)
does not enter the set-valued dependencies here. No old target was rerun.

Map formal/ to src/ in the [isolated package](support_direct.md#inputs-and-prior-evidence).
Use complete LF-terminated ranges in order. The examples supply only
the statements. Retain each definition at its original module path.

| File | Input |
| --- | --- |
| fol/syntax.miz | 8–18, 24–31, 101–104, 172–235. For skip use 8–18, 24–27, 172–235 |
| source/algorithms.miz | `import ..fol.syntax;` then 9–104, 121–181 |
| source/algorithm_flow.miz | Whole file |
| source/syntax.miz | Return and failure only. `import ..fol.syntax;` then 263–267 |
| source/parsing.miz | Return and failure only. `import ..fol.syntax as FolSyntax, .syntax;` then 46–223 |
| source/algorithm_terminal.miz | Return 1–404. Skip 1–14, 304–336, 405–743 with ` as FolSyntax, .syntax, .parsing` removed on line 2. Failure 1–379, 405–491, 573–622, 744–961 |
| source/algorithm_failure.miz | Failure only, whole client |

These contain 62, 60 and 67 definition blocks and 5, 4 and 8 theorems
respectively by source count. The failure client imports the shared
proofs without either earlier example.

## Captures

Existing b909a5faba5cb31877c17e0d6f6359db3972eb55, tree
`44340024bf08b11641e3910adcd7c2e1be615690`, build ID
`70ab2d00e6d30c48ab3fd6327c20e947309faa63`. [Binary and lock](support_direct.md#sha-256)
matched before and after. Ran `cargo-mizar mizar verify --locked --offline --message-format json`
with the [isolated environment and cached Rust 1.99.1 metadata](coe_identity.md#reproduction-and-audit),
CPU 4, 55 s CPU, 59 s wall, 2 GiB. Each independent edit below uses
the assembled input's line numbers. Times are UTC on 2026-12-29.

| Start | Input or independent control | Exit |
| --- | --- | ---: |
| 23:32:06 | Return | 0 |
| 23:32:15 | 382 replace the return command by skip | 1 |
| 23:32:17 | 125 take last key one, outside length one | 1 |
| 23:32:18 | 294 remove `, AlgTagFailedDef` | 1 |
| 23:36:56 | Skip | 0 |
| 23:37:09 | 194 remove `, FolSuccessorDef` | 1 |
| 23:37:10 | 202 change the read's loop flag to one | 1 |
| 23:37:11 | 267 replace skip by failure | 1 |
| 23:38:49 | Failure, first proof below | 1 |
| 23:39:10 | Failure, corrected proof | 0 |
| 23:39:24 | Client 18 negate the body conjunct | 1 |
| 23:39:27 | Client 18 change the positive mode flag to one | 1 |
| 23:39:30 | Client 18 remove the total-mode negation | 1 |
| 23:39:32 | Producer 558 remove `, AlgModeStepDef` | 1 |

The first failure input used the conjunctions directly. Recover it from
the corrected producer with `sed '565,566d;574s/Argument/Shapes/;584s/Argument/Shapes/;594s/Argument/Shapes/'`
and the client with `sed '96,97d;99s/Exclusion/Cases/'`.
The one correction projects the universal implications before applying
them. The [prefix check](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5899-L5968)
can then match a whole implication. The CLI identified only the producer.
Stderr was empty throughout. Exact stdout lines for success, producer
or terminal refusal, and the three client refusals follow.

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: source.algorithm_terminal: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
{"command":"verify","error":"formal: source.algorithm_failure: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

Separate reconstruction by declaration name and proof boundaries matched
124 package files, 14 input manifests, 14 compiler caches and 112 raw
records. The initial reconstruction misplaced two blank lines. Only the
audit script changed. Open monitoring saw cargo-mizar and Cargo, with
no rustc open. Local archive `/tmp/src07-flow.iPYBZDtN.tar.gz` has 288
manifest entries and SHA-256 `0607b19b586de42832c294f39de4554b6a7f56cb7a397a0ac8a5f82fa9bd41c8`.
The audit shares proof text, binaries and captures. Fresh specialist
review and signature remain pending.

The two outside-jump examples still need sequence constructor inversion
and the actual earlier child step at flag zero. C is separate. No
standalone local or whole-file check, build, solver, full run, execution
eligibility, pilot execution, R generation, P ⇒ R validation or formal
admission. No change to Kernel, TCB, TG, pins, signatures or holds.
